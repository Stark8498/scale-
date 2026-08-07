# api_probe.rb — dump the LIVE Ruby API surface of an already-loaded extension.
#
# Không giải mã gì cả: chỉ đọc object model của Ruby sau khi extension đã load.
# Mục đích: có được danh sách class / method / signature để viết extension
# riêng gọi vào, hoặc Module#prepend để override hành vi.
#
# CÁCH DÙNG (SketchUp > Window > Ruby Console):
#   load 'd:/curic_scale++/api_probe.rb'
#
# Output: d:/curic_scale++/api_surface.txt
#
# Lưu ý: chạy SAU khi extension đã bật và (nếu cần) sau khi đã activate tool
# một lần — nhiều class chỉ được định nghĩa lazy lúc dùng tới.

module ApiProbe
  ROOT_NAMES = ['CURIC::ScalePlusPlus'].freeze
  OUT_PATH   = File.join(File.dirname(__FILE__), 'api_surface.txt').freeze

  # Không đi vào các namespace của SketchUp/Ruby nếu chúng bị tham chiếu chéo.
  SKIP_ROOTS = %w[Sketchup UI Geom Layout Object Kernel Comparable Enumerable].freeze

  class << self
    def run
      lines = []
      lines << "API surface probe"
      lines << "SketchUp #{Sketchup.version}  Ruby #{RUBY_VERSION}  #{RUBY_PLATFORM}"
      lines << "RGLoader loaded: #{defined?(RGLoader) ? 'yes' : 'NO — extension chưa load được'}"
      lines << ""

      ROOT_NAMES.each do |name|
        root = resolve(name)
        if root.nil?
          lines << "!! Không tìm thấy #{name} — extension chưa load? Bật nó trong"
          lines << "   Extensions Manager rồi chạy lại."
          lines << ""
          next
        end
        walk(root, name, lines, Set.new)
      end

      lines << ""
      lines << tool_hints

      File.open(OUT_PATH, 'w') { |f| f.puts(lines) }
      puts "Đã ghi #{lines.size} dòng vào #{OUT_PATH}"
      OUT_PATH
    end

    private

    def resolve(name)
      name.split('::').inject(Object) { |mod, part| mod.const_get(part) }
    rescue NameError
      nil
    end

    def walk(mod, path, lines, seen)
      return unless mod.is_a?(Module)
      return if seen.include?(mod.object_id)
      seen << mod.object_id

      kind = mod.is_a?(Class) ? 'class' : 'module'
      lines << ("=" * 70)
      lines << "#{kind} #{path}"
      if mod.is_a?(Class) && mod.superclass
        lines << "  superclass: #{mod.superclass}"
      end

      mixins = mod.ancestors[1..-1].to_a.reject { |a| a == Object || a == Kernel || a == BasicObject }
      mixins -= [mod.superclass] if mod.is_a?(Class)
      lines << "  ancestors:  #{mixins.join(', ')}" unless mixins.empty?

      dump_methods(mod, lines)
      dump_constants(mod, lines)
      lines << ""

      # Đệ quy vào các nested module/class
      mod.constants(false).sort.each do |c|
        val = safe_const(mod, c)
        next unless val.is_a?(Module)
        next if SKIP_ROOTS.include?(val.name.to_s.split('::').first)
        walk(val, "#{path}::#{c}", lines, seen)
      end
    end

    def dump_methods(mod, lines)
      singles = (mod.singleton_methods(false) rescue []).sort
      unless singles.empty?
        lines << "  -- module/class methods (self.) --"
        singles.each { |m| lines << "    .#{m}(#{sig(mod.method(m))})" }
      end

      insts = (mod.instance_methods(false) rescue []).sort
      privs = (mod.private_instance_methods(false) rescue []).sort

      unless insts.empty?
        lines << "  -- instance methods --"
        insts.each { |m| lines << "    ##{m}(#{sig(mod.instance_method(m))})" }
      end
      unless privs.empty?
        lines << "  -- private instance methods --"
        privs.each { |m| lines << "    ##{m}(#{sig(mod.instance_method(m))})" }
      end
    end

    def dump_constants(mod, lines)
      simple = mod.constants(false).sort.reject { |c| safe_const(mod, c).is_a?(Module) }
      return if simple.empty?
      lines << "  -- constants --"
      simple.each do |c|
        v = safe_const(mod, c)
        lines << "    #{c} = #{preview(v)}"
      end
    end

    def safe_const(mod, name)
      mod.const_get(name)
    rescue StandardError, NameError
      nil
    end

    # Signature từ Method#parameters. RubyEncoder biên dịch sang bytecode nhưng
    # thường vẫn giữ tên tham số; nếu không thì fallback về arity.
    def sig(m)
      params = m.parameters
      return "arity=#{m.arity}" if params.nil? || params.empty?
      params.map { |type, nm|
        nm = nm ? nm.to_s : '_'
        case type
        when :req     then nm
        when :opt     then "#{nm} = ?"
        when :rest    then "*#{nm}"
        when :keyreq  then "#{nm}:"
        when :key     then "#{nm}: ?"
        when :keyrest then "**#{nm}"
        when :block   then "&#{nm}"
        else nm
        end
      }.join(', ')
    rescue StandardError
      "arity=#{(m.arity rescue '?')}"
    end

    def preview(v)
      s = case v
          when String, Symbol, Numeric, TrueClass, FalseClass, NilClass then v.inspect
          when Array then "Array(#{v.size})"
          when Hash  then "Hash(#{v.size} keys: #{v.keys.first(6).inspect})"
          else "#{v.class}"
          end
      s.length > 160 ? "#{s[0, 157]}..." : s
    end

    # Những thứ đáng để lại làm gợi ý cho bước sau.
    def tool_hints
      out = []
      out << ("=" * 70)
      out << "RUNTIME HINTS"
      out << "  Tool đang active: #{active_tool_info}"
      out << "  Toolbars/commands do extension tạo sẽ lộ ra qua UI::Command instances;"
      out << "  bắt chúng bằng cách so sánh Sketchup.active_model.tools trước/sau khi bấm."
      out << ""
      out << "  Để override một method mà không cần source:"
      out << "    module MyPatch"
      out << "      def some_method(*args)"
      out << "        # code của bạn; gọi super để dùng lại logic gốc"
      out << "        super"
      out << "      end"
      out << "    end"
      out << "    CURIC::ScalePlusPlus::SomeClass.prepend(MyPatch)"
      out
    end

    def active_tool_info
      Sketchup.active_model.tools.active_tool_name rescue 'n/a'
    end
  end
end

require 'set'
ApiProbe.run
