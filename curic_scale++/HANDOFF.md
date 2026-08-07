# HANDOFF — `curic_scale++`

> Ngày lập: 2026-08-04. Phạm vi: toàn bộ nội dung `d:\curic_scale++`.
> Ký hiệu độ tin cậy: **[F]** = fact, đọc được trực tiếp từ file · **[I]** = inference, suy ra từ tên file/tài nguyên (chưa xác minh được vì source bị mã hoá).

---

## 1. TL;DR — Đây là cái gì

Đây **không phải một codebase để phát triển**. Đây là **bản build đã phát hành (shipped artifact)** của một extension thương mại cho SketchUp:

- **Tên:** Curic Scale++ · **Version:** 1.1.2 · **Namespace Ruby:** `CURIC::ScalePlusPlus` **[F]**
- **Tác giả:** Vo Quoc Hai (support@curic.io) — CURIC © 2026–2028 **[F]**
- **Toàn bộ 27 file `.rb` logic đã bị mã hoá bằng RubyEncoder v3.0.1** — mỗi file chỉ còn 2 dòng: 1 comment + 1 lời gọi `RGLoader_load('<base64 blob>')`. **[F]**

**Hệ quả quan trọng nhất:** không thể đọc, review, sửa hay debug logic Ruby của extension này. Mọi task dạng "sửa bug trong scale tool", "thêm feature", "review code" đều **bất khả thi** nếu không có source gốc từ Curic. Xem §6 để biết phần nào *thực sự* còn sửa được.

Thư mục cũng là **bản giải nén của một `.rbz`/zip tạo trên macOS** — có `__MACOSX/` (AppleDouble metadata) và `.DS_Store`, đều là rác, bỏ qua/xoá được. **[F]**

Không có: git repo, test, build script, package manifest, README, CHANGELOG. **[F]**

---

## 2. Cây thư mục

```
d:\curic_scale++
├── curic_scale_pp.rb              ← ENTRY POINT (plaintext, 30 dòng, đọc được)
├── curic_scale_pp\
│   ├── load_rubyencoder_helper.rb ← plaintext, 149 dòng (đọc được)
│   ├── loader.rb                  ← [mã hoá] require chain của extension
│   ├── main.rb                    ← [mã hoá] 45 KB
│   ├── scale_tool.rb              ← [mã hoá] 108 KB ← FILE LÕI, lớn nhất
│   ├── tool.rb  observer.rb  overlay.rb  pet_toolbar.rb  dims.rb  utils.rb (71 KB)
│   ├── licensing.rb (42 KB)  license_ui.rb (20 KB)   ← [mã hoá] hệ thống bản quyền
│   ├── radial_menu.rb + radial_menu\ (17 file)       ← [mã hoá] menu tròn trong viewport
│   │   ├── circle_layout / rectangle_layout / layout / shape_geom
│   │   ├── menu / sub_menu / item / command / listbox / label_text / tooltip / constants
│   │   └── viewui\ (ui / item / slider)
│   ├── SF Pro Rounded_Bold.json   ← font vector (glyph outline) 35 KB — plaintext
│   ├── SF Pro Rounded_Bold2.json  ← 31 KB — plaintext
│   ├── curic_scale_pp.susig       ← chữ ký số SketchUp (binary 11.5 KB)
│   ├── config\                    ← RỖNG (nơi ghi settings lúc runtime [I])
│   ├── Resources\                 ← 13 icon (png/svg/pdf)
│   ├── rgloader\                  ← native loader của RubyEncoder (7 binary)
│   └── ui\                        ← HtmlDialog: html/js/css — PLAINTEXT, đọc & sửa được
└── __MACOSX\                      ← rác macOS, ignore
```

---

## 3. Chuỗi khởi động (load chain) — [F], đọc được đầy đủ

1. SketchUp load `curic_scale_pp.rb` từ thư mục `Plugins`.
2. File này `Sketchup.require` → `load_rubyencoder_helper.rb`.
3. Tạo `SketchupExtension.new(PLUGIN_NAME, "#{PATH}/loader")` và `Sketchup.register_extension(ex, true)` — tham số `true` nghĩa là **bật mặc định** ngay lần cài đầu.
4. SketchUp load `curic_scale_pp/loader.rb` → từ đây trở đi mọi thứ **đã mã hoá**, không quan sát được.
5. Mỗi file mã hoá tự bootstrap: đi ngược cây thư mục tìm `rgloader/loader.rb`, `load` nó, rồi gọi `RGLoader_load(blob)`.

### `rgloader/loader.rb` — cách chọn native loader **[F]**
Ghép `RUBY_VERSION` + `RUBY_PLATFORM` thành tên file rồi thử `require` lần lượt 4 biến thể
(`<ver>.<plat>.<arch>` → `<ver>.<plat>` → `<majmin>.<plat>.<arch>` → `<majmin>.<plat>`).

Binary có sẵn trong `rgloader\`:

| File | Ruby | Nền tảng |
|---|---|---|
| `rgloader27.mingw.x64.so` | 2.7 | Windows 64-bit |
| `rgloader32.mingw.x64.so` | 3.2 | Windows 64-bit |
| `rgloader27.mingw.so` / `rgloader32.mingw.so` | 2.7 / 3.2 | Windows 32-bit |
| `rgloader27.darwin.bundle` / `rgloader32.darwin.bundle` | 2.7 / 3.2 | macOS |
| `rgloader.mingw.so` / `rgloader.darwin.bundle` | legacy (`<1.9`) | fallback, thực tế không dùng |

→ **Chỉ Ruby 2.7 và 3.2 được hỗ trợ.** Kết hợp với tài liệu chính thức của tác giả (§7): yêu cầu thực tế là **SketchUp 2023 trở lên**, vì extension dùng **Overlay API** (chỉ có từ SU2023). Bộ loader khớp chính xác với mốc đó: `rgloader27` phục vụ **SU2023** (Ruby 2.7), `rgloader32` phục vụ **SU2024/2025/2026** (Ruby 3.2). SU2021–2022 tuy cũng là Ruby 2.7 nhưng thiếu Overlay API nên không phải target.

### `load_rubyencoder_helper.rb` — cơ chế báo lỗi **[F]**
Đặt `UI.start_timer(10, false)`: 10 giây sau khi load, nếu `RGLoader` vẫn chưa `defined?` → mở `UI::HtmlDialog` (600×800) với hướng dẫn khắc phục, chủ yếu cho **macOS Gatekeeper chặn `.bundle`** ("blocked from use because it is not from an identified developer" → System Settings → Security → Allow Anyway → restart SketchUp). Dùng cờ `CURIC.check_ruby_encoder_loaded` để chỉ hiện 1 lần. Dialog trỏ tới `https://curic.io` và `mailto:curic4su@gmail.com`, nhúng ảnh hướng dẫn **từ CDN ngoài** (`curic.io/su_plugins/resources/...`) → cần internet mới thấy ảnh.

---

## 4. Bản đồ module & trách nhiệm suy đoán

Kích thước blob là chỉ dấu tốt về độ phức tạp (blob ≈ tỉ lệ với source gốc).

| File | Size | Trách nhiệm |
|---|---|---|
| `scale_tool.rb` | 108 KB | **Lõi nghiệp vụ.** Ruby `Tool` class: `onLButtonDown`/`onMouseMove`/`draw`/`onUserText`… toàn bộ logic scale. **[I]** |
| `utils.rb` | 71 KB | Helper hình học, transform, đơn vị, geometry math dùng chung. **[I]** |
| `main.rb` | 45 KB | Đăng ký menu / toolbar / command, khởi tạo, settings. **[I]** |
| `licensing.rb` | 42 KB | Xác thực bản quyền (kích hoạt, trial, machine ID, gọi license server của Curic). **[I]** |
| `license_ui.rb` | 20 KB | Dialog nhập/hiển thị license. **[I]** |
| `dims.rb` | 25 KB | **Backend của HtmlDialog "Favorite Dimensions"** — cầu nối Ruby ⇄ JS (§5). Xác nhận gián tiếp qua `ui/js/dims.js`. **[F/I]** |
| `overlay.rb` | 17 KB | Dùng `Sketchup::Overlay` API (SketchUp 2023+) để vẽ đè lên viewport. **[I]** |
| `pet_toolbar.rb` | 11 KB | "Pet toolbar" — toolbar nổi bám theo con trỏ trong viewport (pattern quen thuộc của Curic). **[I]** |
| `observer.rb` | 9 KB | `SelectionObserver` / `ModelObserver` / `AppObserver`. **[I]** |
| `tool.rb` | 2.8 KB | Base/mixin class cho tool. **[I]** |
| `radial_menu*` | ~200 KB tổng | Hệ thống **radial menu tự vẽ trong viewport** (không phải UI native). **[I]** |

### Subsystem `radial_menu\` — đáng chú ý
Đây là một **UI framework mini tự vẽ bằng `view.draw*`**, không dùng HtmlDialog:
- `circle_layout` / `rectangle_layout` / `layout` — thuật toán xếp item
- `shape_geom` — sinh hình học cung/tròn/nút
- `item` / `command` / `sub_menu` / `menu` — cây menu & phân phối lệnh
- `listbox` / `tooltip` / `viewui\slider` — widget
- `label_text` (28 KB) — **render chữ dạng vector**, tiêu thụ 2 file `SF Pro Rounded_Bold*.json`. **[F]** Format JSON đó là glyph outline kiểu typeface.js/three.js (`{"glyphs":{"0":{"ha":911,"x_min":...,"o":"m 748 116 q ..."}}}`) → chữ được vẽ bằng path trong viewport thay vì dùng font hệ thống. Đây là lý do phải bundle font.
- `Resources\`: `missing.png`, `tb_unknown.png`, `text_command.png` — icon fallback khi item thiếu ảnh.

---

## 5. Lớp UI đọc được: HtmlDialog "Favorite Dimensions" — [F]

Đây là **phần duy nhất còn nguyên vẹn source**, và cũng là tài liệu tốt nhất về một feature cụ thể.

**Stack:** Vue 2 (`vue.js` 311 KB) + Element UI 2.11.1 (`element_ui.js` 542 KB) + locale `en`. Theme custom qua `ui/css/style/config.json` (primary `#005FA3`).

**Chức năng** (`ui/html/dims.html` + `ui/js/dims.js`): bảng lưu các cặp *trục × kích thước* yêu thích. Mỗi dòng gồm `len` ∈ {`lenx`, `leny`, `lenz`} (mỗi trục 1 màu nền: đỏ nhạt / xanh lá / xanh dương) và `dim` (giá trị người dùng nhập). Có: Apply từng dòng (`el-icon-caret-right`), xoá dòng, Save, Add, Remove All, Refresh, Export CSV, Import CSV. Khi Scale Tool chưa active → hiện "Scale Tool is not activated!". Khi chọn >1 object → nút Apply bị disable và empty-state đổi thành "No common dimensions".

**Hợp đồng Ruby ⇄ JS** — cực kỳ hữu ích, đây là API surface duy nhất còn thấy được. `dims.rb` **phải** đăng ký đúng các callback này:

| JS → Ruby (`sketchup.*`) | Tham số |
|---|---|
| `ready` | `(outerWidth, outerHeight)` — gọi khi Vue `mounted` |
| `saveDims` | `(table)` — mảng `[{len, dim}, …]` |
| `setDim` | `(dim)` — 1 row |
| `removeAll` | — |
| `refresh_dialog` | — |
| `exportDims` | `(table)` |
| `loadDims` | `(method)` |
| `changeMethod` | `(method)` |

| Ruby → JS | Payload |
|---|---|
| `updateData(data)` | `data.table` → gán vào `app.table`, kèm hack `windowHeight ±1` sau 300 ms để ép Element UI re-layout |

**Nợ kỹ thuật đã phát hiện trong `dims.js`** (nhỏ, cosmetic, không chặn):
- [dims.js:79](curic_scale_pp/ui/js/dims.js#L79) `loadDims(this.method)` và [dims.js:31](curic_scale_pp/ui/js/dims.js#L31) `changeMethod` đều đọc `this.method`, nhưng **`method` không tồn tại trong `data()`** → luôn truyền `undefined`. Dấu vết copy từ template khác. `changeMethod` cũng không được template nào gọi (dead code).
- [dims.js:44-46](curic_scale_pp/ui/js/dims.js#L44-L46) `setTimeout` rỗng, chỉ còn dòng focus bị comment.
- `dims.html` load **cả** `vue.js` (dev build, 311 KB) trong khi `vue.min.js` (94 KB) có sẵn mà không dùng.

---

## 6. Cái gì SỬA ĐƯỢC / KHÔNG SỬA ĐƯỢC

### ✅ Sửa được (plaintext)
- `curic_scale_pp/ui\**` — HTML/CSS/JS của dialog Favorite Dimensions
- `curic_scale_pp/Resources\**` và `radial_menu/Resources\**` — icon
- `SF Pro Rounded_Bold*.json` — font vector
- `load_rubyencoder_helper.rb`, `curic_scale_pp.rb` (metadata: version, description, copyright)

### ❌ Không sửa được
- **Toàn bộ logic scale, licensing, radial menu, observer, overlay** — nằm trong blob mã hoá. RubyEncoder mã hoá payload nên không extract string, không patch, không debug bước được. Muốn thay đổi → **phải xin source từ Curic**, không có đường khác hợp pháp/khả thi.

### ⚠️ Cảnh báo về `curic_scale_pp.susig`
File này là **chữ ký số của Extension Warehouse**. Nó tồn tại để extension chạy được khi SketchUp đặt Loading Policy = *"Identified Extensions Only"* / *"Approved Extensions Only"*. **Sửa bất kỳ file nào trong bundle → chữ ký hết hiệu lực** → user dùng policy nghiêm ngặt sẽ không load được nữa. Nếu bắt buộc phải sửa, hoặc (a) hướng dẫn user hạ policy về *"Unrestricted"*, hoặc (b) ký lại qua Extension Warehouse (chỉ Curic làm được).

---

## 7. Danh mục chức năng

Tổng hợp từ 3 nguồn độc lập. Không giải mã file nào.

### 7a. Xác nhận từ tài liệu chính thức của tác giả — [F]
Nguồn: thread SketchUp Community do chính `voquochai` (tác giả) đăng, + CGTricks. Tất cả tính tới **v1.0.5 (25/02/2023)**.

| # | Chức năng | Mô tả |
|---|---|---|
| 1 | **Control Handles** | Điều khiển việc hiển thị các điểm handle của Scale Tool. Giải bài toán khi object có 1 cạnh quá nhỏ so với 2 cạnh còn lại → handle chồng nhau, không chọn được. |
| 2 | **Show Dimensions** | Hiện kích thước object ngay lúc scale. **Click thẳng vào số đo để nhập kích thước chính xác** — không cần qua VCB. |
| 3 | **Referenced Dimensions** | Tham chiếu & gợi ý kích thước từ các biến thể object khác đang có trong model. |
| 4 | **Favorite Dimensions** | Lưu các kích thước hay dùng thành thư viện. → chính là dialog ở §5. |
| 5 | **Pet Toolbar** | Toolbar nổi xuất hiện khi activate Scale tool, **bám theo con trỏ**. Chứa toàn bộ command. |
| 6 | **Dimensions Manager** | Import/export kích thước qua **CSV** *(thêm ở v1.0.5)*. → khớp với nút Export/Import trong `dims.js`. |
| 7 | **Dimension Text Size** | 3 mức **Small / Medium / Large** cho chữ số đo *(thêm ở v1.0.5)*. |

Fix ở v1.0.5: lỗi render trong **Parallel Projection**, và bug bị cancel lệnh Scale sau khi nhập số đo.

### 7b. Có trong bundle nhưng KHÔNG có trong tài liệu — [I]
Bundle này là **v1.1.2 (file 23/02/2026)**, cách v1.0.5 ba năm. Những thứ sau xuất hiện trong file nhưng không tài liệu công khai nào tôi tìm được mô tả → **rất có thể là tính năng thêm trong 1.0.6 → 1.1.2**:

| Bằng chứng | Chức năng suy ra |
|---|---|
| `icon_x` `icon_y` `icon_z` `icon_xyz` | Khoá scale theo trục X / Y / Z / đều 3 trục |
| `scale_to_parent.png` | Scale object khớp kích thước group/component **cha** |
| `snapping_length.png` | Snap theo bước độ dài. Curic có extension riêng tên **Curic Length Snapping** → đây có thể là cầu nối/tích hợp với nó |
| `reset.png` | Reset transform/scale |
| `cam.png` | Liên quan camera/view |
| **`radial_menu\` — 17 file, ~200 KB** | **Subsystem lớn nhất không được tài liệu nào nhắc tới.** Giả thuyết mạnh: Pet Toolbar đã tiến hoá thành **radial menu** ở các bản sau 1.0.5 (có `circle_layout` + `rectangle_layout` → 2 kiểu bố cục, `sub_menu` → menu nhiều cấp, `listbox` + `slider` → widget chọn/kéo, `tooltip`) |
| `radial_menu/Resources/text_command.png` | Có loại menu item dạng "text command" (nhập lệnh bằng chữ) |

### 7c. Chi tiết Favorite Dimensions — [F], đọc trực tiếp
Sâu hơn tài liệu marketing: mỗi entry gắn với **một trục cụ thể** (`lenx`/`leny`/`lenz`, mỗi trục 1 màu), không phải kích thước chung. Chọn nhiều object → nút Apply **disable** và empty-state đổi thành *"No common dimensions"* → có logic tìm kích thước chung giữa các object. Xem §5 cho hợp đồng callback đầy đủ.

### 7d. Dấu vết từ font vector — [F]
Hai file font là **subset** (chỉ chứa glyph thực dùng), nên bộ ký tự tiết lộ text nào được vẽ trong viewport:

- `SF Pro Rounded_Bold.json` — **53 glyph**: `0-9`, `a-z`, và `' " ( ) [ ] * + = / : ; , . -`
- `SF Pro Rounded_Bold2.json` — **42 glyph**: `0-9`, `a-z`, và `, . ; = -`

Dấu `'` và `"` trong bộ lớn = **feet/inch** → font này dùng render số đo hệ Imperial (`12' 6"`). Bộ nhỏ thiếu chúng → dùng cho label/menu. **Cả hai không có chữ HOA** → mọi text tự vẽ trong viewport là chữ thường + số.

> ⚠️ **Vấn đề bản quyền font — quan trọng nếu bạn định phân phối bản fork.** Metadata trong 2 file JSON là **Apple SF Pro Rounded**, và license Apple nhúng ngay trong đó ghi rõ: *"You may not embed the Apple Font in any software programs or other products."* Bundle gốc đang vi phạm điều này. Nếu bạn fork và phát hành, bạn thừa hưởng rủi ro đó — nên thay bằng font có license mở (Inter, Nunito, Quicksand… đều có bản rounded/geometric tương đương) khi chuyển sang phân phối.

### 7e. Vẫn chưa biết được từ file
- Modifier key / keyboard shortcut cụ thể của từng lệnh
- Nội dung chính xác của dialog Options/Preferences
- Cây item thật của radial menu (label, thứ tự, cấp con)
- Mọi thuật toán bên trong

→ Chỉ **runtime enumeration** đóng được khoảng này. Xem [api_probe.rb](api_probe.rb) và §11.

---

## 8. Cài đặt & đóng gói lại

**Cài thủ công (Windows):** copy `curic_scale_pp.rb` **và** thư mục `curic_scale_pp\` vào
`%AppData%\SketchUp\SketchUp 20XX\SketchUp\Plugins\`

**Đóng gói `.rbz`:** zip đúng 2 mục ở trên **ở gốc archive** (không bọc thêm thư mục cha), rồi đổi đuôi `.zip` → `.rbz`. **Loại trừ `__MACOSX\` và mọi `.DS_Store`.** Cài bằng *Extensions Manager → Install Extension*.

**Yêu cầu môi trường:** SketchUp 2021+ (xem §3). Cần license Curic hợp lệ để dùng (§4 `licensing.rb`).

---

## 9. Câu hỏi mở — cần trả lời trước khi làm gì tiếp

1. ~~**Mục tiêu thực sự là gì?**~~ → **ĐÃ TRẢ LỜI.** Chủ sở hữu chọn **dựng extension riêng**, không sửa bản này. Project mới: [`d:\phuc_scale`](../phuc_scale/README.md) (tên **PhucScale**, module `PhucScale`). Từ đó, tài liệu này chuyển vai: nó không còn là handoff để *phát triển tiếp* Scale++, mà là **hồ sơ phân tích reference** cho project mới. Xem §12.
2. Có source gốc (chưa encode) ở đâu khác không? Có quan hệ hợp tác/hợp đồng nào với Curic không?
3. Bản này có phải bản mới nhất? Đang là 1.1.2, mốc thời gian file 2026-02-23, copyright ghi 2026–2028.
4. `config\` rỗng — đã chạy thật lần nào chưa? Chạy 1 lần rồi so diff sẽ biết extension ghi settings ở đâu (`config\` vs `Sketchup.write_default`).

## 10. Bẫy cần nhớ

- Đừng mất thời gian `grep` tìm logic trong `.rb` — chỉ có blob base64.
- Đừng tin `wc -l` (mọi file logic = 2 dòng); dùng `wc -c` để đo độ phức tạp.
- Đừng commit/ship `__MACOSX\` và `.DS_Store`.
- Mọi lần sửa file = phá `.susig` (§6).
- `radial_menu` **không** phải HTML — là UI tự vẽ trong viewport, không inspect được bằng devtools. Chỉ `ui\**` mới là HtmlDialog và mở được devtools.

---

## 11. Liệt kê chức năng 100% — quy trình runtime

§7 đã dựng được danh mục khá đầy nhưng còn §7e chưa đóng. Cách đóng: đọc object model lúc extension **đã load trong SketchUp**. Không giải mã gì — chỉ dùng reflection của Ruby trên code đã nạp hợp pháp.

**Máy hiện tại chưa cài SketchUp** (không có `HKCU:\Software\SketchUp`, không có `%APPDATA%\SketchUp`, không có `C:\Program Files\SketchUp`) → phải làm trên máy có SketchUp 2023+ và Scale++ đã kích hoạt license.

Thứ tự làm:

1. **Dump API surface** — `load 'd:/curic_scale++/api_probe.rb'` trong Ruby Console → sinh `api_surface.txt` (class, module, method + signature, constant).
2. **Activate Scale Tool một lần rồi chạy lại probe.** Nhiều class chỉ được định nghĩa lazy lúc dùng; so diff hai lần dump sẽ lộ ra chính xác phần nào thuộc runtime của tool.
3. **Dump cây radial menu** — sau khi mở được radial menu, tìm instance của `CURIC::ScalePlusPlus::RadialMenu::Menu` (tên chính xác lấy từ `api_surface.txt`), rồi walk `instance_variables` → mảng item → đọc label/tooltip/command của từng item. Đây là thứ trả lời dứt điểm "có bao nhiêu chức năng", vì mọi lệnh đều nằm trong menu đó (theo mô tả Pet Toolbar ở §7a).
4. **Đọc settings đã ghi** — `Sketchup.read_default` với section của extension (tên section lấy từ constant trong dump), hoặc so sánh registry `HKCU:\Software\SketchUp\SketchUp 20XX\` trước/sau khi bật-tắt từng option. Mỗi key = một option = một chức năng có thể toggle.
5. **Kiểm tra `config\`** — hiện rỗng; chạy thật một lần rồi xem extension ghi gì vào đó.

Có `api_surface.txt` + dump menu là đủ để lập danh mục chức năng đầy đủ **và** biết chính xác method nào cần `prepend` để can thiệp.

---

## 12. Tài liệu kèm theo

### Trong folder này — phân tích reference

| File | Nội dung |
|---|---|
| [UI-UX-SPEC.md](UI-UX-SPEC.md) | Đặc tả dựng lại toàn bộ lớp UI/UX: palette hex chính xác, kỹ thuật two-pass halo stroke, overlay số đo, control handles, pet toolbar, typography + cảnh báo license font, thứ tự dựng lại đề xuất |
| [api_probe.rb](api_probe.rb) | Script dump API surface lúc runtime (chạy trong Ruby Console của SketchUp) |

### Project kế thừa — `d:\phuc_scale` (PhucScale)

Tài liệu này **không** chứa gì về project mới. Mọi thứ về môi trường, thiết kế, và trạng thái build nằm ở đó:

| File | Nội dung |
|---|---|
| [`../phuc_scale/README.md`](../phuc_scale/README.md) | **Bắt đầu từ đây.** Yêu cầu môi trường (Ruby 3.2.x và tại sao, không phải 2.7 hay 3.3), các bước setup, trạng thái hiện tại, và — quan trọng nhất — **phần nào xác minh được ở tier nào**, cộng 5 ẩn số chỉ hardware mới đóng được |
| [`../phuc_scale/docs/PLAN.md`](../phuc_scale/docs/PLAN.md) | Thiết kế authoritative, 14 mục: file tree, dependency map acyclic 8 tầng, interface contract từng ranh giới, code cho các phần load-bearing, build order M1–M8, 3 tier verification, risk register có xếp hạng |
| [`../phuc_scale/docs/decisions.md`](../phuc_scale/docs/decisions.md) | **Lý do** — 32 quyết định kèm căn cứ và hậu quả nếu bị đảo ngược. Đọc file này trước khi sửa bất cứ thứ gì trông có vẻ tuỳ tiện |
| [`../phuc_scale/TRANSFER.md`](../phuc_scale/TRANSFER.md) | Bê hai project sang máy khác: manifest kèm checksum, setup, và trình tự verify. **Hai folder phải nằm cạnh nhau** — chúng cross-link bằng `../` |

⚠️ **Nếu bạn di chuyển folder này, mang cả `phuc_scale` theo và giữ chúng làm sibling.** Toàn bộ link `../` ở trên sẽ chết nếu tách rời.

**Ranh giới pháp lý đã chốt cho project mới:** tái hiện *chức năng* và *interaction pattern* thì tự do — handle đẩy ra, số đo tô màu trục, halo stroke, pill toolbar đều là ý tưởng, và quy ước trục đỏ/lá/xanh là của SketchUp chứ không của Curic. **Không** tái dùng ba thứ: icon artwork, source `ui/`, và font SF Pro Rounded (license Apple cấm nhúng — xem §7d). PhucScale dùng Nunito OFL 1.1, và `rake rbz:verify` fail build nếu có `.ttf` lọt vào archive.
