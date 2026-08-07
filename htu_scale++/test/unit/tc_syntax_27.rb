# frozen_string_literal: true

require_relative '../support/su_stub'

# SketchUp 2023 runs Ruby 2.7. Syntax it cannot parse is not a lint offence and
# not a runtime error — it is a PARSE failure, so the file never loads at all
# and the user gets an extension that silently does nothing.
#
# Two independent legs, because neither is sufficient alone:
#
#   * Compiling every file proves the source parses under the RUNNING Ruby.
#     That is a real proof only when the running Ruby is 2.7 (it is, in CI's
#     syntax leg, and on this machine).
#   * The pattern gates catch 3.x-only constructs regardless of which Ruby is
#     running, which is what protects a developer on 3.2 from shipping an
#     endless def that their own interpreter is perfectly happy with.
class TcSyntax27 < Minitest::Test
  SRC = HtuScalePlusPlus::PATH

  # Each entry: the pattern, the Ruby version that introduced it, and what it
  # would do on SU2023.
  # The endless def needs TWO patterns, and the naive single one is a trap
  # worth spelling out because it was in the first draft of this gate:
  #
  #   /def\s+[\w=]+\s*(\(...\))?\s*=/  flags `def data_dir=(path)`, an ordinary
  #                                    setter, and `def f(a = 1)`, an ordinary
  #                                    default argument.
  #
  # An endless def is distinguishable by having whitespace before the `=` after
  # a bare name, or a closing paren immediately before it. A setter never has
  # either.
  BANNED = [
    [/^\s*def\s+[\w.]+[\w?!]*\s+=\s*[^=]/, '3.0', 'endless def'],
    [/^\s*def\s+[\w.]+[\w?!]*\([^)]*\)\s*=\s*[^=]/, '3.0', 'endless def'],
    [/\bData\.define\b/, '3.2', 'Data.define'],
    [/\.except\(/, '3.0', 'Hash#except'],
    [/\.intersect\?/, '3.1', 'Array#intersect?'],
    [/\bdef\s+\w+[!?]?\([^)]*&\s*\)/, '3.1', 'anonymous block forwarding'],
    [/^\s*in\s+[\[{%\w]/, '3.0', 'pattern matching (in)'],
    # Anchored to a BRACE on the same line. The looser `[{,]\s*\w+:\s*[,}]`
    # cannot tell `{x:, y:}` (Ruby 3.1) from `def circle(kind:, id:, z:)`
    # (required keyword arguments, Ruby 2.1 and perfectly legal here) — it
    # flagged three real signatures the first time it ran.
    [/\{[^{}]*\b[a-z_]\w*:\s*[,}]/, '3.1', 'shorthand hash literal']
  ].freeze

  # Deliberately NOT gated by pattern: Ruby 3.4's implicit `it` block
  # parameter. Every pattern loose enough to catch it also matches the word
  # "it" inside a string or a message, which this file's own first draft
  # proved by flagging "Unlock it to scale it." The parse leg catches it on any
  # interpreter older than 3.4, which is every interpreter SketchUp ships.

  # Tier 2 runs inside SketchUp, which is the one place nothing here can check
  # it. A parse failure in a TestUp suite does not report as a failure — the
  # file simply never loads, and the runner sees a green run with one suite
  # missing. That is the D70 shape exactly, so the suites get the same syntax
  # floor as `src/`, from CI, where it costs nothing.
  TESTUP = File.expand_path(File.join(__dir__, '..', 'testup'))

  def src_files
    Dir.glob(File.join(SRC, '**', '*.rb')).sort
  end

  def testup_files
    Dir.glob(File.join(TESTUP, '*.rb')).sort
  end

  def relative(path)
    path.sub("#{SRC}/", '').sub("#{File.dirname(TESTUP)}/", '')
  end

  def test_every_file_parses_under_the_running_ruby
    failures = []
    src_files.each do |file|
      RubyVM::InstructionSequence.compile(File.read(file), file)
    rescue SyntaxError => e
      failures << "#{relative(file)}: #{e.message.lines.first.to_s.strip}"
    end
    assert_empty(failures, failures.join("\n"))
  end

  def test_nothing_uses_syntax_newer_than_ruby_2_7
    offences = []
    src_files.each do |file|
      File.readlines(file).each_with_index do |line, index|
        next if line.lstrip.start_with?('#')

        BANNED.each do |pattern, since, what|
          offences << "#{relative(file)}:#{index + 1} #{what} (Ruby #{since}+)" if line =~ pattern
        end
      end
    end
    assert_empty(offences, offences.join("\n"))
  end

  # Not a syntax matter, but the same failure shape: a Warehouse reviewer
  # rejects these outright, and both are trivially greppable.
  def test_no_globals_and_no_debug_output
    offences = []
    src_files.each do |file|
      File.readlines(file).each_with_index do |line, index|
        next if line.lstrip.start_with?('#')

        offences << "#{relative(file)}:#{index + 1} global variable" if
          line =~ /(?<![:\w])\$[a-zA-Z_]\w*/
        offences << "#{relative(file)}:#{index + 1} debug output" if line =~ /^\s*(puts|p)\s/
      end
    end
    assert_empty(offences, offences.join("\n"))
  end

  # The Tier 2 suites, same two legs. Not the debug-output leg: the probes in
  # TC_Dialog_Bridge and the environment record in TC_Px_Units print on purpose,
  # because a number a human has to read is the whole point of them.
  def test_the_tier_2_suites_parse_and_stay_within_ruby_2_7
    files = testup_files
    assert(files.size >= 10, "expected the 10 Tier 2 suites, found #{files.size}")

    failures = []
    files.each do |file|
      begin
        RubyVM::InstructionSequence.compile(File.read(file), file)
      rescue SyntaxError => e
        failures << "#{relative(file)}: #{e.message.lines.first.to_s.strip}"
        next
      end

      File.readlines(file).each_with_index do |line, index|
        next if line.lstrip.start_with?('#')

        BANNED.each do |pattern, since, what|
          failures << "#{relative(file)}:#{index + 1} #{what} (Ruby #{since}+)" if line =~ pattern
        end
      end
    end

    assert_empty(failures, failures.join("\n"))
  end

  # A TestUp suite that does not subclass TestUp::TestCase is not discovered.
  # It does not error — it is simply never run, and the report says 0 failures.
  def test_every_tier_2_file_declares_a_discoverable_test_case
    problems = []
    testup_files.each do |file|
      name = File.basename(file, '.rb')
      body = File.read(file)

      problems << "#{name}: does not require testup/testcase" unless
        body.include?("require 'testup/testcase'")
      problems << "#{name}: no `class #{name} < TestUp::TestCase`" unless
        body =~ /^class\s+#{Regexp.escape(name)}\s*<\s*TestUp::TestCase/
      problems << "#{name}: defines no test_ method" unless body =~ /^\s+def\s+test_/
    end

    assert_empty(problems, problems.join("\n"))
  end

  # Documents which leg actually ran, so a green suite on Ruby 3.2 is not
  # mistaken for a 2.7 compatibility proof.
  def test_reports_which_ruby_provided_the_parse_proof
    on_target = RUBY_VERSION.start_with?('2.7')
    skip("parse leg ran on Ruby #{RUBY_VERSION}; the 2.7 proof is CI's syntax job") unless on_target

    assert(on_target)
  end
end
