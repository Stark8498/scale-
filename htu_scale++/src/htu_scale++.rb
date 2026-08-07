# frozen_string_literal: true

# HtuScalePlusPlus — enhanced Scale tool for SketchUp.
#
# This is the extension's ROOT LOADER. Per the Extension Warehouse requirements it
# must contain registration only — no feature logic, no requires of our own files
# beyond the entry point handed to SketchupExtension.

require 'sketchup.rb'
require 'extensions.rb'

module HtuScalePlusPlus
  # What the user sees: the Extensions menu entry, the Extension Manager row,
  # the Warehouse listing. Free-form, unlike PLUGIN_ID and the module name,
  # which have to be a legal path and a legal Ruby constant respectively — the
  # `++` cannot appear in either of those (D84).
  PLUGIN_NAME    = 'HTU Scale++'
  PLUGIN_ID      = 'htu_scale++'
  PLUGIN_VERSION = '0.1.0'
  PLUGIN_AUTHOR  = 'Trinh Van Phuc'

  # Minimum host version. We rely on Sketchup::Overlay, which landed in SU2023.
  MIN_SU_VERSION = 23

  FILENAMESPACE = File.basename(__FILE__, '.*')
  PATH_ROOT     = File.dirname(__FILE__)
  PATH          = File.join(PATH_ROOT, FILENAMESPACE)

  # Sketchup.version is a String like "23.0.419"; to_i yields the major year.
  HOST_VERSION = Sketchup.version.to_i

  unless file_loaded?(__FILE__)
    if HOST_VERSION < MIN_SU_VERSION
      # Two things this deliberately does NOT do.
      #
      # It does not raise: a raise during the extension load pass aborts that pass
      # and can take unrelated extensions down with it.
      #
      # It does not call UI.messagebox inline either. A modal dialog opened while
      # SketchUp is still loading extensions blocks startup behind a window the
      # user may not even have focus on. Defer it to the first idle tick, by which
      # point the application is interactive.
      UI.start_timer(0, false) do
        UI.messagebox(
          "#{PLUGIN_NAME} #{PLUGIN_VERSION} requires SketchUp 20#{MIN_SU_VERSION} or newer " \
          "(it uses the Overlay API introduced in that release).\n\n" \
          "Detected: SketchUp #{Sketchup.version}."
        )
      end
    else
      extension = SketchupExtension.new(PLUGIN_NAME, File.join(PATH, 'main'))
      extension.version     = PLUGIN_VERSION
      extension.creator     = PLUGIN_AUTHOR
      extension.copyright   = "© 2026 #{PLUGIN_AUTHOR}"
      # This string is the Extension Warehouse listing. It must describe what the
      # extension does TODAY: it said "a toolbar that follows the cursor" until the
      # pet toolbar was removed (D43), which would have been a false claim on the
      # store page. See D71.
      extension.description =
        'Scale tool with in-viewport dimensions you can click and type into, ' \
        'control handles that stay separable on thin objects, snapping to round ' \
        'increments or to the size of a neighbouring object, and a store of ' \
        'favourite dimensions.'

      Sketchup.register_extension(extension, true)
      EXTENSION = extension
    end

    file_loaded(__FILE__)
  end
end
