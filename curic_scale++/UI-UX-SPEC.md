# UI/UX Reconstruction Spec — Curic Scale++ v1.1.2

> Đặc tả để **dựng lại** lớp UI/UX mà không cần source Ruby. Bổ trợ cho [HANDOFF.md](HANDOFF.md).
> Nguồn: (a) assets trong bundle, (b) `icon.svg` — file vector duy nhất còn plaintext, (c) 2 screenshot công khai của tác giả, (d) tài liệu chính thức.
> **[F]** = quan sát trực tiếp · **[I]** = suy luận.

---

## 0. Kết luận: dựng được bao nhiêu?

| Lớp | Mức dựng lại được | Vì sao |
|---|---|---|
| **HtmlDialog** (Favorite Dimensions) | **~100%** | Toàn bộ HTML/CSS/JS còn plaintext (§5 handoff) |
| **Icon / hệ hình ảnh** | **~100%** | `icon.svg` có toạ độ + hex đầy đủ; 13 PNG/PDF xem được trực tiếp |
| **Palette màu** | **~95%** | Rút được hex chính xác từ `icon.svg` + `config.json`, đối chiếu screenshot |
| **Overlay số đo trong viewport** | **~85%** | Screenshot cho thấy rõ cấu trúc; thiếu offset pixel chính xác |
| **Control Handles** | **~85%** | Thấy rõ cơ chế displaced-handle + leader line |
| **Pet Toolbar** | **~80%** | Thấy rõ hình dạng/state; thiếu kích thước chính xác, animation |
| **Radial menu (v1.1.2)** | **~40%** | Không có screenshot; chỉ suy từ tên file + extension chị em (§6) |
| **Animation / timing / hit-test tolerance** | **~0%** | Phải quay video màn hình bản thật mới đo được |

**Tóm lại: dựng được.** Phần khó nhất không phải UI mà là logic scale phía sau.

---

## 1. Palette — [F] rút từ `icon.svg` + `config.json`

`Resources/icon.svg` là mỏ vàng: Inkscape-generated, còn nguyên hex.

| Vai trò | Hex | Nguồn |
|---|---|---|
| **Brand blue** (primary) | `#005F9F` / `#045E9E` | `icon.svg` stroke của cặp handle |
| **Brand blue** (UI web) | `#005FA3` | `ui/css/style/config.json` → `$--color-primary` |
| **Trục X / red** | `#F92512` · `#F92510` | `icon.svg` |
| **Outline charcoal** | `#253136` | `icon.svg` — viền ngoài mọi hình |
| **Halo white** | `#FEFFFF` | `icon.svg` — xem §2 |
| **Cube fill olive-gray** | `#9F9F88` | `icon.svg` |
| **Bounding box** | vàng thuần (~`#FFFF00`) | screenshot [F] |
| **Leader line** | xám nhạt, nét chấm | screenshot [F] |
| Text placeholder | `#909399` | `config.json` |
| Grey UI (collapse header, table header, border) | `#C8C8C8` | `config.json` |

Ba màu trục dùng **đúng convention SketchUp**: X = đỏ, Y = xanh lá, Z = xanh dương. Số đo tô theo màu trục tương ứng.

> Lưu ý: brand blue tồn tại 3 biến thể rất gần nhau (`#005F9F`, `#045E9E`, `#005FA3`) → dấu hiệu chưa có design token thống nhất. Khi dựng lại, **chốt 1 giá trị duy nhất**.

---

## 2. Kỹ thuật cốt lõi: two-pass halo stroke — [F]

Phát hiện quan trọng nhất từ `icon.svg`, và là lý do graphics của extension đọc được trên mọi nền viewport.

Mỗi đường nét được vẽ **hai lần**: pass 1 màu trắng nét dày, pass 2 màu thật nét mảnh hơn, trùng đường.

| Element | Pass 1 (halo) | Pass 2 (màu thật) |
|---|---|---|
| Cặp handle dọc | `#FEFFFF` w=**14** | `#005F9F` w=**8** |
| Cặp handle ngang | `#FEFFFF` w=**14** | `#045E9E` w=**8** |
| Mũi tên scale | `#FEFFFF` w=**12** | `#253136` w=**4** |

→ Tỉ lệ halo ≈ **1.75× đến 3×** độ dày nét chính. Áp dụng khi dựng lại:

```ruby
def draw_haloed(view, pts, color, width)
  view.line_width   = width * 2          # halo
  view.drawing_color = Sketchup::Color.new(255, 255, 255)
  view.draw2d(GL_LINE_STRIP, pts)
  view.line_width   = width              # nét thật
  view.drawing_color = color
  view.draw2d(GL_LINE_STRIP, pts)
end
```

Cùng nguyên tắc cho text: vẽ glyph trắng dày dưới, glyph màu trên.

---

## 3. Overlay số đo trong viewport — [F] từ screenshot

**Cấu trúc mỗi dimension:**
- Đường kích thước **offset ra ngoài** bounding box, song song trục
- **Mũi tên hai đầu** (arrowhead ở cả 2 mút), cùng màu trục
- **Extension line** ngắn nối từ mép object ra đường kích thước
- **Text đặt giữa đường**, **xoay theo hướng trục** (không phải luôn nằm ngang) — `1370 mm` nghiêng theo trục Y, `1705 mm` nghiêng theo trục X
- Text màu **cùng màu trục**, font bold rounded
- Đơn vị hiển thị kèm theo (`960 mm`) → theo unit setting của model

**State đã quan sát được:**
- *bình thường*: text màu trục, không nền
- *active/hover*: text được bọc trong **khung chữ nhật** (viền cùng màu trục, nền trắng) → đây là affordance cho "click vào số đo để nhập" (feature #2). Thấy rõ ở `1705 mm`.

**Ba trục hiện đồng thời** khi object được chọn, mỗi trục một màu — không phải chỉ trục đang scale.

---

## 4. Control Handles — [F] từ screenshot

Đây là feature #1, và cơ chế UX của nó rất đáng học:

- Handle **không** đặt trên bounding box. Chúng bị **đẩy ra xa khỏi tâm object** theo hướng của chính nó.
- Mỗi handle nối về **tâm object** bằng một **leader line nét chấm màu xám nhạt**.
- Handle vẽ dưới dạng **glyph hình khối 3D nhỏ** (cube icon ~12–16 px), không phải ô vuông đặc như native SketchUp.
- Kết quả: khi object có 1 cạnh rất mỏng, các handle vẫn tách rời nhau vì được đẩy ra theo phương xuyên tâm → **đúng bài toán tài liệu nêu**.

Ảnh cho thấy 6 handle (một cho mỗi hướng ±X ±Y ±Z), tất cả toả ra từ tâm.

Khi dựng lại: chiếu tâm + hướng ra **screen space** (`view.screen_coords`), rồi đẩy handle ra một khoảng **cố định theo pixel** — không theo đơn vị model. Đó là lý do handle luôn tách rời bất kể zoom.

---

## 5. Pet Toolbar — [F] từ screenshot

- **Hình dạng**: pill ngang, bo góc lớn, nền trắng/xám rất nhạt, viền mảnh, có bóng nhẹ
- **6 button tròn** xếp ngang, sát nhau
- **State**:
  - *idle*: icon trên nền trong suốt
  - *hover*: nền tròn **xanh nhạt**
  - *active/selected*: nền tròn **xanh brand đặc** (`#005F9F`), icon đảo sang trắng
- **Vị trí**: nổi trong viewport, cạnh object/con trỏ — theo tài liệu là **bám con trỏ**
- **Icon**: các biến thể khối lập phương, phần được scale tô màu trục tương ứng → khớp `icon_x/y/z/xyz.png`
- **Tooltip**: hộp bo góc **bên dưới** button, nền trắng, viền + chữ xanh brand, ví dụ thật: `Scale along XYZ`

Vẽ bằng `view.draw2d` trong `Sketchup::Overlay` — toàn bộ screen-space.

---

## 6. Radial menu — [I], mức tin cậy thấp nhất

Không có screenshot Scale++ v1.1.2 nào công khai. Nhưng có bằng chứng gián tiếp mạnh:

**Curic có extension riêng tên [Curic Pie Menu](https://extensions.sketchup.com/extension/eff66188-13e2-4310-afa1-1c4cb8ef8cff/curic-pie-menu)** — pie menu hiện tại con trỏ, shortcut số `1–9`, và **v1.4.0 thêm "Pin Docks" dựng trên Overlays API của SU2023**.

→ Giả thuyết: `radial_menu\` trong Scale++ **không phải feature của Scale++**, mà là **UI toolkit dùng chung của Curic** (chính là engine của Pie Menu) được vendor vào. Điều này giải thích tại sao nó 200 KB mà không tài liệu Scale++ nào nhắc tới — nó là *hạ tầng*, không phải *tính năng*.

Bằng chứng khớp:

| File | Vai trò suy ra |
|---|---|
| `rectangle_layout.rb` | → chính là **Pet Toolbar pill ngang** ở §5 |
| `circle_layout.rb` | → bố cục pie/radial |
| `sub_menu.rb` | menu nhiều cấp |
| `listbox.rb` + `viewui/slider.rb` | widget list & slider trong viewport → khớp "Docks" |
| `label_text.rb` + font JSON | render chữ vector |
| `tooltip.rb` | tooltip ở §5 |
| `Resources/text_command.png` | icon: bảng có 1 dòng highlight xanh + con trỏ → **item dạng chọn-từ-danh-sách** |
| `Resources/missing.png`, `tb_unknown.png` | fallback khi item thiếu icon |

→ Nếu muốn tham chiếu UX của lớp này, **xem Curic Pie Menu** (có ảnh/video công khai) sẽ chính xác hơn là suy từ Scale++.

---

## 7. Typography — [F]

- **Font**: Apple **SF Pro Rounded Bold**, chuyển sang JSON glyph-outline (định dạng typeface.js/three.js)
- **Metrics**: `resolution` 1000 · `ascender` 1322 · `descender` −335 · `underlinePosition` −254 · `underlineThickness` 129
- **Hai subset**:
  - `SF Pro Rounded_Bold.json` — 53 glyph: `0-9 a-z ' " ( ) [ ] * + = / : ; , . -` → dùng cho **số đo** (có `'` `"` cho feet/inch)
  - `SF Pro Rounded_Bold2.json` — 42 glyph: `0-9 a-z , . ; = -` → dùng cho **label/menu**
- **Không có chữ HOA** trong cả hai → mọi text tự vẽ là chữ thường + số
- Feature "Dimension Text Size **Small/Medium/Large**" = scale glyph, không phải đổi font

**Vẽ text bằng cách nào:** parse chuỗi path trong `o` (`m` moveto, `l` lineto, `q` quadratic — toạ độ trong hệ 1000 unit), tessellate quadratic thành polyline, rồi `view.draw2d(GL_TRIANGLE_FAN…)` hoặc `GL_LINE_STRIP` cho outline. Đây là lý do phải bundle font: `view.draw_text` của SketchUp không cho xoay text theo trục, còn vẽ vector thì cho.

> ⚠️ **Đừng tái dùng font này khi phân phối.** License Apple nhúng trong chính file JSON ghi rõ: *"You may not embed the Apple Font in any software programs or other products."* Bundle gốc đang vi phạm. Thay thế có hình thái tương đương và license mở: **Nunito**, **Quicksand**, **Comfortaa**, **Baloo 2**. Regenerate JSON bằng facetype.js hoặc gero3/facetype.js với đúng subset ký tự ở trên.

---

## 8. Icon set — [F]

Đã xem trực tiếp:

| Asset | Nội dung thật |
|---|---|
| `icon.svg` / `icon.pdf` | Khung vuông đỏ nét mảnh (bbox đích) + khối xám (object) + mũi tên scale chéo + cặp handle chữ thập xanh. 128×128, viewBox 96. |
| `icon_xyz.png` | Khối lập phương isometric viền đen dày, 3 cặp mũi tên **đỏ/lá/xanh** xuyên qua theo 3 trục |
| `icon_x/y/z.png` | Cùng ngôn ngữ, chỉ 1 trục được nhấn |
| `snapping_length.png` | **Từ nam châm xanh** + thước tam giác có vạch chia → Length Snapping |
| `cam.png` | **Máy quay** + panel xanh + mũi tên đỏ hai chiều → chức năng liên quan camera/màn hình *(chưa rõ chính xác)* |
| `show_dim.png` | Khối nhỏ có mặt xanh/vàng (16 px, chi tiết không đọc được) |
| `text_command.png` | Bảng/list có 1 dòng highlight xanh + con trỏ chuột |

**Ngôn ngữ thiết kế**: flat, viền charcoal dày, đầu nét bo tròn (`stroke-linecap: round`), màu nguyên bản độ bão hoà cao, khối 3D isometric. Rất khớp với việc chọn font *Rounded*.

---

## 9. Cái gì KHÔNG dựng lại được từ tài liệu này

1. **Animation & timing** — pet toolbar xuất hiện/biến mất thế nào, có ease không, delay bao nhiêu
2. **Hit-test tolerance** — bán kính pixel để bắt handle/dimension
3. **Offset pixel chính xác** — khoảng đẩy handle, offset đường kích thước, padding toolbar
4. **Radial menu v1.1.2** — hình dạng thật, cây item, thứ tự
5. **Options/Preferences dialog** — hoàn toàn chưa thấy
6. **Modifier key** — Ctrl/Shift/Alt làm gì

**Cách đóng**: mua/cài bản thật trên SU2023+ rồi (a) **quay video màn hình** ở 60fps → đo animation & offset bằng cách đếm frame/pixel, (b) chạy [api_probe.rb](api_probe.rb) → lấy constant, nhiều khi offset/tolerance được khai báo thành constant và sẽ hiện ra trong dump.

---

## 10. Thứ tự dựng lại đề xuất

1. **Palette + halo technique + font thay thế** — nền tảng, làm trước
2. **Bounding box vàng + 3 dimension line có mũi tên** — `Sketchup::Overlay` + `view.draw2d`
3. **Vector text renderer** — parser glyph JSON, xoay theo trục. Đây là phần tốn công nhất nhưng dùng lại được ở mọi chỗ
4. **Control handles** — displaced + leader line, offset theo pixel
5. **Hit-test + click-to-edit dimension** — hộp bọc text ở state active
6. **Pet toolbar** — pill ngang, 3 state button, tooltip
7. **HtmlDialog Favorite Dimensions** — copy từ `ui\` rồi sửa; đã có sẵn hợp đồng callback ở §5 handoff
8. **Radial/pie layout** — làm sau cùng, và tham chiếu Curic Pie Menu chứ không phải Scale++
