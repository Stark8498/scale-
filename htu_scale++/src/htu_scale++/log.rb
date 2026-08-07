# frozen_string_literal: true

module HtuScalePlusPlus
  # Level-gated diagnostics. File target is OFF by default.
  #
  # Three deliberate absences:
  #
  # 1. NO CONSOLE PATH. Not SKETCHUP_CONSOLE, not a dynamically resolved
  #    constant to hide debug output from the reviewer's grep. Dynamic constant
  #    resolution whose stated purpose is concealment is what gets a Warehouse
  #    submission rejected. Console echoing lives in dev/reload.rb, which the
  #    staging manifest keeps out of the .rbz.
  #
  # 2. NO LONG-LIVED FILE HANDLE. Every write opens, appends and closes. An
  #    open handle under the Plugins tree blocks extension update and uninstall
  #    on Windows, and the volume here is a few lines per session.
  #
  # 3. NO CALL BACK INTO Settings. Level and file target are plain ivars,
  #    seeded by Log.start and refreshed by a Settings.on_change subscriber.
  #    Settings.get logs on its own error path, so a Log that read Settings
  #    would recurse the first time a preference failed to decode.
  module Log
    LEVELS = { 'off' => 0, 'error' => 1, 'warn' => 2, 'info' => 3, 'debug' => 4 }.freeze
    DEFAULT_LEVEL = 'error'
    MAX_BYTES = 512 * 1024
    TAIL_LINES = 200
    FILENAME = 'htu_scale++.log'

    class << self
      # Safe defaults, applied before Settings has been read — because reading
      # Settings can itself log.
      def start(level: DEFAULT_LEVEL, to_file: false)
        @level = LEVELS.fetch(level.to_s, LEVELS[DEFAULT_LEVEL])
        @to_file = to_file ? true : false
        @tail = []
        @path = nil
        self
      end
      alias configure start

      def level
        LEVELS.key(@level || LEVELS[DEFAULT_LEVEL])
      end

      def to_file?
        @to_file ? true : false
      end

      # A user-requested diagnostics dump is not logging. The user asked for it,
      # so the level gate does not apply — severity 0 passes even at 'off'.
      # Everything else in this module is gated, including errors.
      def report(message)
        emit(0, 'REPORT', message)
      end

      def error(message)
        emit(1, 'ERROR', message)
      end

      def warn(message)
        emit(2, 'WARN ', message)
      end

      def info(message)
        emit(3, 'INFO ', message)
      end

      def debug(message)
        emit(4, 'DEBUG', message)
      end

      # The standard shape for a rescued exception. One line, with the class,
      # because "undefined method for nil" without a class name and a frame is
      # a support ticket rather than a diagnosis.
      def exception(where, error)
        frame = (error.backtrace || []).first
        emit(1, 'ERROR', "#{where}: #{error.class}: #{error.message} @ #{frame}")
      end

      # Last TAIL_LINES lines, newest last. Feeds the diagnostics panel, and is
      # the only reason anything is retained in memory when the file target is
      # off (which it is by default, for everyone, always).
      def tail(count = TAIL_LINES)
        (@tail || []).last(count)
      end

      def path
        @path ||= File.join(Platform.data_dir, FILENAME)
      rescue StandardError
        nil
      end

      def clear_tail!
        @tail = []
        self
      end

      private

      def emit(severity, label, message)
        return nil if severity > (@level || LEVELS[DEFAULT_LEVEL])

        line = "#{stamp} #{label} #{message}"
        (@tail ||= []) << line
        @tail.shift while @tail.size > TAIL_LINES
        append(line) if @to_file
        nil
      rescue StandardError
        # A logger that raises turns a recoverable bug into an unrecoverable
        # one. There is nowhere left to report to, so this rescue is silent by
        # necessity rather than by neglect.
        nil
      end

      def stamp
        Time.now.strftime('%H:%M:%S.%L')
      end

      def append(line)
        target = path
        return if target.nil?

        rotate(target)
        File.open(target, 'a:UTF-8') { |io| io.write("#{line}\n") }
      rescue StandardError
        # Read-only volume, roaming profile hiccup, antivirus lock. Losing a log
        # line is never worth breaking the feature that was being logged about.
        @to_file = false
      end

      def rotate(target)
        return unless File.exist?(target) && File.size(target) > MAX_BYTES

        previous = "#{target}.1"
        File.delete(previous) if File.exist?(previous)
        File.rename(target, previous)
      rescue StandardError
        nil
      end
    end
  end
end
