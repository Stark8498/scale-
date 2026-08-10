# frozen_string_literal: true
require_relative '../rgloader_portable'
require 'base64'
include RGLoaderPortable
raise unless NodeSchema.inspect(0)[:sentinel] == :null_node
raise unless NodeSchema.inspect(0x421, 0x2a << 11)[:node_type] == 0x2a
raw = [0x00, 7,0,0,0, 0x02, 0x04, 3,0,0,0, 0xff].pack('C*') + 'abc'
enc = Base64.strict_encode64(raw)
c = RGLoaderPortable.parse_outer_container(enc)
raise unless c.header.selector == 7 && c.header.option2 && c.header.payload_size == 3 && c.payload == 'abc'
begin
  RGLoaderPortable::Pipeline.new.inspect_outer(enc)
  raise 'fail-closed check did not fail'
rescue RGLoaderPortable::DecodeError => e
  raise unless e.message == 'validation required'
end
ok=RGLoaderPortable::Pipeline.new(validator: ->(_){:valid}).inspect_outer(enc)
raise unless ok.payload == 'abc'
fix = [RGLoaderPortable::Ruby18::T_FIXNUM, 11].pack('V2')
v=ValueDecoder.new(Decoder.new(MemoryStream.new(fix))).decode
raise unless v[:value] == 5
puts 'phase14 ruby tests: OK'
