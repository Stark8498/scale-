# frozen_string_literal: true

module HtuScalePlusPlus
  # One ancestor for everything HtuScalePlusPlus raises deliberately.
  #
  # The rule the rest of the codebase follows: rescue StandardError at the
  # boundaries we own (Tool callbacks, dialog callbacks, menu items, the draw
  # breaker) and let nothing at all escape into SketchUp's own callback loop —
  # an exception out of a Tool callback leaves the tool half-dead with no way
  # for the user to recover except restarting the application.
  #
  # These four exist so a rescue can be specific about what it is recovering
  # from. A bare `raise 'string'` is a RuntimeError and is indistinguishable
  # from a genuine bug in our own code, which is exactly the distinction the
  # breaker needs to make.
  class Error < StandardError; end

  # An operation was requested while the state machine forbids it: starting a
  # second SketchUp operation while one is open, updating a gesture that was
  # never begun. Always a programming error, never user input.
  class StateError < Error; end

  # A scale factor would collapse an axis below Metrics::MIN_EXTENT_IN.
  #
  # SU2023-2025 silently flatten the instance unrecoverably; SU2026 raises
  # ArgumentError from Geom::Transformation. Neither is acceptable, so
  # Model::Solver.clamp prevents it from ever reaching the API — this class
  # exists for the paths that cannot clamp (an explicit typed length of 0).
  class DegenerateScaleError < Error; end

  # A bounded resource was exhausted: the favourites cap, the reference-dimension
  # cap, the reference-dimension time budget.
  class LimitError < Error; end
end
