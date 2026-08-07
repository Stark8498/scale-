# frozen_string_literal: true

require 'json'

module HtuScalePlusPlus
  # Small JSON documents in the user data directory. One file per store name.
  #
  # This is where favourites live (feature #13). The alternative — a chunked
  # registry write through Sketchup.write_default — was deleted from the design:
  # the registry has a practical per-value size limit, so 500 rows have to be
  # split across numbered keys, and a partial write leaves an unparseable
  # sequence with no way to tell which half is stale. A file either replaces
  # atomically or does not.
  module JsonStore
    class << self
      def path(name)
        File.join(Platform.data_dir, "#{sanitize(name)}.json")
      end

      def exist?(name)
        File.exist?(path(name))
      rescue StandardError
        false
      end

      # @return [Object] the parsed document, or `fallback` on any failure
      def read(name, fallback = nil)
        target = path(name)
        return fallback unless File.exist?(target)

        JSON.parse(File.read(target, :mode => 'r:UTF-8'))
      rescue JSON::ParserError => e
        Log.error("JsonStore.read #{name}: corrupt (#{e.message}) — using fallback")
        quarantine(name)
        fallback
      rescue StandardError => e
        Log.exception("JsonStore.read #{name}", e)
        fallback
      end

      # Write via a temp file and rename, so a crash or a full disk mid-write
      # leaves the previous document intact rather than a truncated one.
      # File.rename is atomic within a filesystem on both platforms; the temp
      # file is deliberately created in the SAME directory so it always is.
      def write(name, data)
        target = path(name)
        temp = "#{target}.tmp"
        File.open(temp, 'w:UTF-8') { |io| io.write(JSON.pretty_generate(data)) }
        File.delete(target) if File.exist?(target) && Platform::WINDOWS
        File.rename(temp, target)
        true
      rescue StandardError => e
        Log.exception("JsonStore.write #{name}", e)
        begin
          File.delete(temp) if temp && File.exist?(temp)
        rescue StandardError
          nil
        end
        false
      end

      def delete(name)
        target = path(name)
        File.delete(target) if File.exist?(target)
        true
      rescue StandardError => e
        Log.exception("JsonStore.delete #{name}", e)
        false
      end

      private

      # A corrupt document is renamed rather than deleted. The user's 500
      # favourites are worth more than a tidy directory, and a hand-repaired
      # .bad file is a support answer.
      def quarantine(name)
        target = path(name)
        File.rename(target, "#{target}.bad") if File.exist?(target)
      rescue StandardError
        nil
      end

      def sanitize(name)
        name.to_s.gsub(/[^a-z0-9_\-]/i, '_')
      end
    end
  end
end
