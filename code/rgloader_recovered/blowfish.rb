# Recovered high-level version of rgloader's _bf_encrypt_buffer.
#
# Context layout in the native loader is:
#   P[18] + S[4][256]
# This Ruby version mirrors the recovered C++ implementation and is intended
# for analysis/readability rather than speed.

module RGLoader
  module Blowfish
    MASK32 = 0xFFFF_FFFF

    module_function

    def bswap32(x)
      x &= MASK32
      (((x & 0x0000_00FF) << 24) |
       ((x & 0x0000_FF00) << 8)  |
       ((x & 0x00FF_0000) >> 8)  |
       ((x & 0xFF00_0000) >> 24)) & MASK32
    end

    def f(ctx, x)
      a = (x >> 24) & 0xFF
      b = (x >> 16) & 0xFF
      c = (x >> 8)  & 0xFF
      d = x & 0xFF

      (((ctx[:s][0][a] + ctx[:s][1][b]) & MASK32) ^ ctx[:s][2][c])
        .then { |v| (v + ctx[:s][3][d]) & MASK32 }
    end

    def encrypt_block(ctx, left, right)
      p = ctx[:p]

      left = (left ^ p[0]) & MASK32

      i = 1
      while i <= 15
        right = (right ^ f(ctx, left) ^ p[i]) & MASK32
        left  = (left  ^ f(ctx, right) ^ p[i + 1]) & MASK32
        i += 2
      end

      right = (right ^ p[17]) & MASK32

      [right, left] # final Blowfish swap
    end

    # buffer: mutable binary String
    # ctx: { p: Array(18), s: [Array(256), Array(256), Array(256), Array(256)] }
    def encrypt_buffer!(ctx, buffer)
      raise ArgumentError, 'buffer must be binary String' unless buffer.is_a?(String)
      raise ArgumentError, 'buffer size must be a multiple of 8' unless (buffer.bytesize % 8).zero?

      chain0 = 0
      chain1 = 0

      offset = 0
      while offset < buffer.bytesize
        # V = native little-endian 32-bit word on x86/x64 Ruby builds.
        word0, word1 = buffer.byteslice(offset, 8).unpack('V2')

        left  = bswap32(word0 ^ chain0)
        right = bswap32(word1 ^ chain1)

        left, right = encrypt_block(ctx, left, right)

        out0 = bswap32(left)
        out1 = bswap32(right)

        buffer[offset, 8] = [out0, out1].pack('V2')

        chain0 = out0
        chain1 = out1
        offset += 8
      end

      buffer
    end
  end
end
