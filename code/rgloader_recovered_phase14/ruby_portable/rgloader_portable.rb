# frozen_string_literal: true
require 'base64'

module RGLoaderPortable
  class DecodeError < StandardError; end

  class MemoryStream
    attr_reader :position, :size
    def initialize(bytes)
      @data = bytes.b
      @position = 0
      @size = @data.bytesize
    end
    def read(n)
      raise DecodeError, 'negative read' if n.negative?
      raise DecodeError, 'truncated stream' if @position + n > @size
      s = @data.byteslice(@position, n)
      @position += n
      s
    end
    def u8 = read(1).getbyte(0)
    def u32le = read(4).unpack1('V')
    def remaining = @size - @position
  end

  DecodedId = Struct.new(:form, :name, :raw, keyword_init: true)

  class Decoder
    attr_reader :stream
    def initialize(stream) = @stream = stream
    def char = @stream.u8
    def long = @stream.u32le
    def id
      len = long
      return DecodedId.new(form: :raw_numeric, raw: long) if len.zero?
      raw = @stream.read(len + 1)
      DecodedId.new(form: :interned_name, name: raw.byteslice(0, len), raw: 0)
    end
    def counted_string(max: 64 * 1024 * 1024)
      len = long
      raise DecodeError, 'string too large' if len > max
      return ''.b if len.zero?
      raw = @stream.read(len + 1)
      raw.byteslice(0, len)
    end
  end

  module Ruby18
    T_NIL=0x01; T_OBJECT=0x02; T_CLASS=0x03; T_FLOAT=0x06; T_STRING=0x07
    T_REGEXP=0x08; T_FIXNUM=0x0a; T_BIGNUM=0x0d; T_TRUE=0x20; T_FALSE=0x21
    T_SYMBOL=0x24; T_UNDEF=0x3c; T_NODE=0x3f; T_MASK=0x3f
  end

  class ValueDecoder
    include Ruby18
    def initialize(decoder) = @d = decoder
    def decode
      tag = @d.long
      raise DecodeError, "unsupported VALUE tag #{tag}" if tag > T_MASK
      case tag
      when T_NIL then {type: :nil, value: nil}
      when T_TRUE then {type: :true, value: true}
      when T_FALSE then {type: :false, value: false}
      when T_UNDEF then {type: :undef}
      when T_FIXNUM
        raw=@d.long; {type: :fixnum, raw: raw, value: ([raw].pack('V').unpack1('l<') >> 1)}
      when T_STRING then {type: :string, value: @d.counted_string}
      when T_SYMBOL then {type: :symbol, value: @d.counted_string}
      when T_BIGNUM
        positive=@d.char != 0; count=@d.long
        raise DecodeError, 'bignum too large' if count > 1_048_576
        {type: :bignum, positive: positive, limbs: Array.new(count){@d.long}}
      when T_CLASS
        flags=@d.long; {type: :class, flags: flags, name: @d.counted_string}
      else
        # Complex object/regexp/float/NODE decoders remain canonical in C++.
        # Ruby port fails closed instead of guessing their representation.
        raise DecodeError, "VALUE tag 0x#{tag.to_s(16)} requires C++ canonical decoder"
      end
    end
  end

  module NodeSchema
    module_function
    def inspect(descriptor, serialized_flags=0)
      return {sentinel: :null_node} if descriptor == 0
      return {sentinel: :immediate_one} if descriptor == 1
      return {sentinel: :immediate_minus_one} if descriptor == 0xffff_ffff
      d=descriptor & 0x7fff_ffff
      {descriptor: d, node_type: (serialized_flags >> 11) & 0xff,
       field1: f1(d), field2: f2(d), field3: f3(d)}
    end
    def f1(d) = ({0=>:none,1=>:node,2=>:id,3=>:value,5=>:local_table}[d & 0xf] || :unknown)
    def f2(d) = ({0x00=>:none,0x10=>:node,0x20=>:id,0x30=>:value,0x40=>:raw_long}[d & 0xf0] || :unknown)
    def f3(d) = ({0x000=>:none,0x100=>:node,0x200=>:id,0x300=>:value,0x400=>:raw_long,0x500=>:global_entry_from_field1,0x600=>:raw_long}[d & 0xf00] || :unknown)
  end

  OuterHeader = Struct.new(:selector,:option1_value,:option2,:option3,:payload_size,:extension_80,:bytes_consumed, keyword_init:true)
  OuterContainer = Struct.new(:header,:decoded_base64,:payload_offset,:payload, keyword_init:true)

  def self.parse_outer_container(text)
    bytes=Base64.strict_decode64(text.gsub(/\s+/, ''))
    s=MemoryStream.new(bytes); d=Decoder.new(s)
    h=OuterHeader.new(option2:false, option3:false, extension_80: ''.b)
    loop do
      tag=d.char
      break if tag==0xff
      case tag
      when 0x00 then h.selector=d.long
      when 0x01 then h.option1_value=d.long
      when 0x02 then h.option2=true
      when 0x03 then h.option3=true
      when 0x04 then h.payload_size=d.long
      when 0x80
        n=d.long; h.extension_80 << s.read(n)
      else
        # Native compatibility: unknown one-byte tag is ignored.
      end
    end
    h.bytes_consumed=s.position
    take=h.payload_size || s.remaining
    raise DecodeError, 'declared payload exceeds buffer' if take > s.remaining
    OuterContainer.new(header:h, decoded_base64:bytes, payload_offset:s.position, payload:s.read(take))
  rescue ArgumentError => e
    raise DecodeError, e.message
  end

  class Pipeline
    def initialize(validator: nil, require_validation: true)
      @validator=validator; @require_validation=require_validation
    end
    def inspect_outer(text)
      c=RGLoaderPortable.parse_outer_container(text)
      if @require_validation
        raise DecodeError, 'validation required' unless @validator
        raise DecodeError, 'validation failed' unless @validator.call(c) == :valid
      end
      c
    end
  end
end
