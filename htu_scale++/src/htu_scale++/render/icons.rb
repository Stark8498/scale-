# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # Where a command's artwork lives, and which file each of the two
    # `UI::Command` slots gets.
    #
    # TWO METHODS, NOT ONE, and that is the whole point of the file. A single
    # `icon(base)` helper inevitably assigns the 32 px raster to `small_icon`,
    # which produces a blurry downscale in the small toolbar AND never
    # references the 24 px asset that the Extension Warehouse requires to be
    # present. The two slots have different answers and so they get different
    # methods.
    #
    # `large_icon` prefers a VECTOR — SVG on Windows, PDF on Mac, which is what
    # SketchUp 2016+ accepts on each platform — and falls back to the 32 px
    # raster when the vector is missing, so a half-built icon set degrades to
    # something visible rather than to a blank button.
    module Icons
      DIR = 'icons'
      SMALL = '.24.png'
      LARGE = '.32.png'

      class << self
        def dir
          File.join(HtuScalePlusPlus::PATH, 'assets', DIR)
        end

        def path(name)
          File.join(dir, name)
        end

        # @return [String] absolute path; may not exist — SketchUp tolerates a
        #   missing icon with a blank button, and refusing to build the command
        #   at all would remove the user's only route to the feature.
        def small(base)
          path("#{base}#{SMALL}")
        end

        def large(base)
          vector = path("#{base}#{vector_extension}")
          File.file?(vector) ? vector : path("#{base}#{LARGE}")
        end

        # SketchUp reads SVG on Windows and PDF on Mac. Neither reads the
        # other's, so shipping both and choosing here is the only arrangement
        # that gives every user a crisp icon at every UI scale.
        def vector_extension
          Platform::MAC ? '.pdf' : '.svg'
        end

        def available?(base)
          File.file?(small(base)) && File.file?(path("#{base}#{LARGE}"))
        end

        # Every base that has at least a 24 px raster on disk. Used by
        # diagnostics and by the packaging gate.
        def bases
          Dir.glob(File.join(dir, "*#{SMALL}")).map do |file|
            File.basename(file, SMALL)
          end.sort
        end

        def missing(bases_wanted)
          bases_wanted.reject { |base| available?(base) }
        end
      end
    end
  end
end
