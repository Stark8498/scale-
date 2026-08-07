# frozen_string_literal: true

module HtuScalePlusPlus
  # Typed, validated, persisted user preferences.
  #
  # THE TYPE-STABILITY RULE, which is the whole reason this file is not a
  # twelve-line wrapper around read_default: a getter returns the SAME Ruby
  # class on every path — cold read from the registry, immediately after set,
  # and after a decode error. Without it `Settings.snap_increment` hands back a
  # Length on the first call of a session and a Float on the second, and the
  # arithmetic downstream is subtly wrong exactly once per SketchUp launch.
  # tc_settings.rb asserts it for every key and every type.
  #
  # Only String, Boolean, Float and Integer ever reach write_default. Symbols
  # do not survive the registry round trip, Length is a Float subclass whose
  # to_s is locale- and model-dependent, and Hash/Array are the chunked-write
  # problem JsonStore exists to solve.
  module Settings
    SECTION = 'HtuScalePlusPlus'
    SCHEMA_VERSION = 1

    Def = Struct.new(:name, :type, :default, :values, :min, :max, keyword_init: true)

    TYPES = %i[bool int float enum length string].freeze

    class << self
      def defs
        @defs ||= {}
      end

      def on_change
        @on_change ||= Signal.new('settings')
      end

      # Declare one key. Called only from settings_schema.rb.
      #
      # Defines a reader and a writer on the module, so consumers write
      # `Settings.axis_lock` rather than `Settings.get(:axis_lock)` — which is
      # what makes the audit test's grep for `Settings\.(\w+)` able to prove the
      # schema and its consumers agree.
      def define(name, type, default, values: nil, min: nil, max: nil)
        raise ArgumentError, "unknown setting type #{type.inspect}" unless TYPES.include?(type)

        name = name.to_sym
        values = values.map(&:to_s).freeze if values
        d = Def.new(:name => name, :type => type, :values => values,
                    :min => min, :max => max, :default => nil)
        # Run the declared default through the same coercion as any stored
        # value, so a typo in the schema surfaces here and not three months
        # later on somebody's machine.
        d.default = coerce(d, default)
        defs[name] = d
        define_accessors(name)
        d
      end

      def key?(name)
        defs.key?(name.to_sym)
      end

      def get(name)
        name = name.to_sym
        return cache[name] if cache.key?(name)

        d = defs.fetch(name)
        raw = read_raw(name)
        cache[name] = raw.nil? ? d.default : coerce(d, raw)
      rescue StandardError => e
        # Assign BEFORE logging. Log.exception can be reached from a subscriber
        # that reads Settings, and an unpopulated cache entry would recurse
        # straight back into this method.
        fallback = defs[name] ? defs[name].default : nil
        cache[name] = fallback
        Log.exception("Settings.get(#{name})", e)
        fallback
      end
      alias_method :[], :get

      # @return [Object] the stored value, already coerced
      def set(name, value)
        name = name.to_sym
        d = defs.fetch(name)
        # decode(encode(v)) rather than coerce(v): the cached value is then
        # byte-identical to what a cold read would produce next session.
        wire = encode(d, coerce(d, value))
        stored = coerce(d, wire)
        return stored if cache.key?(name) && cache[name] == stored && cache[name].class == stored.class

        write_raw(name, wire)
        cache[name] = stored
        on_change.emit(name, stored)
        stored
      rescue StandardError => e
        Log.exception("Settings.set(#{name})", e)
        defs[name] ? defs[name].default : nil
      end
      alias_method :[]=, :set

      # Read every key once. Called at boot so a corrupt preference surfaces in
      # the log at startup rather than mid-drag.
      def load!
        defs.each_key { |name| get(name) }
        migrate!
        self
      end

      def reset!
        defs.each_key { |name| set(name, defs[name].default) }
        self
      end

      def to_h
        defs.keys.each_with_object({}) { |name, h| h[name] = get(name) }
      end

      def forget_cache!
        @cache = {}
        self
      end

      # Feature #14's sentinel: 0.0 means "derive the increment from the model's
      # own unit settings". Resolution lives in Model::Snapping, not here —
      # this module never reads a model.
      def snap_increment_length
        value = snap_increment
        value.respond_to?(:to_l) ? value.to_l : value
      end

      def describe
        to_h.map { |k, v| "#{k}=#{v.inspect}" }.join(' ')
      end

      private

      def cache
        @cache ||= {}
      end

      def define_accessors(name)
        singleton_class.send(:define_method, name) { get(name) }
        singleton_class.send(:define_method, "#{name}=") { |value| set(name, value) }
      end

      # Storage is by no means guaranteed to exist: Tier 1 runs with no
      # SketchUp at all, and read_default on a key never written returns the
      # default we pass, which we deliberately make nil so "absent" and
      # "explicitly set to the default" stay distinguishable.
      def read_raw(name)
        return nil unless defined?(::Sketchup) && ::Sketchup.respond_to?(:read_default)

        ::Sketchup.read_default(SECTION, name.to_s, nil)
      end

      def write_raw(name, value)
        return false unless defined?(::Sketchup) && ::Sketchup.respond_to?(:write_default)

        ::Sketchup.write_default(SECTION, name.to_s, value)
      end

      # value -> the canonical in-memory representation
      def coerce(d, value)
        case d.type
        when :bool   then coerce_bool(value)
        when :int    then clamp(d, value.to_i)
        when :float  then clamp(d, value.to_f)
        when :length then clamp(d, to_inches(value))
        when :enum   then coerce_enum(d, value)
        else value.to_s
        end
      rescue StandardError
        d.default
      end

      # canonical -> what goes on the wire. Enums persist as their TOKEN, never
      # as an index: an index silently changes meaning the day somebody
      # reorders the values list, and a token is readable in regedit during a
      # support call.
      def encode(d, value)
        case d.type
        when :bool             then value ? true : false
        when :int              then value.to_i
        when :float, :length   then value.to_f
        else value.to_s
        end
      end

      def coerce_bool(value)
        case value
        when true, false then value
        when Numeric then !value.zero?
        when String then %w[true t yes y 1].include?(value.strip.downcase)
        else !value.nil?
        end
      end

      def coerce_enum(d, value)
        token = value.to_s
        return token if d.values.nil? || d.values.include?(token)

        # An out-of-range token means a hand-edited registry or a downgrade from
        # a newer schema. Neither is worth a raise; the default is always valid.
        Log.warn("Settings: #{d.name} value #{token.inspect} not in #{d.values.inspect}")
        d.default || d.values.first
      end

      # A :length is ALWAYS Float inches in memory. Length is a Float subclass,
      # so to_f is exact; a String goes through Ruby's own parser via to_l when
      # the API is present, and is otherwise treated as inches.
      def to_inches(value)
        return value.to_f if value.is_a?(Numeric)
        return 0.0 unless value.respond_to?(:to_s)

        text = value.to_s.strip
        return text.to_f unless text.respond_to?(:to_l)

        begin
          text.to_l.to_f
        rescue ArgumentError
          0.0
        end
      end

      def clamp(d, value)
        value = d.min if d.min && value < d.min
        value = d.max if d.max && value > d.max
        value
      end

      # Nothing to migrate at SCHEMA_VERSION 1. The hook exists now so that the
      # first migration is a diff to one method rather than a redesign — and so
      # a downgrade (stored version ahead of ours) is a logged warning instead
      # of silently coercing values it does not understand.
      def migrate!
        stored = get(:schema_version)
        return if stored == SCHEMA_VERSION

        if stored > SCHEMA_VERSION
          Log.warn("Settings: stored schema #{stored} is newer than #{SCHEMA_VERSION}")
          return
        end
        Log.info("Settings: migrating schema #{stored} -> #{SCHEMA_VERSION}")
        set(:schema_version, SCHEMA_VERSION)
      end
    end
  end
end
