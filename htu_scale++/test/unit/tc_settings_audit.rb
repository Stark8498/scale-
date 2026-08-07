# frozen_string_literal: true

require_relative '../support/su_stub'

# Feature #17 is "settings persistence", and the way that feature rots is not a
# crash — it is a preference the dialog offers that nothing reads, or a
# consumer reading a key nobody declares (which returns nil and takes the
# `else` branch forever). This is the coupling guard that makes the feature
# real rather than nominal.
class TcSettingsAudit < Minitest::Test
  Settings = HtuScalePlusPlus::Settings
  SRC = HtuScalePlusPlus::PATH

  # Settings' own API surface, as distinct from the schema keys.
  API = %i[
    defs on_change define key? get set load! reset! to_h forget_cache!
    snap_increment_length describe SECTION SCHEMA_VERSION
  ].freeze

  # Keys declared but not consumed YET, each with the milestone that will
  # consume it. This list may only ever SHRINK: the test below fails if an
  # entry here has acquired a consumer, which forces the removal rather than
  # letting the allowlist quietly become the permanent state of affairs.
  # snap_to_reference stays here through M5 on purpose. Model::Snapping COULD
  # name it today, but the reference dimensions it would filter do not exist
  # until M7 — so the consumer would be textual, the audit would go green, and
  # the key would look wired up while doing nothing. That is the exact illusion
  # this file exists to prevent, so it waits for the data.
  # EMPTY, as of M7 — and it stays empty. Every one of the eighteen keys has a
  # real consumer that a grep can find. A key added from here on has to arrive
  # with the code that reads it, or land on this list naming the milestone that
  # will read it; the shrink-only test below is what stops the list becoming a
  # place to park good intentions.
  PENDING = {}.freeze

  def src_files
    Dir.glob(File.join(SRC, '**', '*.rb')).sort
  end

  # Both call shapes: the generated accessor (`Settings.axis_lock`) and the
  # internal one (`get(:schema_version)`), which is how the module reads its
  # own keys.
  #
  # COMMENTS ARE STRIPPED FIRST, and that is not a detail. Settings' own
  # documentation cites `Settings.axis_lock` and `Settings.snap_increment` as
  # examples, and counting those as consumers made two keys look wired up when
  # nothing reads them — the exact illusion this audit exists to prevent.
  # The bare `get(:key)` / `set(:key, v)` form is scanned ONLY inside Settings'
  # own files. Elsewhere it is a false positive waiting to happen: `set(:x)` is
  # an ordinary Ruby method call, and Interact::Cursors#reset calling
  # `set(:default)` had this audit reporting a setting named `default` that no
  # schema could ever declare (D48). Settings is the only module that reads its
  # own keys through the internal form, so that is the only place to look.
  def referenced
    names = []
    src_files.each do |file|
      source = code_only(File.read(file))
      names.concat(source.scan(/Settings\.([a-z_][a-z0-9_]*[?!]?)\s*=?/).flatten)
      next unless File.basename(file).start_with?('settings')

      names.concat(source.scan(/(?:^|\W)(?:get|set)\(:([a-z_][a-z0-9_]*)/).flatten)
    end
    names.map(&:to_sym).uniq
  end

  def code_only(source)
    source.lines.reject { |line| line.lstrip.start_with?('#') }
          .map { |line| line.sub(/\s+#(?!\{).*\z/, '') }
          .join("\n")
  end

  def test_every_referenced_setting_exists_in_the_schema
    unknown = referenced.reject { |name| Settings.key?(name) || API.include?(name) }
    assert_empty(unknown, "referenced but not declared: #{unknown.inspect}")
  end

  def test_every_declared_setting_is_consumed_or_explicitly_pending
    used = referenced
    orphans = Settings.defs.keys.reject { |name| used.include?(name) || PENDING.key?(name) }
    assert_empty(orphans, "declared but nothing reads it: #{orphans.inspect}")
  end

  def test_the_pending_list_only_shrinks
    used = referenced
    arrived = PENDING.keys.select { |name| used.include?(name) }
    assert_empty(arrived,
                 "these now have consumers and must be removed from PENDING: #{arrived.inspect}")
  end

  def test_pending_entries_name_a_real_key_and_a_milestone
    PENDING.each do |name, milestone|
      assert(Settings.key?(name), "PENDING lists #{name}, which is not a setting")
      assert_match(/\AM[1-8] /, milestone, "PENDING[#{name}] has no milestone")
    end
  end

  # Metrics is craft, Settings is choice. A name in both means two sources of
  # truth for one number, and they will disagree.
  def test_metrics_declares_no_settings_key
    metric_names = HtuScalePlusPlus::Metrics.names.map { |c| c.to_s.downcase.to_sym }
    overlap = metric_names & Settings.defs.keys
    assert_empty(overlap, "declared in both Metrics and Settings: #{overlap.inspect}")
  end

  def test_generated_settings_doc_is_in_step_with_the_schema
    doc = File.join(File.dirname(SRC), '..', 'docs', 'settings.md')
    skip('docs/settings.md not generated yet — run `rake docs:settings`') unless File.exist?(doc)

    text = File.read(doc)
    missing = Settings.defs.keys.reject { |name| text.include?("`#{name}`") }
    assert_empty(missing, "docs/settings.md is stale — run `rake docs:settings`")
  end
end
