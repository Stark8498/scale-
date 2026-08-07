# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Favourites in and out as CSV, so a practice can keep its standard sizes in
    # a spreadsheet and hand the same file to everyone.
    #
    # RFC 4180 by hand, not the `csv` stdlib. Three reasons, and the third is
    # the one that decided it: the format we accept is three columns wide and
    # the parser is forty lines; `require 'csv'` would be the extension's only
    # dependency beyond `json`, in a load chain §7 lists explicitly; and the
    # importer has to report a LINE NUMBER and an error CODE per rejected row,
    # which means walking rows one at a time and keeping our own count anyway.
    #
    # THE DECIMAL SEPARATOR IS A FULL STOP, and a comma is rejected rather than
    # guessed at. A German spreadsheet writes `1200,5` and a comma is also the
    # field separator, so `900,1200,5` has no unambiguous reading — and guessing
    # wrong here does not produce a bad import, it produces a door that is a
    # metre out. `Units.parse` is the same refusal, one layer down.
    module FavoritesCsv
      HEADER = %w[name axis length].freeze
      AXIS_NAMES = { 'x' => 0, 'y' => 1, 'z' => 2, '0' => 0, '1' => 1, '2' => 2 }.freeze
      EOL = "\r\n" # RFC 4180, and the only line ending Excel opens without a prompt
      # A file this size is not a favourites list, it is a mistake — and reading
      # it would block SketchUp's UI thread while it happened.
      MAX_BYTES = 2 * 1024 * 1024

      class << self
        # @return [String] the whole store as CSV, header included
        def dump(rows)
          out = String.new(join(HEADER))
          Array(rows).each do |row|
            out << join([row.name, Favorites.axis_name(row.axis).downcase,
                         format('%.6f', row.inches)])
          end
          out
        end

        # @return [Hash] :added, :skipped [{line:, code:}], :rows
        #
        # Every rejected line is reported with its number and a code. An import
        # that silently drops the rows it did not like is how a user ends up
        # trusting a list that is missing a size.
        def load(text)
          result = { :added => 0, :skipped => [], :rows => [] }
          return refuse(result, 'too_large') if text.to_s.bytesize > MAX_BYTES

          records = parse(text.to_s)
          return refuse(result, 'empty') if records.empty?

          records = records.drop(1) if header?(records.first)
          absorb(records, result)
          result[:rows] = Favorites.rows
          result
        rescue StandardError => e
          Log.exception('FavoritesCsv.load', e)
          refuse(result, 'unreadable')
        end

        # @return [Array<Array<String>>] rows of fields
        def parse(text)
          out = []
          row = []
          field = String.new
          quoted = false
          had = false
          i = 0
          src = normalise(text)
          while i < src.length
            char = src[i]
            if quoted
              if char == '"'
                if src[i + 1] == '"'
                  field << '"'
                  i += 1
                else
                  quoted = false
                end
              else
                field << char
              end
            elsif char == '"' && field.empty?
              quoted = true
              had = true
            elsif char == ','
              row << field
              field = String.new
              had = true
            elsif char == "\n"
              row << field
              out << row if had || !field.empty? || row.size > 1
              row = []
              field = String.new
              had = false
            else
              field << char
            end
            i += 1
          end
          row << field
          out << row if had || !field.empty?
          out
        end

        def join(fields)
          fields.map { |f| quote(f) }.join(',') + EOL
        end

        private

        def normalise(text)
          # A quoted field may legitimately contain a newline, so this runs
          # BEFORE parsing and only unifies the three line endings into one.
          text.gsub(/\r\n?/, "\n")
        end

        def quote(value)
          str = value.to_s
          return str unless str =~ /["\n,]/

          %("#{str.gsub('"', '""')}")
        end

        def header?(record)
          record.map { |f| f.to_s.strip.downcase }.first(3) == HEADER
        end

        def absorb(records, result)
          records.each_with_index do |record, index|
            line = index + 2 # 1-based, and the header was line 1
            next if blank?(record)

            code = add(record)
            if code
              result[:skipped] << { :line => line, :code => code }
            else
              result[:added] += 1
            end
          end
        end

        def blank?(record)
          record.all? { |f| f.to_s.strip.empty? }
        end

        def add(record)
          return 'bad_columns' if record.size < 3

          axis = AXIS_NAMES[record[1].to_s.strip.downcase]
          return 'bad_axis' if axis.nil?

          inches = length_of(record[2])
          return 'bad_length' if inches.nil?

          _row, error = Favorites.upsert(nil, record[0], axis, inches)
          error
        end

        # A bare number is INCHES, because that is what the store holds and what
        # `dump` writes; anything with a unit goes through `Units.parse`, which
        # is the one parser in the extension. A comma anywhere in the number is
        # refused outright rather than read as a thousands separator or as a
        # decimal point — see the note at the top.
        def length_of(field)
          text = field.to_s.strip
          return nil if text.empty? || text.include?(',')

          return Float(text) if text =~ /\A[-+]?(\d+\.?\d*|\.\d+)\z/

          Units.parse(text)
        rescue StandardError
          nil
        end

        def refuse(result, code)
          result[:skipped] << { :line => 0, :code => code }
          result[:rows] = Favorites.rows
          result
        end
      end
    end
  end
end
