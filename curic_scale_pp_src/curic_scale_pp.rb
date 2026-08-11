# =============================================================================
#  Curic Scale++ 1.1.2 — extension registration entry point
# =============================================================================
#  Original plaintext registration file, with one change: the
#  `load_rubyencoder_helper` require is gone. That helper exists only to warn
#  the user when the RubyEncoder loader (RGLoader) is missing; this build is
#  fully plaintext and never touches RGLoader, so the helper would otherwise
#  pop a spurious "Missing RubyEncoder" dialog 10 seconds after startup.
#
#  SketchUp loads this file at startup; it registers the extension, and
#  SketchupExtension then loads curic_scale_pp/loader.rb, which pulls in the
#  rest of the plugin in dependency order.
# =============================================================================

require 'sketchup.rb'
require 'extensions.rb'

module CURIC
  module ScalePlusPlus
    PLUGIN = self

    PLUGIN_NAMESPACE = 'Curic'.freeze
    PLUGIN_ID        = 'Scale++'.freeze
    PLUGIN_NAME      = "#{PLUGIN_NAMESPACE} #{PLUGIN_ID}".freeze
    PLUGIN_VERSION   = '1.1.2'.freeze

    FILENAMESPACE = File.basename(__FILE__, '.*')
    PATH_ROOT     = File.dirname(__FILE__).freeze
    PATH          = File.join(PATH_ROOT, FILENAMESPACE).freeze

    unless file_loaded?(__FILE__)
      ex = SketchupExtension.new(PLUGIN_NAME, "#{PATH}/loader")
      ex.version     = PLUGIN_VERSION
      ex.copyright   = 'CURIC © 2026–2028'
      ex.creator     = 'Trinh Van Phuc'
      ex.description = 'Scale++'
      Sketchup.register_extension(ex, true)
      PLUGIN_EX = ex
    end
  end
end

file_loaded(__FILE__)
