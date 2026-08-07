# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # The one Group or ComponentInstance being scaled, plus everything derived
    # from it that the rest of the extension is allowed to ask for.
    #
    # Two frames, and confusing them is the bug class this class exists to
    # prevent:
    #
    #   DEF space   — the definition's own coordinates. The oriented box, the
    #                 fixed point and the scale factors all live here, and so
    #                 the scaling operator S is a DEF-space operator (D19).
    #   WORLD       — edit_transform * entity.transformation. Used ONLY to
    #                 project to the screen. Never to solve.
    #
    # entity.transformation maps DEF into the CONTAINING CONTEXT, not the world,
    # which is why to_world has to compose model.edit_transform: with a group
    # open for editing, the context is the group, and a projection that forgets
    # this draws the silhouette in the wrong place for every nested target.
    class Target
      attr_reader :entity, :entity_id, :definition, :model, :box, :t0, :edit_tf

      def initialize(entity, model)
        @entity = entity
        @model = model
        # onElementRemoved yields an entity_id and nothing else, so the id has
        # to be cached at acquisition — by the time the callback fires, the
        # entity is gone and `entity.entityID` raises.
        @entity_id = entity.entityID
        @definition = entity.definition
        @box = Geo::OrientedBox.from_definition(@definition)
        @edit_tf = read_edit_transform(model)
        @t0 = entity.transformation
      end

      # Snapshot the pre-gesture matrix. Called by Applier.begin_gesture, and
      # nowhere else — every mouse-move recomputes from THIS matrix rather than
      # accumulating onto the live one, because accumulated float error
      # compounds visibly across a long drag (D24).
      def refresh_t0!
        @t0 = @entity.transformation
        self
      end

      # onActivePathChanged: the user opened or closed a group, so the context
      # our transformation is relative to has changed underneath us.
      def refresh_edit_tf!
        @edit_tf = read_edit_transform(@model)
        self
      end

      def to_world
        @edit_tf * @entity.transformation
      end

      def to_world0
        @edit_tf * @t0
      end

      # Inches of world length per unit of DEF length along axis i, taken from
      # the PRE-GESTURE matrix so the gain does not drift mid-drag.
      #
      # SketchUp parks a uniform scale in element 15 of the matrix rather than
      # on the diagonal (Transformation.scaling(2) yields axes of length 1 and
      # a[15] == 0.5), so dividing by it is not defensive padding — omit it and
      # every uniformly scaled instance reports the wrong length.
      def axis_len(index)
        scale_of(to_world0, index)
      end

      def axis_lens
        [0, 1, 2].map { |i| axis_len(i) }
      end

      # Current WORLD length of the box along DEF axis i, in inches.
      def length(index)
        @box.spans_def[index] * axis_len(index)
      end

      def lengths
        [0, 1, 2].map { |i| length(i) }
      end

      # The same measurements taken from the LIVE matrix rather than the
      # pre-gesture one.
      #
      # Two families, and the split is load-bearing. The solver's gain must not
      # drift as the object it is scaling changes shape, so it reads axis_len
      # (frozen at mouse-down). The dimension label must show what the object
      # measures RIGHT NOW, so it reads live_length. Feeding either one the
      # other's matrix is a bug that looks like the tool lagging by one frame.
      def live_axis_len(index)
        scale_of(to_world, index)
      end

      def live_length(index)
        @box.spans_def[index] * live_axis_len(index)
      end

      def live_lengths
        [0, 1, 2].map { |i| live_length(i) }
      end

      def name
        n = @entity.respond_to?(:name) ? @entity.name.to_s : ''
        return n unless n.empty?

        @definition.respond_to?(:name) ? @definition.name.to_s : ''
      rescue StandardError
        ''
      end

      # Dynamic components recompute their own geometry from attributes when
      # scaled, so a plain transformation write can be silently reverted or
      # doubled by their onScale handler. We do not refuse them — we warn, once,
      # because refusing would exclude a large slice of real models.
      def dynamic?
        !@entity.attribute_dictionary('dynamic_attributes').nil?
      rescue StandardError
        false
      end

      def valid?
        !@entity.nil? && @entity.valid?
      rescue StandardError
        false
      end

      # Cheap per-frame change detector. Rounded, because the last bits of a
      # Float differ between two mathematically identical compositions and we
      # do not want to invalidate the layout on noise.
      def xform_key
        @entity.transformation.to_a.map { |v| v.round(9) }.join(',')
      rescue StandardError
        ''
      end

      def to_s
        "#<Target #{name.inspect} id=#{@entity_id} spans=#{@box.spans_def.inspect}>"
      end

      private

      # Length of the matrix's column `index`, divided out by element 15.
      #
      # SketchUp parks a uniform scale in element 15 rather than on the diagonal
      # (Transformation.scaling(2) yields axes of length 1 and a[15] == 0.5), so
      # dividing by it is not defensive padding — omit it and every uniformly
      # scaled instance reports the wrong length.
      def scale_of(matrix, index)
        a = matrix.to_a
        base = index * 4
        w = a[15].to_f
        w = 1.0 if w.abs < 1.0e-12
        Math.sqrt((a[base]**2) + (a[base + 1]**2) + (a[base + 2]**2)) / w
      rescue StandardError => e
        Log.exception('Target.scale_of', e)
        1.0
      end

      # model.edit_transform is IDENTITY at the top level and the accumulated
      # transformation of the open instance path otherwise.
      def read_edit_transform(model)
        tf = model.respond_to?(:edit_transform) ? model.edit_transform : nil
        tf || Geom::Transformation.new
      rescue StandardError => e
        Log.exception('Target.read_edit_transform', e)
        Geom::Transformation.new
      end
    end
  end
end
