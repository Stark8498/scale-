# frozen_string_literal: true

# A scriptable, RECORDING Sketchup::View.
#
# Scriptable rather than realistic on purpose: the interesting layout cases are
# the ones a real camera makes hard to arrange — a corner projecting exactly
# onto the centroid, an edge-on axis, screen_coords returning nil. Here they
# are one line of setup each.
#
# Recording at the VIEW boundary rather than behind a canvas double, which is
# what docs/PLAN.md §11 sketched. The boundary is where SketchUp actually is,
# so recording here proves three things a canvas double cannot: that the
# batching law holds (one draw2d call per batch, GL_LINES/GL_TRIANGLES/GL_QUADS
# only), that Canvas really does memoise pen state, and that coordinates went
# through the Px conversion for the host being simulated.
class FakeView
  Call = Struct.new(:kind, :mode, :points, :color, :width, :stipple, :text,
                    keyword_init: true)

  # A camera double. Layout fingerprints the camera to decide whether a frame
  # is stale, so it has to be present and it has to be able to change.
  class FakeCamera
    attr_accessor :eye, :target, :up, :fov, :perspective

    def initialize
      @eye = Geom::Point3d.new(0, -100, 50)
      @target = Geom::Point3d.new(0, 0, 0)
      @up = Geom::Vector3d.new(0, 0, 1)
      @fov = 35.0
      @perspective = true
    end

    def perspective?
      @perspective
    end
  end

  attr_accessor :projection, :raise_on_viewport, :raise_on_draw
  attr_reader :calls, :camera, :invalidations

  def initialize(vpwidth: 1600, vpheight: 900)
    @vpwidth = vpwidth
    @vpheight = vpheight
    @raise_on_viewport = false
    @raise_on_draw = false
    @calls = []
    @invalidations = 0
    @camera = FakeCamera.new
    @pen = { :color => nil, :width => nil, :stipple => nil }
    # Default projection: drop Z, scale by 10, centre the origin in the
    # viewport, Y flipped because screen Y points down. Deterministic and
    # invertible by hand, and nothing like a real camera — which is the point.
    @projection = lambda do |point|
      Geom::Point3d.new((point[0] * 10.0) + 800.0, (point[1] * -10.0) + 450.0, 0)
    end
  end

  # An axonometric projection: every DEF axis gets its OWN screen direction.
  # The default deliberately drops Z, which is fine for a silhouette but makes
  # a test about three dimension lines silently a test about two — a Z axis
  # that projects to zero length has no direction and is correctly dropped.
  # Still exact and invertible by hand.
  def axonometric!
    @projection = lambda do |point|
      Geom::Point3d.new(800.0 + (point[0] * 10.0) - (point[2] * 5.0),
                        450.0 - (point[1] * 10.0) - (point[2] * 8.0), 0)
    end
    self
  end

  def vpwidth
    raise 'viewport unavailable' if @raise_on_viewport

    @vpwidth
  end

  def vpheight
    raise 'viewport unavailable' if @raise_on_viewport

    @vpheight
  end

  # Documented to return nil when the point cannot be projected. Scripts that
  # need that case set a projection returning nil.
  def screen_coords(point)
    @projection.call(point)
  end

  def invalidate
    @invalidations += 1
  end

  # ------------------------------------------------------------- pen state

  def drawing_color=(color)
    @pen[:color] = color
    @calls << Call.new(:kind => :color, :color => color)
    color
  end

  def line_width=(width)
    @pen[:width] = width
    @calls << Call.new(:kind => :width, :width => width)
    width
  end

  def line_stipple=(stipple)
    @pen[:stipple] = stipple
    @calls << Call.new(:kind => :stipple, :stipple => stipple)
    stipple
  end

  def draw2d(mode, points)
    raise 'draw2d exploded' if @raise_on_draw

    @calls << Call.new(:kind => :draw2d, :mode => mode, :points => points,
                       :color => @pen[:color], :width => @pen[:width],
                       :stipple => @pen[:stipple])
    true
  end

  def draw_text(point, text, options = {})
    @calls << Call.new(:kind => :text, :points => [point], :text => text,
                       :color => options[:color])
    true
  end

  # ------------------------------------------------------------- assertions

  def reset_calls!
    @calls = []
    @pen = { :color => nil, :width => nil, :stipple => nil }
    self
  end

  def draws(mode = nil)
    found = @calls.select { |c| c.kind == :draw2d }
    mode ? found.select { |c| c.mode == mode } : found
  end

  def texts
    @calls.select { |c| c.kind == :text }
  end

  def pen_changes
    @calls.count { |c| %i[color width stipple].include?(c.kind) }
  end

  # Every coordinate that reached draw2d, flattened. Used to prove no NaN or
  # Infinity ever crosses the boundary — one of either raises or hangs the
  # driver, every frame, forever.
  def drawn_coordinates
    draws.flat_map { |c| c.points.flat_map { |p| [p.x, p.y] } }
  end
end
