# RubyEncoder RGLoader - Assembly Disassembly

Đây là kết quả disassembly các file thư viện rgloader của RubyEncoder sang mã Assembly.

## Các file đã được chuyển đổi:

### Windows (MinGW):
- `rgloader.mingw.asm` - Phiên bản cơ bản cho Windows 32-bit
- `rgloader27.mingw.asm` - Ruby 2.7, Windows 32-bit  
- `rgloader32.mingw.so` - Ruby 3.2, Windows 32-bit
- `rgloader27.mingw.x64.asm` - Ruby 2.7, Windows 64-bit
- `rgloader32.mingw.x64.asm` - Ruby 3.2, Windows 64-bit

### macOS (Darwin):
- Không thể disassemble trực tiếp do định dạng Mach-O khác biệt

## Các hàm quan trọng đã được trích xuất:

### Hàm chính:
- `_rgloader_load` (địa chỉ: 0x6cd41af0) - Hàm chính để giải mã và load script
- `_rgloader_check_version` - Kiểm tra phiên bản Ruby
- `_rgloader_get_machine_id` - Lấy ID máy
- `_rgloader_get_mac_addresses` - Lấy địa chỉ MAC

### Hàm giải mã:
- `__base64_decode` - Giải mã Base64
- `__decode_char` - Giải mã ký tự
- `__decode_long` - Giải mã số nguyên dài
- `__decode_str` - Giải mã chuỗi
- `__decode_str_noalloc` - Giải mã chuỗi không cấp phát mới
- `_decode_license` - Giải mã license

### Hàm mã hóa/nén:
- `_bf_encrypt_buffer` - Mã hóa Blowfish
- `_lzss_decompress` - Giải nén LZSS

## Cách sử dụng:

1. **Xem toàn bộ assembly:**
   ```bash
   cat rgloader.mingw.asm | less
   ```

2. **Tìm hàm cụ thể:**
   ```bash
   grep "_rgloader_load" rgloader.mingw.asm
   ```

3. **Trích xuất hàm riêng lẻ:**
   Đã có sẵn các file:
   - `rgloader_load_function.asm` - Hàm _rgloader_load
   - `bf_encrypt_function.asm` - Hàm _bf_encrypt_buffer
   - `lzss_decompress_function.asm` - Hàm _lzss_decompress

## Lưu ý:
- Đây là mã assembly x86 (32-bit) và x86_64 (64-bit)
- Định dạng output từ objdump GNU
- Chỉ phục vụ mục đích nghiên cứu và phân tích bảo mật
