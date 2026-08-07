# frozen_string_literal: true

require_relative '../support/su_stub'
require 'ripper'

# The dependency graph is acyclic BY CONSTRUCTION, and this is what keeps it
# that way. Eight layers; a file may name constants only from strictly lower
# layers at load time, same-layer references must be call-time (inside a method
# body), and no file may name a constant from a higher layer at all.
#
# Parsed with Ripper rather than grepped, because "is this reference inside a
# method body" is a question about syntax, and a regex answering it is wrong on
# the first heredoc.
class TcLayering < Minitest::Test
  SRC = HtuScalePlusPlus::PATH

  # The full map from docs/PLAN.md §3, including files not yet written — so a
  # new file arrives with its layer already decided rather than being assigned
  # one retroactively to make the test pass.
  LAYERS = {
    'errors' => 0, 'platform' => 0, 'px' => 0, 'metrics' => 0, 'palette' => 0,
    'signal' => 0, 'log' => 0, 'guard' => 0, 'settings' => 0,
    'settings_schema' => 0, 'json_store' => 0,
    'geo/vec2' => 1, 'geo/oriented_box' => 1,
    'render/text/length_format' => 1, 'render/text/flatten' => 1,
    'render/text/tess' => 1, 'render/text/font' => 1, 'render/text/cache' => 1,
    'units' => 2, 'ui2d/hit_regions' => 2, 'render/text/renderer' => 2,
    'model/target' => 3, 'model/target_resolver' => 3, 'model/baseline' => 3,
    'model/solver' => 3, 'model/applier' => 3, 'model/snapping' => 3,
    'model/reference_dims' => 3, 'model/parent_fit' => 3, 'model/favorites' => 3,
    'model/favorites_csv' => 3,
    'render/prims' => 4, 'render/canvas' => 4, 'render/projector' => 4,
    'render/icons' => 4, 'render/perf' => 4, 'render/repaint' => 4,
    'render/extents' => 4, 'render/layout' => 4, 'render/hud' => 4,
    'render/parts/silhouette' => 4, 'render/parts/dimensions' => 4,
    'render/parts/handles' => 4, 'render/parts/tooltip' => 4,
    'render/parts/snap_ticks' => 4, 'render/parts/reference_ghosts' => 4,
    'interact/machine' => 5, 'interact/modifiers' => 5, 'interact/cursors' => 5,
    'interact/vcb' => 5, 'interact/actions' => 5, 'interact/context_menu' => 5,
    'interact/gesture' => 5, 'interact/scale_tool' => 5,
    'interact/scale_overlay' => 5, 'interact/overlay_installer' => 5,
    'dialogs/host' => 6, 'dialogs/favorites_dialog' => 6,
    'dialogs/settings_dialog' => 6,
    'app/session' => 7, 'app/model_binding' => 7, 'app/observers' => 7,
    'app/commands' => 7, 'app/toolbar' => 7, 'app/menus' => 7, 'app/boot' => 7,
    'main' => 8
  }.freeze

  # Which layer OWNS each published constant, keyed by the constant PATH as
  # written. Longest matching prefix wins.
  #
  # docs/PLAN.md §3 claims namespace granularity is enough because "nothing in
  # the design has two layers inside one top-level namespace". That is not true
  # of Render: render/text/{length_format,flatten,tess,font,cache} are L1 and
  # render/text/renderer is L2, while everything else under render/ is L4. With
  # a flat table, Units (L2) naming Render::Text::LengthFormat (L1) — which §3
  # itself specifies — reads as a jump from L2 to L4 and fails. Hence prefixes
  # (D47).
  CONST_LAYER = {
    'Error' => 0, 'StateError' => 0, 'DegenerateScaleError' => 0, 'LimitError' => 0,
    'Platform' => 0, 'Px' => 0, 'Metrics' => 0, 'Palette' => 0, 'Signal' => 0,
    'Log' => 0, 'DrawBreaker' => 0, 'Settings' => 0, 'JsonStore' => 0,
    'Geo' => 1,
    'Render::Text' => 1,
    'Render::Text::Renderer' => 2,
    'Units' => 2, 'UI2D' => 2,
    'Model' => 3,
    'Render' => 4,
    'Interact' => 5,
    'Dialogs' => 6,
    'App' => 7, 'Session' => 7
  }.freeze

  # Anything under render/ that must never appear: GL_POINTS had a documented
  # SU2024 bug where draw2d drew it in model space, and 3D view.draw has a
  # reported bug where it ignores drawing_color.
  RENDER_BANS = [
    [/\bGL_POINTS\b/, 'GL_POINTS had a SU2024 draw2d/model-space bug'],
    [/\bdraw_points\b/, 'draw_points is unreliable across versions'],
    [/\bview\.draw\(/, '3D view.draw may ignore drawing_color; use draw2d']
  ].freeze

  def src_files
    Dir.glob(File.join(SRC, '**', '*.rb')).sort
  end

  def relative(path)
    path.sub("#{SRC}/", '').sub(/\.rb\z/, '')
  end

  # --------------------------------------------------------------- the rule

  def test_every_source_file_has_a_declared_layer
    missing = src_files.map { |f| relative(f) }.reject { |name| LAYERS.key?(name) }
    assert_empty(missing, "no layer declared in docs/PLAN.md §3 for: #{missing.inspect}")
  end

  def test_no_file_references_an_equal_or_higher_layer_at_load_time
    violations = []
    src_files.each do |file|
      name = relative(file)
      layer = LAYERS[name]
      next if layer.nil?

      source = File.read(file)
      # A file may of course name what it defines itself — errors.rb declaring
      # `class StateError < Error` is not a dependency on anything.
      own = definitions(source)
      references(source).each do |ref|
        other = layer_of(ref[:name])
        next if other.nil?
        next if own.include?(ref[:name])
        next if other < layer
        next if other == layer && ref[:in_def]

        violations << "#{name}:#{ref[:line]} (L#{layer}) names #{ref[:name]} " \
                      "(L#{other})#{ref[:in_def] ? ' from a higher layer' : ' at load time'}"
      end
    end
    assert_empty(violations, violations.join("\n"))
  end

  # ------------------------------------------------------------- load chain

  def test_main_loads_exactly_the_files_that_exist
    listed = main_files
    on_disk = src_files.map { |f| relative(f) } - ['main']
    assert_equal(on_disk.sort, listed.sort,
                 'main.rb FILES and the source tree disagree')
  end

  def test_main_loads_in_layer_order
    layers = main_files.map { |name| LAYERS.fetch(name) }
    assert_equal(layers.sort, layers,
                 "main.rb FILES is not in layer order: #{main_files.zip(layers).inspect}")
  end

  def test_the_test_harness_loads_the_same_files_as_main
    assert_equal(main_files.sort, HtuTest::FILES.sort,
                 'test/support/su_stub.rb has drifted from main.rb')
  end

  # ------------------------------------------------------------- house rules

  def test_render_never_uses_the_banned_primitives
    offences = []
    src_files.select { |f| relative(f).start_with?('render/') }.each do |file|
      File.readlines(file).each_with_index do |line, index|
        next if line.lstrip.start_with?('#')

        RENDER_BANS.each do |pattern, why|
          offences << "#{relative(file)}:#{index + 1} #{why}" if line =~ pattern
        end
      end
    end
    assert_empty(offences, offences.join("\n"))
  end

  # instance.bounds is axis-aligned to the PARENT frame, so it over-reports for
  # anything rotated — silently, as a wrong number rather than an error.
  def test_nothing_reads_bounds_off_an_instance
    offences = []
    src_files.each do |file|
      File.readlines(file).each_with_index do |line, index|
        next if line.lstrip.start_with?('#')

        offences << "#{relative(file)}:#{index + 1}" if line =~ /(?<!definition)(?<!model)\.bounds\b/
      end
    end
    assert_empty(offences, "instance.bounds at: #{offences.join(', ')}")
  end

  def test_every_file_declares_frozen_string_literal
    missing = src_files.reject { |f| File.readlines(f).first.to_s.include?('frozen_string_literal') }
    assert_empty(missing.map { |f| relative(f) })
  end

  def test_nothing_uses_require_relative
    offences = src_files.select { |f| File.read(f) =~ /^\s*require_relative\b/ }
    assert_empty(offences.map { |f| relative(f) },
                 'require_relative cannot load the .rbe the Warehouse produces')
  end

  private

  # Longest matching prefix. 'Render::Text::LengthFormat' resolves through
  # 'Render::Text' to L1 rather than through 'Render' to L4.
  def layer_of(name)
    parts = name.split('::')
    until parts.empty?
      layer = CONST_LAYER[parts.join('::')]
      return layer unless layer.nil?

      parts.pop
    end
    nil
  end

  def main_files
    source = File.read(File.join(SRC, 'main.rb'))
    body = source[/FILES\s*=\s*\[(.*?)\]\.freeze/m, 1]
    refute_nil(body, 'could not find FILES in main.rb')
    body.scan(/'([^']+)'/).flatten
  end

  # @return [Array<Hash>] {name:, line:, in_def:} for every constant NAMED
  #   (not defined) in the source.
  def references(source)
    tree = Ripper.sexp(source)
    refute_nil(tree, 'source did not parse')
    out = []
    walk(tree, false, out)
    out
  end

  # @return [Set-ish Array<String>] constants this file itself declares
  def definitions(source)
    out = []
    collect_definitions(Ripper.sexp(source), out)
    out
  end

  def collect_definitions(node, out)
    return unless node.is_a?(Array)

    case node[0]
    when :module, :class
      consts_in(node[1], out)
    when :assign
      consts_in(node[1], out) if const_target?(node[1])
    end
    node.each { |child| collect_definitions(child, out) if child.is_a?(Array) }
  end

  def consts_in(node, out)
    return unless node.is_a?(Array)

    out << node[1] if node[0] == :@const
    node.each { |child| consts_in(child, out) if child.is_a?(Array) }
  end

  def walk(node, in_def, out)
    return unless node.is_a?(Array)

    case node[0]
    when :def, :defs
      # Everything below a def is call-time by definition.
      node.drop(1).each { |child| walk(child, true, out) }
    when :module, :class
      # The name being DEFINED is not a reference to anything.
      node.drop(2).each { |child| walk(child, in_def, out) }
    when :assign
      walk(node[2], in_def, out)
      walk(node[1], in_def, out) unless const_target?(node[1])
    when :const_path_ref, :top_const_ref
      # A::B::C is ONE reference to a path, not three references to A, B and C.
      # Flattening it is what lets CONST_LAYER distinguish Render::Text (L1)
      # from Render (L4) — see the note on that table.
      path = const_path(node)
      if path
        out << { :name => path[:name], :line => path[:line], :in_def => in_def }
      else
        node.each { |child| walk(child, in_def, out) if child.is_a?(Array) }
      end
    when :@const
      out << { :name => node[1], :line => node[2][0], :in_def => in_def }
    else
      node.each { |child| walk(child, in_def, out) if child.is_a?(Array) }
    end
  end

  # @return [Hash, nil] {name:, line:} for a constant path, nil if the node is
  #   not a pure constant path (`Foo::bar` is a method call, not a path).
  def const_path(node)
    return nil unless node.is_a?(Array)

    case node[0]
    when :@const
      { :name => node[1], :line => node[2][0] }
    when :var_ref, :top_const_ref, :top_const_field
      const_path(node[1])
    when :const_path_ref, :const_path_field
      left = const_path(node[1])
      right = const_path(node[2])
      return nil if left.nil? || right.nil?

      { :name => "#{left[:name]}::#{right[:name]}", :line => left[:line] }
    end
  end

  def const_target?(node)
    return false unless node.is_a?(Array)

    (node[0] == :var_field || node[0] == :const_path_field) &&
      node[1].is_a?(Array) && node[1][0] == :@const
  end
end
