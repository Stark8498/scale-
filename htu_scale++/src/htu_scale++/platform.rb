# frozen_string_literal: true

require 'fileutils'
require 'tmpdir'

module HtuScalePlusPlus
  # Everything that differs between hosts and operating systems, in one place.
  #
  # No other file may branch on RUBY_PLATFORM, Sketchup.version or HOST_VERSION.
  # If a new difference turns up, it gets a constant here and a single named
  # concept at the call site — because a scattered version check is a bug that
  # only reproduces on the host nobody has installed.
  module Platform
    WINDOWS = !(RUBY_PLATFORM =~ /mswin|mingw|cygwin/i).nil?
    MAC     = !WINDOWS && !(RUBY_PLATFORM =~ /darwin/i).nil?

    # SU2025.0 switched every screen coordinate in the API from Integer physical
    # pixels to Float logical pixels. This constant plus UI.scale_factor fully
    # determine the conversion ratio, which is why Px needs no runtime probe.
    LOGICAL_SCREEN_COORDS = HOST_VERSION >= 25

    # Does View#draw_text accept an explicit pixel size?
    #
    # No shipped host does: up to SU2024 the :size option is POINTS on Windows
    # and PIXELS on macOS, and draw_text has auto-scaled by UI.scale_factor
    # since SU2017. So this is false everywhere today. It exists so that
    # Canvas#text_fallback has exactly one line to change if a future release
    # documents one, rather than a three-way branch growing a fourth arm.
    TEXT_PIXEL_SIZE = false

    # Only used for diagnostics. Never branch on it.
    RUBY_LINE = "#{RUBY_VERSION} #{RUBY_PLATFORM}"

    DATA_DIR_NAME = 'HtuScalePlusPlus'

    class << self
      # THE monotonic clock, project-wide. Not `Time.now`: the wall clock can
      # step backwards over a DST change or an NTP correction, and every
      # consumer here is measuring an ELAPSED interval — a frame's cost, a
      # tooltip's dwell, a scan's budget — where a backward step means a
      # negative duration or a deadline that never arrives.
      #
      # It lives at L0 because L3 has a budget to keep and may not name
      # Render::Perf (L4); Perf delegates here rather than keeping a second
      # copy. See docs/decisions.md D61 for the same move made for a different
      # helper.
      def now
        Process.clock_gettime(Process::CLOCK_MONOTONIC)
      end

      # A user-writable directory for the log and the favourites store.
      #
      # First choice is beside SketchUp's user Plugins folder, because that is
      # guaranteed writable (SketchUp installs extensions there) and it keeps
      # our files where a support request can find them. We deliberately do NOT
      # write INSIDE Plugins: a file there is scanned at every startup, and an
      # open handle in that tree blocks extension update/uninstall on Windows.
      #
      # Memoised: unlike the display scale factor, this cannot change mid-session.
      def data_dir
        @data_dir ||= resolve_data_dir
      end

      # Test seam. Production never calls this.
      def data_dir=(path)
        @data_dir = path
      end

      def describe
        format(
          'Platform: %<os>s ruby=%<ruby>s host=SU%<host>d logical_coords=%<logical>s',
          os: WINDOWS ? 'windows' : (MAC ? 'mac' : 'other'),
          ruby: RUBY_LINE, host: HOST_VERSION, logical: LOGICAL_SCREEN_COORDS
        )
      end

      private

      def resolve_data_dir
        dir = ensure_dir(beside_plugins) || ensure_dir(under_home) ||
              ensure_dir(File.join(Dir.tmpdir, DATA_DIR_NAME))
        dir || Dir.tmpdir
      end

      def beside_plugins
        return nil unless defined?(::Sketchup) && ::Sketchup.respond_to?(:find_support_file)

        plugins = ::Sketchup.find_support_file('Plugins')
        return nil if plugins.nil? || plugins.empty?

        File.expand_path(File.join(plugins, '..', DATA_DIR_NAME))
      rescue StandardError
        nil
      end

      def under_home
        base = ENV['APPDATA'] || ENV['HOME']
        return nil if base.nil? || base.empty?

        File.join(base, DATA_DIR_NAME)
      rescue StandardError
        nil
      end

      def ensure_dir(path)
        return nil if path.nil?

        FileUtils.mkdir_p(path) unless File.directory?(path)
        File.writable?(path) ? path : nil
      rescue StandardError
        nil
      end
    end
  end
end
