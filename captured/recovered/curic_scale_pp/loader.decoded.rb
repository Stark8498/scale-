# =============================================================================
#  Curic Scale++ — loader.rb  [DECODED — real source, from the captured AST]
# =============================================================================
#  This IS the genuine decompiled loader (not a reconstruction). Its AST was in
#  the capture all along as the call#1 buffer `ast1_call1_freed_sz8643_id165.bin`
#  but MAPPING.txt mislabeled call#1 with a coincidental koi8-r encoding-table
#  buffer (higher idScore), so it was missed earlier. Decoded with the fixed
#  decoder; `ruby -c` clean. The encrypted `loader.rb` remains the working entry
#  (rgloader); this file is the readable equivalent.
# =============================================================================

require("sketchup.rb")
require("uri")

require("sketchup.rb")
require("uri")
module CURIC
  class << self
    attr_accessor(:tools_command, :plugins_command)
  end
  @tools_command ||= UI.menu("Tools").add_submenu("Curic")
  @plugins_command ||= UI.menu("Plugins").add_submenu("Curic")
  module ScalePlusPlus
    PATH_R = File.join(File.dirname(__FILE__), "Resources")
    IS_WIN = Sketchup.platform == :platform_win
    IS_OSX = Sketchup.platform == :platform_osx
    SCALE_FACTOR = UI.scale_factor
    TEMP_DIMS = File.join(PATH_R, "dims.csv")
    Sketchup.require("#{PATH}/utils")
    Sketchup.require("#{PATH}/main")
    Sketchup.require("#{PATH}/pet_toolbar")
    Sketchup.require("#{PATH}/radial_menu")
    Sketchup.require("#{PATH}/tool")
    Sketchup.require("#{PATH}/scale_tool")
    Sketchup.require("#{PATH}/dims")
    Sketchup.require("#{PATH}/observer")
    Sketchup.require("#{PATH}/overlay")
    Sketchup.require("#{PATH}/licensing")
    Sketchup.require("#{PATH}/license_ui")
    class << self
      attr_reader(:observer)
    end
    class << self
      attr_accessor(:settings, :response, :request)
    end
    @settings = Settings.new(PLUGIN_NAME)
    @settings.set_default(:dim_offset, 20)
    DIM_SMALL = 0
    DIM_MEDIUM = 1
    DIM_LARGE = 2
    @settings[:dim_text_size] = DIM_SMALL
    def self.active_overlay(model = Sketchup.active_model)
      unless model.is_a?(Sketchup::Model)
        return
      end
      overlay = model.overlays.find do |o|
  o.is_a?(CURIC::ScalePlusPlus::ScalePP2Overlay)
end
      overlay
    end
    def self.create_menu
      subplugins = CURIC.plugins_command.add_submenu(PLUGIN_ID)
      subplugins.add_item("License") do
        PLUGIN::Licensing.register_license
      end
      subplugins.add_item("Check for Update") do
        PLUGIN::Update.check
      end
      UI.start_timer(10, false) do
        PLUGIN::Update.check(true)
      end
      ex = IS_WIN ? "svg" : "pdf"
      cmd = UI::Command.new(PLUGIN_ID) do
  CURIC::ScalePlusPlus.toggle
end
      cmd.small_icon = File.join(PATH_R, "icon.#{ex}")
      cmd.large_icon = File.join(PATH_R, "icon.#{ex}")
      cmd.tooltip = "Toggle Scale++"
      cmd.status_bar_text = "Toggle Scale++ Overlay"
      cmd.set_validation_proc do
        if PLUGIN.active_overlay && PLUGIN.active_overlay.enabled?
          MF_CHECKED
        else
          MF_ENABLED
        end
      end
      PLUGIN.build_commands
      tb = UI::Toolbar.new(PLUGIN_NAME)
      tb.add_item(cmd)
      UI.start_timer(0.099999999976716936, false) do
        tb.restore
      end
      CURIC.tools_command.add_item(cmd)
      @observer = ScalePP2Observer.new
      ex = Sketchup.extensions["Curic Behavior"]
      if ex && ex.load_on_start?
      end
    end
    TYPE_PACKAGE = false
    PATH_CONFIG = File.join(PATH, "config")
    CONFIG_FILE = File.join(PATH_CONFIG, "license.dat")
    init_license_config
    file = __FILE__
    unless file_loaded?(file)
      if Sketchup.version.to_i < 23
        UI.messagebox("#{PLUGIN_NAME} only support SketchUp 23+!")
        if PLUGIN.load_on_start?
          PLUGIN_EX.uncheck
        end
      else
        create_menu
      end
      file_loaded(file)
    end
  end
end
