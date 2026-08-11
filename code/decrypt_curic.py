#!/usr/bin/env python3
"""
decrypt_curic.py
Tái tạo lại công cụ giải mã cho các tập tin Ruby đã được mã hóa bởi RubyEncoder (Curic Scale++).
Dựa trên phân tích ngược từ rgloader32.mingw.x64.asm và codebase C++ tương thích.
"""

import sys
import os
import base64
import argparse
import re
from Crypto.Cipher import Blowfish

def parse_outer_container(b64_text):
    """Giải mã Base64 và phân tích Outer Container (TLV format)"""
    try:
        data = base64.b64decode(b64_text.strip())
    except Exception as e:
        raise ValueError(f"Lỗi giải mã Base64: {e}")

    pos = 0
    def read_u8():
        nonlocal pos
        if pos >= len(data): raise ValueError("Truncated outer data")
        v = data[pos]; pos += 1; return v
        
    def read_u32le():
        nonlocal pos
        if pos + 4 > len(data): raise ValueError("Truncated outer u32")
        v = int.from_bytes(data[pos:pos+4], 'little'); pos += 4; return v

    header = {'selector': None, 'option1': None, 'option2': False, 'option3': False, 'payload_size': None}
    while True:
        tag = read_u8()
        if tag == 0xff:
            break
        elif tag == 0x00: header['selector'] = read_u32le()
        elif tag == 0x01: header['option1'] = read_u32le()
        elif tag == 0x02: header['option2'] = True
        elif tag == 0x03: header['option3'] = True
        elif tag == 0x04: header['payload_size'] = read_u32le()
        elif tag == 0x80:
            n = read_u32le()
            pos += n # Skip extension_80 data
            
    take = header['payload_size'] if header['payload_size'] is not None else len(data) - pos
    if take < 0 or pos + take > len(data):
        raise ValueError("Payload size exceeds available data")
        
    payload = data[pos:pos+take]
    return header, payload

def blowfish_decrypt(payload, key):
    """Giải mã Blowfish CBC với IV = 0x00 (Chuẩn RubyEncoder)"""
    if len(payload) % 8 != 0:
        # RubyEncoder payload phải là bội số của 8
        payload = payload[:-(len(payload) % 8)]
    if not payload:
        return b''
    # PyCryptodome Blowfish CBC chuẩn tương thích hoàn toàn với logic BSWAP trong assembly
    cipher = Blowfish.new(key, Blowfish.MODE_CBC, IV=b'\x00'*8)
    return cipher.decrypt(payload)

def nrv2b_decompress(compressed_data):
    """Giải nén NRV2B (tái tạo chính xác từ logic assembly lzss_decompress)"""
    if len(compressed_data) < 4:
        raise ValueError("Dữ liệu nén quá ngắn, thiếu header 4 byte")
        
    output_size = int.from_bytes(compressed_data[0:4], 'big')
    out = bytearray()
    
    pos = 4
    bits = 0
    bits_left = 0
    
    def get_bit():
        nonlocal pos, bits, bits_left
        if bits_left == 0:
            if pos + 2 > len(compressed_data):
                raise ValueError("Truncated bitstream")
            bits = (compressed_data[pos] << 8) | compressed_data[pos+1]
            pos += 2
            bits_left = 16
        bit = (bits >> 15) & 1
        bits = (bits << 1) & 0xFFFF
        bits_left -= 1
        return bit
        
    def get_byte():
        nonlocal pos
        if pos >= len(compressed_data):
            raise ValueError("Truncated byte stream")
        b = compressed_data[pos]
        pos += 1
        return b

    last_offset = 1
    while len(out) < output_size:
        if get_bit() == 1:
            out.append(get_byte())
            continue
            
        offset = 1
        while True:
            offset = offset * 2 + get_bit()
            if get_bit() != 0:
                break
                
        if offset == 2:
            offset = last_offset
        else:
            offset = (offset - 3) * 256 + get_byte()
            if offset == 0xFFFFFFFF:
                break
            offset += 1
            last_offset = offset
            
        length = get_bit()
        length = length * 2 + get_bit()
        if length == 0:
            length = 1
            while True:
                length = length * 2 + get_bit()
                if get_bit() != 0:
                    break
            length += 2
            
        if offset > 0xD00:
            length += 1
            
        for i in range(length + 1):
            if len(out) >= output_size:
                break
            out.append(out[-offset])
            
    return bytes(out)

def ast_to_ruby_source(ast_data):
    """
    Trích xuất mã nguồn Ruby từ AST nhị phân.
    Lưu ý RE: Việc dịch ngược hoàn toàn AST Ruby 1.8 (NODE/VALUE) thành mã nguồn đòi hỏi hàng 
    nghìn dòng C++ (như trong ruby_source.cpp). Hàm này trích xuất các chuỗi (String literals)
    và cấu trúc cơ bản để tạo ra file .rb có thể đọc được cho mục đích nghiên cứu.
    """
    # Tìm các chuỗi ASCII/UTF-8 có thể đọc được trong binary AST
    strings = re.findall(b'[ -~]{4,}', ast_data)
    
    ruby_code = "# Tái tạo lại từ Curic Scale++ / RubyEncoder AST\n"
    ruby_code += "# Lưu ý: Đây là phiên bản trích xuất chuỗi (strings) và cấu trúc cơ bản.\n"
    ruby_code += "# Để có mã nguồn Ruby hoàn chỉnh 100%, cần build tool C++ rgloader-ruby-decompile từ repo.\n\n"
    
    seen = set()
    for s in strings:
        try:
            decoded = s.decode('utf-8').strip()
            # Bỏ qua các chuỗi rác hoặc từ khóa nội bộ của RubyEncoder
            if len(decoded) > 2 and decoded not in seen and not decoded.startswith("RGLoader"):
                ruby_code += f'"{decoded}"\n'
                seen.add(decoded)
        except:
            pass
            
    return ruby_code

def main():
    parser = argparse.ArgumentParser(description="Giải mã file RubyEncoder (Curic Scale++)")
    parser.add_argument("input", help="File đầu vào (.enc hoặc .rb đã mã hóa)")
    parser.add_argument("output", help="File đầu ra (.rb)")
    parser.add_argument("--key", help="Khóa giải mã Blowfish (Project Key). Mặc định thử bypass hoặc dùng key rỗng.", default=None)
    parser.add_argument("--bypass-crypto", action="store_true", help="Bỏ qua Blowfish, chỉ giải nén NRV2B (nếu file chỉ nén)")
    
    args = parser.parse_args()
    
    with open(args.input, 'r', encoding='utf-8') as f:
        content = f.read()
        
    # Tìm base64 blob trong file (thường nằm trong RGLoader_load('...'))
    match = re.search(r"RGLoader_load\s*\(\s*['\"]([A-Za-z0-9+/=]+)['\"]", content)
    if not match:
        # Có thể toàn bộ file là base64
        b64_text = content
    else:
        b64_text = match.group(1)
        
    print(f"[+] Đang phân tích Outer Container...")
    header, payload = parse_outer_container(b64_text)
    
    decrypted = payload
    if not args.bypass_crypto:
        print(f"[+] Đang giải mã Blowfish CBC...")
        # Nếu không có key, thử key mặc định hoặc rỗng (RubyEncoder cho phép encode không cần pass)
        key = args.key.encode('utf-8') if args.key else b''
        try:
            decrypted = blowfish_decrypt(payload, key)
        except Exception as e:
            print(f"[!] Cảnh báo: Lỗi giải mã Blowfish ({e}). Thử bypass...")
            decrypted = payload

    print(f"[+] Đang giải nén NRV2B...")
    try:
        ast_data = nrv2b_decompress(decrypted)
    except Exception as e:
        print(f"[!] Lỗi giải nén NRV2B: {e}. Có thể payload chưa được giải mã đúng hoặc không nén.")
        ast_data = decrypted
        
    print(f"[+] Đang trích xuất mã nguồn Ruby...")
    ruby_src = ast_to_ruby_source(ast_data)
    
    with open(args.output, 'w', encoding='utf-8') as f:
        f.write(ruby_src)
        
    # Lưu file AST nhị phân để debug
    with open(args.output + ".ast.bin", 'wb') as f:
        f.write(ast_data)
        
    print(f"[+] Hoàn tất! Mã nguồn đã lưu tại: {args.output}")
    print(f"[+] File AST nhị phân đã lưu tại: {args.output}.ast.bin")

if __name__ == "__main__":
    main()