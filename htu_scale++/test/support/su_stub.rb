# frozen_string_literal: true

# Tier 1 harness: enough of the SketchUp API to load and exercise the parts of
# HtuScalePlusPlus that contain the maths, on plain MRI with no SketchUp installed.
#
# This is NOT a mock framework and does not pretend to be SketchUp. It is a
# small set of doubles with REAL behaviour where the behaviour is what is under
# test — most importantly Geom::Transformation, which implements genuine 4x4
# column-major matrix arithmetic including SketchUp's habit of parking a
# uniform scale in element 15. A stub that merely recorded calls would let the
# multiplication-side bug (risk #1) pass every test in the suite.
#
# Everything here mirrors documented API behaviour. Where SketchUp's behaviour
# is undocumented or version-dependent, the test that depends on it belongs in
# Tier 2, not here.

# HTU_HARNESS_ONLY lets a rake task borrow the harness to load the source
# without also installing minitest's at_exit hook, which would otherwise print
# an empty test report after every `rake docs:settings`.
require 'minitest/autorun' unless ENV['HTU_HARNESS_ONLY']
require 'json'
require 'tmpdir'

# --------------------------------------------------------------------- Geom
module Geom
  class Point3d
    attr_accessor :x, :y, :z

    def initialize(*args)
      values = args.size == 1 && args.first.is_a?(Array) ? args.first : args
      @x = (values[0] || 0).to_f
      @y = (values[1] || 0).to_f
      @z = (values[2] || 0).to_f
    end

    def to_a
      [@x, @y, @z]
    end

    def [](index)
      to_a[index]
    end

    def transform(transformation)
      transformation.transform_point(self)
    end

    def +(other)
      Point3d.new(@x + other[0], @y + other[1], @z + other[2])
    end

    def -(other)
      Vector3d.new(@x - other[0], @y - other[1], @z - other[2])
    end

    def distance(other)
      Math.sqrt(((@x - other[0])**2) + ((@y - other[1])**2) + ((@z - other[2])**2))
    end

    def ==(other)
      other.respond_to?(:to_a) && distance(Point3d.new(other.to_a)) < 1.0e-10
    end

    def inspect
      format('Point3d(%.6f, %.6f, %.6f)', @x, @y, @z)
    end
    alias to_s inspect
  end

  class Vector3d
    attr_accessor :x, :y, :z

    def initialize(*args)
      values = args.size == 1 && args.first.is_a?(Array) ? args.first : args
      @x = (values[0] || 0).to_f
      @y = (values[1] || 0).to_f
      @z = (values[2] || 0).to_f
    end

    def to_a
      [@x, @y, @z]
    end

    def [](index)
      to_a[index]
    end

    def length
      Math.sqrt((@x**2) + (@y**2) + (@z**2))
    end

    def normalize
      len = length
      len.zero? ? Vector3d.new(0, 0, 0) : Vector3d.new(@x / len, @y / len, @z / len)
    end
  end

  # 4x4, stored as SketchUp stores it: 16 elements, COLUMN MAJOR, where
  # elements 0-2 are the x axis, 4-6 the y axis, 8-10 the z axis, 12-14 the
  # origin, and 15 is a uniform scale DIVISOR.
  #
  # index = column * 4 + row
  class Transformation
    IDENTITY = [1.0, 0.0, 0.0, 0.0,
                0.0, 1.0, 0.0, 0.0,
                0.0, 0.0, 1.0, 0.0,
                0.0, 0.0, 0.0, 1.0].freeze

    def self.identity
      new
    end

    def self.translation(vector)
      values = IDENTITY.dup
      values[12] = vector[0].to_f
      values[13] = vector[1].to_f
      values[14] = vector[2].to_f
      new(values)
    end

    # scaling(factor) — uniform, and SketchUp really does express this by
    # putting 1/factor in element 15 rather than the factor on the diagonal.
    # scaling(fx, fy, fz)
    # scaling(point, factor)
    # scaling(point, fx, fy, fz)
    def self.scaling(*args)
      case args.size
      when 1 then uniform_scaling(args[0].to_f)
      when 2 then about(args[0], args[1].to_f, args[1].to_f, args[1].to_f)
      when 3 then about(Point3d.new(0, 0, 0), *args.map(&:to_f))
      when 4 then about(args[0], *args[1, 3].map(&:to_f))
      else raise ArgumentError, "scaling takes 1..4 arguments, got #{args.size}"
      end
    end

    def self.uniform_scaling(factor)
      values = IDENTITY.dup
      values[15] = 1.0 / factor
      new(values)
    end

    def self.about(point, fx, fy, fz)
      px = point[0].to_f
      py = point[1].to_f
      pz = point[2].to_f
      values = IDENTITY.dup
      values[0] = fx
      values[5] = fy
      values[10] = fz
      values[12] = px - (fx * px)
      values[13] = py - (fy * py)
      values[14] = pz - (fz * pz)
      new(values)
    end

    # rotation(point, axis_vector, angle_radians)
    def self.rotation(point, axis, angle)
      ax, ay, az = Vector3d.new(axis.to_a).normalize.to_a
      c = Math.cos(angle)
      s = Math.sin(angle)
      t = 1.0 - c
      values = IDENTITY.dup
      values[0] = (t * ax * ax) + c
      values[1] = (t * ax * ay) + (s * az)
      values[2] = (t * ax * az) - (s * ay)
      values[4] = (t * ax * ay) - (s * az)
      values[5] = (t * ay * ay) + c
      values[6] = (t * ay * az) + (s * ax)
      values[8] = (t * ax * az) + (s * ay)
      values[9] = (t * ay * az) - (s * ax)
      values[10] = (t * az * az) + c
      rot = new(values)
      translation(Point3d.new(point.to_a).to_a) * rot *
        translation([-point[0], -point[1], -point[2]])
    end

    def initialize(values = nil)
      @m = case values
           when nil then IDENTITY.dup
           when Array then values.map(&:to_f)
           when Transformation then values.to_a
           else raise ArgumentError, "cannot build a Transformation from #{values.class}"
           end
      raise ArgumentError, 'a transformation needs 16 values' unless @m.size == 16
    end

    def to_a
      @m.dup
    end

    def at(row, column)
      @m[(column * 4) + row]
    end

    # self * other applies OTHER first, then self — matching SketchUp, where
    # `point.transform(a * b) == point.transform(b).transform(a)`.
    def *(other)
      return transform_point(other) if other.is_a?(Point3d)
      return transform_vector(other) if other.is_a?(Vector3d)

      b = other.to_a
      out = Array.new(16, 0.0)
      4.times do |column|
        4.times do |row|
          sum = 0.0
          4.times { |k| sum += @m[(k * 4) + row] * b[(column * 4) + k] }
          out[(column * 4) + row] = sum
        end
      end
      Transformation.new(out)
    end

    def transform_point(point)
      x = point[0].to_f
      y = point[1].to_f
      z = point[2].to_f
      out = Array.new(4)
      4.times do |row|
        out[row] = (@m[row] * x) + (@m[4 + row] * y) + (@m[8 + row] * z) + @m[12 + row]
      end
      w = out[3]
      w = 1.0 if w.abs < 1.0e-12
      Point3d.new(out[0] / w, out[1] / w, out[2] / w)
    end

    def transform_vector(vector)
      x = vector[0].to_f
      y = vector[1].to_f
      z = vector[2].to_f
      out = Array.new(3)
      3.times do |row|
        out[row] = (@m[row] * x) + (@m[4 + row] * y) + (@m[8 + row] * z)
      end
      w = @m[15]
      w = 1.0 if w.abs < 1.0e-12
      Vector3d.new(out[0] / w, out[1] / w, out[2] / w)
    end

    def xaxis
      Vector3d.new(@m[0], @m[1], @m[2])
    end

    def yaxis
      Vector3d.new(@m[4], @m[5], @m[6])
    end

    def zaxis
      Vector3d.new(@m[8], @m[9], @m[10])
    end

    def origin
      Point3d.new(@m[12], @m[13], @m[14])
    end

    def identity?
      @m.each_with_index.all? { |v, i| (v - IDENTITY[i]).abs < 1.0e-12 }
    end
  end

  class BoundingBox
    def initialize
      @min = nil
      @max = nil
    end

    def add(*points)
      points.flatten.each do |point|
        values = point.respond_to?(:to_a) ? point.to_a : point
        if @min.nil?
          @min = values.dup
          @max = values.dup
        else
          3.times do |i|
            @min[i] = values[i] if values[i] < @min[i]
            @max[i] = values[i] if values[i] > @max[i]
          end
        end
      end
      self
    end

    def empty?
      @min.nil?
    end

    def min
      Point3d.new(@min || [0, 0, 0])
    end

    def max
      Point3d.new(@max || [0, 0, 0])
    end

    def width
      max.x - min.x
    end

    def height
      max.y - min.y
    end

    def depth
      max.z - min.z
    end
  end
end

# ----------------------------------------------------------------- Sketchup
module Sketchup
  class Entity
    @@next_id = 0

    attr_reader :entityID
    attr_accessor :deleted

    def initialize
      @@next_id += 1
      @entityID = @@next_id
      @attributes = {}
      @deleted = false
    end

    def valid?
      !@deleted
    end

    def attribute_dictionary(name, create = false)
      @attributes[name] = {} if create && !@attributes.key?(name)
      @attributes[name]
    end

    def set_attribute(dictionary, key, value)
      (@attributes[dictionary] ||= {})[key] = value
    end

    def get_attribute(dictionary, key, default = nil)
      dict = @attributes[dictionary]
      dict && dict.key?(key) ? dict[key] : default
    end

    def delete_attribute(dictionary, key = nil)
      return @attributes.delete(dictionary) if key.nil?

      dict = @attributes[dictionary]
      dict && dict.delete(key)
    end
  end

  class ComponentDefinition < Entity
    attr_accessor :name, :bounds
    attr_writer :entities

    def initialize(name = 'Definition', bounds = nil)
      super()
      @name = name
      @bounds = bounds || Geom::BoundingBox.new
      @entities = nil
    end

    def entities
      @entities ||= Entities.new
    end
  end

  class Drawingelement < Entity
    # `parent` is the ComponentDefinition (or Model) that CONTAINS this
    # element, which is the frame Model::ParentFit works in.
    attr_accessor :name, :definition, :transformation, :locked, :parent

    def initialize(definition = nil, transformation = nil, name = '')
      super()
      @definition = definition
      @transformation = transformation || Geom::Transformation.new
      @name = name
      @locked = false
      @parent = nil
    end

    def locked?
      @locked ? true : false
    end
  end

  class Group < Drawingelement; end
  class ComponentInstance < Drawingelement; end

  # Every observable subject in the API exposes the same pair. Tests reach for
  # `observers` to fire a callback by hand, which is the only way to exercise a
  # coalescing queue without a running SketchUp.
  module Observable
    def observers
      @observers ||= []
    end

    def add_observer(observer)
      observers << observer
      true
    end

    def remove_observer(observer)
      !observers.delete(observer).nil?
    end

    def notify(callback, *args)
      observers.each { |o| o.send(callback, *args) if o.respond_to?(callback) }
      true
    end
  end

  class Entities
    include Enumerable
    include Observable

    def initialize(list = [])
      @list = list
    end

    def each(&block)
      @list.each(&block)
    end

    def size
      @list.size
    end

    def add(*entities)
      @list.concat(entities.flatten)
      self
    end
  end

  # The Overlay base class. SU2023+ only in reality; the stub always defines it
  # so the overlay path is testable, and OverlayInstaller#available? is what
  # decides at runtime.
  class Overlay
    attr_reader :overlay_id, :name, :description

    def initialize(overlay_id, name, description: '')
      @overlay_id = overlay_id
      @name = name
      @description = description
      @enabled = false
      @added = false
    end

    def valid?
      @added
    end

    def added!
      @added = true
    end

    def enabled?
      @enabled
    end

    def enabled=(value)
      raise RuntimeError, 'overlay not added to a model' unless @added

      @enabled = value ? true : false
    end
  end

  class Overlays
    include Enumerable

    def initialize
      @list = []
    end

    def each(&block)
      @list.each(&block)
    end

    def add(overlay)
      @list << overlay
      overlay.added! if overlay.respond_to?(:added!)
      true
    end

    def remove(overlay)
      !@list.delete(overlay).nil?
    end

    def size
      @list.size
    end
  end

  # Observer base classes. The API duck-types, but the SketchUp cops expect a
  # subclass and so does anyone reading the source.
  class SelectionObserver; end
  class ModelObserver; end
  class EntitiesObserver; end
  class OptionsProviderObserver; end
  class RenderingOptionsObserver; end
  class AppObserver; end
  class ToolsObserver; end

  # `model.tools`. Only what D74's takeover touches: the observer list, and a
  # way for a test to say "the user pressed the native Scale button".
  class Tools
    include Observable

    def initialize(model)
      @model = model
    end

    def active_tool_name
      tool = @model.active_tool
      tool.nil? ? 'SelectionTool' : tool.class.name.split('::').last
    end

    # What SketchUp does when a native tool is chosen: the tool becomes active
    # and THEN the observers hear about it.
    def activate_native(name)
      notify(:onActiveToolChanged, self, name, 0)
      true
    end

    attr_reader :model
  end

  # An options provider is a Hash that can be watched.
  class OptionsProvider < Hash
    include Observable
  end

  class RenderingOptions < Hash
    include Observable
  end

  class Selection
    include Enumerable
    include Observable

    def initialize(entities = [])
      @entities = entities
    end

    def each(&block)
      @entities.each(&block)
    end

    def size
      @entities.size
    end
    alias count size
    alias length size

    def empty?
      @entities.empty?
    end

    def first
      @entities.first
    end

    def clear
      @entities = []
    end

    def add(*entities)
      @entities.concat(entities.flatten)
    end
  end

  class Model
    include Observable

    attr_accessor :selection, :edit_transform, :operations, :title,
                  :active_view, :active_tool, :bounds, :options
    attr_writer :active_entities, :entities

    def initialize
      @selection = Selection.new
      @edit_transform = Geom::Transformation.new
      @operations = []
      @open = nil
      @title = 'Untitled'
      @active_view = nil
      @active_tool = nil
      @bounds = Geom::BoundingBox.new
      @entities = Entities.new
      @active_entities = nil
      @overlays = Overlays.new
      @rendering_options = RenderingOptions.new
      # LengthUnit 0 = inches, which is SketchUp's own default template.
      @options = OptionsProvider.new
      @options['UnitsOptions'] = OptionsProvider.new
      @options['UnitsOptions']['LengthUnit'] = 0
      @options['UnitsOptions']['LengthPrecision'] = 3
      @tools = Tools.new(self)
    end

    attr_reader :tools

    def entities
      @entities
    end

    def active_entities
      @active_entities || @entities
    end

    attr_reader :overlays, :rendering_options

    def valid?
      true
    end

    # The real select_tool deactivates whatever was active and activates the
    # new tool. Both callbacks matter — the tri-state lives in them — so the
    # double runs them rather than merely storing the object.
    def select_tool(tool)
      @active_tool.deactivate(@active_view) if @active_tool.respond_to?(:deactivate)
      @active_tool = tool
      tool.activate if tool.respond_to?(:activate)
      true
    end

    def start_operation(name, disable_ui = false, *_rest)
      raise 'nested operation' if @open

      @open = { :name => name, :disable_ui => disable_ui, :state => :open }
      true
    end

    def commit_operation
      raise 'no operation open' unless @open

      @open[:state] = :committed
      @operations << @open
      @open = nil
      true
    end

    def abort_operation
      raise 'no operation open' unless @open

      @open[:state] = :aborted
      @operations << @open
      @open = nil
      true
    end

    def operation_open?
      !@open.nil?
    end
  end

  class Color
    attr_reader :red, :green, :blue, :alpha

    def initialize(red = 0, green = 0, blue = 0, alpha = 255)
      @red = red
      @green = green
      @blue = blue
      @alpha = alpha
    end

    def to_a
      [@red, @green, @blue, @alpha]
    end
  end

  class << self
    attr_writer :version, :support_dir

    def version
      @version ||= '26.0.0'
    end

    # The process-wide AppObserver list.
    def app_observers
      @app_observers ||= []
    end

    def add_observer(observer)
      app_observers << observer
      true
    end

    def remove_observer(observer)
      !app_observers.delete(observer).nil?
    end

    def defaults
      @defaults ||= {}
    end

    # Simulates an unreadable registry / plist, which is a real failure on
    # locked-down corporate machines and must degrade to defaults rather than
    # abort the extension load pass.
    attr_accessor :raise_on_read_default

    def read_default(section, key, default = nil)
      raise 'registry unavailable (test)' if @raise_on_read_default

      store = defaults[section]
      store && store.key?(key) ? store[key] : default
    end

    def write_default(section, key, value)
      (defaults[section] ||= {})[key] = value
      true
    end

    def find_support_file(_name, _directory = '')
      @support_dir
    end

    def active_model
      @active_model ||= Model.new
    end

    def status_text=(text)
      @status_text = text
    end

    attr_reader :status_text, :vcb_label, :vcb_value

    def vcb_label=(text)
      @vcb_label = text
    end

    def vcb_value=(text)
      @vcb_value = text
    end

    def require(path)
      ::Kernel.require(path.end_with?('.rb') ? path : "#{path}.rb")
    end

    def reset_test_state!
      @defaults = {}
      @status_text = nil
      @active_model = nil
      @raise_on_read_default = false
      @vcb_label = nil
      @vcb_value = nil
      @app_observers = []
    end
  end
end

# ----------------------------------------------------------------------- UI
module UI
  # A recording HtmlDialog. `execute_script` is captured rather than run, which
  # is exactly the seam Tier 1 wants: the contract under test is what Ruby SENDS
  # (one push per channel, JSON-representable types only, a reply correlated by
  # request id), and running the JS would need a browser we do not have.
  class HtmlDialog
    STYLE_DIALOG = 1
    STYLE_WINDOW = 0
    STYLE_UTILITY = 2

    attr_reader :options, :file, :scripts, :callbacks, :on_closed

    def initialize(options = {})
      @options = options
      @file = nil
      @scripts = []
      @callbacks = {}
      @visible = false
      @on_closed = nil
      self.class.instances << self
    end

    def self.instances
      @instances ||= []
    end

    def self.reset_test_state!
      @instances = []
    end

    def set_file(path)
      @file = path
    end

    def add_action_callback(name, &block)
      @callbacks[name] = block
      true
    end

    def set_on_closed(&block)
      @on_closed = block
      true
    end

    def show
      @visible = true
    end

    def visible?
      @visible
    end

    def bring_to_front
      true
    end

    def close
      @visible = false
      @on_closed&.call
      true
    end

    def execute_script(js)
      @scripts << js
      true
    end

    # Test seam: what the page would have done.
    def invoke(name, payload = {})
      block = @callbacks[name]
      raise "no callback #{name}" if block.nil?

      block.call(nil, payload)
    end

    # The payload of the LAST push on a channel, decoded.
    def pushed(channel)
      pushes.select { |c, _p| c == channel }.map(&:last).last
    end

    def pushes
      @scripts.map { |js| decode(js) }.compact
    end

    def replies
      @scripts.map { |js| decode(js, 'reply') }.compact
    end

    private

    def decode(js, kind = 'push')
      match = js.match(/window\.PS && window\.PS\.#{kind}\((.*)\);\z/m)
      return nil if match.nil?

      JSON.parse("[#{match[1]}]")
    rescue JSON::ParserError
      nil
    end
  end

  # A UI::Command in the real API is an opaque handle SketchUp hands back to
  # menus and toolbars. Here it records everything set on it, because "the
  # toolbar button has the right icon, the right status text and a validation
  # proc that returns the right constant" is exactly what Tier 1 can prove and
  # Tier 3 would otherwise have to check by eye, sixteen times.
  class Command
    attr_accessor :tooltip, :status_bar_text, :small_icon, :large_icon, :menu_text
    attr_reader :title, :block, :validation

    def initialize(title, &block)
      @title = title
      @block = block
    end

    def set_validation_proc(&block)
      @validation = block
      self
    end

    def invoke
      @block&.call
    end

    def validate
      @validation ? @validation.call : MF_ENABLED
    end
  end

  class Menu
    attr_reader :items, :submenus, :validations

    def initialize(name)
      @name = name
      @items = []
      @submenus = {}
      @validations = {}
    end

    # Takes a String title with a block, or a UI::Command — both real.
    def add_item(title_or_command, &block)
      @items << if title_or_command.is_a?(Command)
                  { :command => title_or_command, :title => title_or_command.title }
                else
                  { :title => title_or_command, :block => block }
                end
      @items.size
    end

    def add_submenu(title)
      @submenus[title] ||= Menu.new(title)
    end

    def add_separator
      @items << { :separator => true }
    end

    def set_validation_proc(item, &block)
      @validations[item] = block
      self
    end

    def titles
      @items.reject { |i| i[:separator] }.map { |i| i[:title] }
    end
  end

  class Toolbar
    attr_reader :name, :items, :restores

    def initialize(name)
      @name = name
      @items = []
      @restores = 0
      UI.toolbars << self
    end

    def add_item(command)
      @items << command
      self
    end

    def add_separator
      @items << :separator
      self
    end

    def restore
      @restores += 1
      self
    end

    def commands
      @items.reject { |i| i == :separator }
    end
  end

  class << self
    attr_writer :scale_factor

    # Not `@scale_factor ||= 1.0`: tests need to hand Px a nil, a zero and a
    # negative to prove it defends itself, and ||= would quietly repair them.
    def scale_factor
      defined?(@scale_factor) ? @scale_factor : 1.0
    end

    def menu(name = 'Plugins')
      menus[name] ||= Menu.new(name)
    end

    def menus
      @menus ||= {}
    end

    # Returns an id, as the real API does, and keeps the block so a test can
    # fire it. stop_timer removes it — the assertion that matters is that a
    # dwell armed twice does not leave two timers behind.
    def start_timer(seconds, repeat = false, &block)
      id = (@next_timer_id = (@next_timer_id || 0) + 1)
      timers[id] = { :seconds => seconds, :repeat => repeat, :block => block }
      id
    end

    def stop_timer(id)
      timers.delete(id)
      true
    end

    def timers
      @timers ||= {}
    end

    def fire_timer(id)
      entry = timers[id]
      return false if entry.nil?

      timers.delete(id) unless entry[:repeat]
      entry[:block].call
      true
    end

    # Run every one-shot that is due, and keep running any that were scheduled
    # while running — which is exactly what SketchUp's own loop does, and what a
    # coalescing queue has to survive.
    def fire_timers(limit = 8)
      fired = 0
      limit.times do
        ids = timers.reject { |_id, t| t[:repeat] }.keys
        break if ids.empty?

        ids.each { |id| fired += 1 if fire_timer(id) }
      end
      fired
    end

    def toolbars
      @toolbars ||= []
    end

    def add_context_menu_handler(&block)
      (context_menu_handlers << block).size
    end

    def context_menu_handlers
      @context_menu_handlers ||= []
    end

    attr_accessor :panel_path

    # UI.openpanel / UI.savepanel return a path or nil when cancelled. Tests set
    # `UI.panel_path` to choose which.
    def openpanel(_title = nil, _dir = nil, _filter = nil)
      @panel_path
    end

    def savepanel(_title = nil, _dir = nil, _name = nil)
      @panel_path
    end

    # UI.inputbox(prompts, defaults, list, title) -> Array<String>, or false
    # when the user cancels. Tests set `UI.inputbox_result` to choose; nil
    # means "the user pressed OK without editing", which returns the defaults.
    attr_accessor :inputbox_result

    def inputbox(prompts, defaults = [], list = [], title = nil)
      inputbox_calls << { :prompts => prompts, :defaults => defaults,
                          :list => list, :title => title }
      return defaults if @inputbox_result.nil?

      @inputbox_result
    end

    def inputbox_calls
      @inputbox_calls ||= []
    end

    def messagebox(text, _type = nil)
      messageboxes << text
      1
    end

    def messageboxes
      @messageboxes ||= []
    end

    def beep
      @beeps = (@beeps || 0) + 1
    end

    # Cursors. Recorded rather than ignored: "the tool put the cursor back when
    # it deactivated" is a real assertion, and it is the only part of the cursor
    # story that is testable off hardware.
    attr_reader :cursor

    def set_cursor(id)
      @cursor = id
      cursor_log << id
      true
    end

    def cursor_log
      @cursor_log ||= []
    end

    def create_cursor(_path, _hot_x = 0, _hot_y = 0)
      @next_cursor_id = (@next_cursor_id || 900) + 1
    end

    attr_reader :beeps

    def reset_test_state!
      @menus = {}
      @timers = {}
      @next_timer_id = 0
      @toolbars = []
      @context_menu_handlers = []
      @messageboxes = []
      @inputbox_calls = []
      @inputbox_result = nil
      @panel_path = nil
      HtmlDialog.reset_test_state!
      @beeps = 0
      @scale_factor = 1.0
      @cursor = nil
      @cursor_log = []
      @next_cursor_id = 900
    end
  end
end

# --------------------------------------------------------------- sketchup.rb
# file_loaded? / file_loaded are plain global functions defined by SketchUp's
# own sketchup.rb, and the root loader and main.rb both use them to make
# registration idempotent across a development reload.
HTU_LOADED_FILES = []

module Kernel
  def file_loaded?(path)
    HTU_LOADED_FILES.include?(path)
  end

  def file_loaded(path)
    HTU_LOADED_FILES << path unless HTU_LOADED_FILES.include?(path)
    HTU_LOADED_FILES
  end
end

# ------------------------------------------------------------- misc globals
# Length is a Float subclass in SketchUp; almost everything we test only needs
# inches in and inches out, so Float#to_l is the identity by default.
#
# The exception is the FORMATTER. Length#to_s renders according to the model's
# own unit, format and precision settings, which Tier 1 has no access to and
# does not try to reproduce — TC_Glyph_Format covers the real output on the
# real host. What Tier 1 does own is everything wrapped around it: stripping
# the approximate-value prefix, translit, and the TOFU rule. A test that needs
# to exercise that sets HtuTest.length_format, and to_l then yields an object
# whose to_s runs it.
class HtuFakeLength
  def initialize(inches)
    @inches = inches
  end

  attr_reader :inches

  def to_f
    @inches
  end

  def to_l
    self
  end

  def to_s
    HtuTest.length_format.call(@inches)
  end
end

class Float
  def to_l
    HtuTest.length_format ? HtuFakeLength.new(self) : self
  end
end

class Integer
  def to_l
    to_f.to_l
  end
end

# String#to_l is how SketchUp parses typed input, and ArgumentError on garbage
# is the documented behaviour that Units.parse and Settings#to_inches both rely
# on. The unit suffixes are the ones a user actually types.
class String
  HTU_LENGTH = /\A([+-]?(?:\d+\.?\d*|\.\d+))\s*(mm|cm|m|km|in|ft|yd|"|')?\z/.freeze
  HTU_PER_INCH = {
    'mm' => 25.4, 'cm' => 2.54, 'm' => 0.0254, 'km' => 0.0000254,
    'in' => 1.0, '"' => 1.0, 'ft' => 1.0 / 12.0, "'" => 1.0 / 12.0, 'yd' => 1.0 / 36.0
  }.freeze

  def to_l
    match = HTU_LENGTH.match(strip)
    raise ArgumentError, "invalid length: #{inspect}" if match.nil?

    (match[1].to_f / HTU_PER_INCH.fetch(match[2], 1.0)).to_l
  end
end

GL_LINES = 1
GL_LINE_STRIP = 2
GL_LINE_LOOP = 3
GL_TRIANGLES = 4
GL_TRIANGLE_STRIP = 5
GL_TRIANGLE_FAN = 6
GL_QUADS = 7
GL_QUAD_STRIP = 8
GL_POLYGON = 9

# The three DOCUMENTED modifier masks. Values as published by SketchUp; the
# button-state bits in the same integer are deliberately absent, because
# Interact::Modifiers must never read them (they differ between platforms).
CONSTRAIN_MODIFIER_MASK = 1
COPY_MODIFIER_MASK = 2
ALT_MODIFIER_MASK = 32

# Menu-item validation return values.
MF_ENABLED = 0
MF_GRAYED = 1
MF_DISABLED = 2
MF_CHECKED = 4
MF_UNCHECKED = 8

TextAlignLeft = 0
TextAlignCenter = 1
TextAlignRight = 2
TextVerticalAlignBaseline = 0
TextVerticalAlignBottom = 1
TextVerticalAlignCenter = 2
TextVerticalAlignTop = 3

# ------------------------------------------------------------- HtuScalePlusPlus root
# The real root loader (src/htu_scale++.rb) registers a SketchupExtension, which
# is exactly the part Tier 1 must not run. So the handful of constants it
# publishes are declared here instead, and the tests load the individual source
# files directly.
module HtuScalePlusPlus
  PLUGIN_NAME    = 'HTU Scale++'
  PLUGIN_ID      = 'htu_scale++'
  PLUGIN_VERSION = '0.1.0'
  PLUGIN_AUTHOR  = 'Trinh Van Phuc'
  MIN_SU_VERSION = 23

  SRC_ROOT = File.expand_path(File.join(__dir__, '..', '..', 'src'))
  PATH_ROOT = SRC_ROOT
  PATH = File.join(SRC_ROOT, PLUGIN_ID)

  # Overridable per test: tc_px reloads px.rb under both unit hypotheses.
  HOST_VERSION = (ENV['HTU_HOST_VERSION'] || '26').to_i
end

# Loads source files by name, in dependency order, exactly as main.rb does.
module HtuTest
  # Kept in step with HtuScalePlusPlus::FILES by tc_layering, which fails if a src
  # file exists that nothing loads — in either list.
  FILES = %w[
    errors platform px metrics palette signal log guard json_store
    settings settings_schema
    geo/vec2 geo/oriented_box render/text/length_format render/text/flatten
    render/text/tess render/text/font render/text/cache
    units ui2d/hit_regions render/text/renderer
    model/baseline model/target model/target_resolver model/solver model/applier
    model/snapping model/parent_fit model/reference_dims model/favorites
    model/favorites_csv
    render/prims render/canvas render/projector render/icons render/perf
    render/repaint render/extents render/axis_lock render/parts/silhouette render/parts/axes
    render/parts/handles
    render/parts/dimensions render/parts/tooltip
    render/layout render/hud
    interact/modifiers interact/cursors interact/machine interact/vcb
    interact/gesture interact/actions interact/context_menu interact/scale_tool
    interact/overlay_installer interact/scale_overlay
    dialogs/host dialogs/settings_dialog dialogs/favorites_dialog
    dialogs/add_sizes_dialog
    app/session app/commands app/menus app/observers
    app/model_binding app/boot
  ].freeze

  class << self
    # nil means "Float#to_l is the identity"; a callable means "to_l yields a
    # HtuFakeLength whose to_s runs this".
    attr_accessor :length_format
  end

  def self.src(name)
    File.join(HtuScalePlusPlus::PATH, "#{name}.rb")
  end

  def self.load_all
    FILES.each { |name| require src(name) }
    true
  end

  # A scratch data directory, so a test never writes into the real one — and
  # never leaves one behind either: without the at_exit, every run would add a
  # directory to TEMP forever.
  def self.sandbox!
    @sandbox ||= begin
      dir = Dir.mktmpdir('htu_scale++_test')
      # Minitest::after_run, NOT at_exit. minitest's own runner IS an at_exit
      # hook registered when this file requires it, and at_exit runs LIFO — so
      # an at_exit here would delete the sandbox BEFORE a single test ran.
      cleanup = lambda do
        FileUtils.remove_entry(dir)
      rescue StandardError
        nil
      end
      defined?(Minitest) ? Minitest.after_run(&cleanup) : at_exit(&cleanup)
      dir
    end
    HtuScalePlusPlus::Platform.data_dir = @sandbox
  end

  # Every module with process-wide state, back to a known baseline. Called from
  # setup in each test case: minitest randomises order, so leakage between
  # cases would be a heisenbug rather than a failure.
  def self.reset!
    Sketchup.reset_test_state!
    UI.reset_test_state!
    HtuScalePlusPlus::Settings.forget_cache!
    HtuScalePlusPlus::Settings.on_change.clear!
    HtuScalePlusPlus::Log.start(:level => 'off', :to_file => false)
    HtuScalePlusPlus::Model::Baseline.clear_memo!
    HtuScalePlusPlus::Model::Applier.forget_all!
    @length_format = nil
    HtuScalePlusPlus::Render::Text::Renderer.forget!
    HtuScalePlusPlus::Interact::Cursors.forget!
    HtuScalePlusPlus::Interact::Modifiers.forget!
    HtuScalePlusPlus::Interact::ContextMenu.forget!
    HtuScalePlusPlus::App::Commands.forget!
    HtuScalePlusPlus::App::Menus.forget!
    HtuScalePlusPlus::Session.reset_all!
    HtuScalePlusPlus::Interact::Actions.forget!
    HtuScalePlusPlus::Dialogs::Host.forget!
    HtuScalePlusPlus::App::ModelBinding.forget!
    HtuScalePlusPlus::Model::Favorites.forget!
    # forget! drops the MEMO; the store is a file in the shared sandbox and
    # outlives it. Without this, favourites accumulate across cases and a test
    # that counts rows passes or fails by minitest's random seed.
    HtuScalePlusPlus::JsonStore.delete(HtuScalePlusPlus::Model::Favorites::STORE)
    sandbox!
    true
  end
end

HtuTest.load_all
HtuTest.sandbox!
