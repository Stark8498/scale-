# HANDOFF — htu_scale++

**Ngày:** 2026-08-07 · **Version:** 0.1.0 · **Thư mục gốc:** `e:\D\htu_scale++`

Đọc file này đầu tiên khi mở session mới. Nó nói: dự án là gì, đang ở đâu,
luật nào phải giữ, và việc gì còn lại.

---

## 1. Dự án là gì

Extension SketchUp (SU2023–SU2026, Windows + macOS) tên hiển thị **HTU Scale++**, module `HtuScalePlusPlus`,
thư mục `htu_scale++`. Nó thay công cụ **Scale** của SketchUp bằng một công cụ đo/scale có
HUD riêng: khung bao vàng, 26 điểm điều khiển tròn xanh, ba đường kích thước
theo ba trục, nhập số trực tiếp, HtmlDialog phụ.

**17 feature trong v1.0.** Feature #7 (toolbar theo con trỏ) đã bị chủ sản phẩm
bỏ — xem D43.

---

## 2. Trạng thái hiện tại

```
rake verify      : OK (version 0.1.0)
rake test        : 783 runs, 32556 assertions, 0 failures, 0 errors, 0 skips
rake rbz         : build/htu_scale++-0.1.0.rbz  (210,1 KB)
rake rbz:verify  : OK — 123 entries
rake transfer:sums : 194 entries trong SHA256SUMS.txt
docs/decisions.md : 84 quyết định
```

**`rake lint` KHÔNG chạy được trên máy này.** `bundle install` fail khi biên
dịch native gem `json` 2.21.2 — RubyInstaller2 2.7.6 không có DevKit. CI lo
phần này. Đừng cố workaround; cứ báo thật là chưa chạy được tại chỗ.

**Không phải git repo.** `e:\D\htu_scale++` không có `.git`. Không có lịch sử để
tra; `docs/decisions.md` chính là lịch sử.

---

## 3. Ba tài liệu bắt buộc

| File | Vai trò |
|---|---|
| `docs/PLAN.md` | **Thiết kế có thẩm quyền.** Xung đột với bất cứ gì khác thì PLAN thắng. |
| `docs/decisions.md` | Mọi sai lệch khỏi PLAN phải được ghi vào đây, kèm dòng *Reversing it:* nói hậu quả nếu đảo ngược. |
| `docs/features.md` | Bảng 4 cột cho người dùng: feature / thao tác trên SU / độ hoàn thiện / cần làm thêm. |

Còn có `docs/settings.md` (sinh tự động từ schema — sửa schema rồi
`rake docs:settings`, đừng sửa tay) và `docs/qa/manual-checklist.md` (Tier 3).

---

## 4. Luật kỹ thuật không được phá

- **Sàn cú pháp Ruby 2.7** (SU2023 ship 2.7). Không endless `def`, không
  `Data.define`, không `Hash#except`, không `Array#intersect?`, không pattern
  matching. `tc_syntax_27.rb` gác.
- **`Sketchup.require`, không bao giờ `require_relative`.** `rake verify` gác.
- **Đồ thị phụ thuộc 8 tầng, không chu trình**, `tc_layering.rb` parse bằng
  Ripper để gác. `Render::*` = L4 · `Interact::*` = L5 · `Dialogs::*` = L6 ·
  `App::*` / `Session` = L7.
- **Cấm trong `src/`:** biến toàn cục, output debug, `instance.bounds`
  (dùng definition bounds + transform — xem D19 về frame error).
- **Không tái sử dụng tài sản của extension tham chiếu (D2):** icon, `ui/`
  HTML/CSS/JS, font SF Pro Rounded. File `.ttf` **không bao giờ** được lọt vào
  `.rbz` — `rake rbz:verify` gác.
- **Undo:** một cặp `start_operation`/`commit_operation` cho mỗi cử chỉ.
  `Model::Applier` là module DUY NHẤT gọi ba hàm đó.

---

## 5. Luật làm việc — quan trọng nhất

**D70 — một cổng gác không được chứng minh bằng việc nó tồn tại, mà bằng việc
nó gãy.** Mỗi khi thêm test/gate mới: cố tình đưa vào một mẫu PHẢI làm nó đỏ,
xác nhận nó đỏ, rồi xóa mẫu đi. Đã áp dụng ~8 lần chỉ trong đợt vừa rồi.

Lý do luật này tồn tại — ba lần test xanh mà **không phải bằng chứng**:

1. Tắt hẳn phần vẽ ghost → 764 test vẫn xanh.
2. Nhánh tie-break "ưu tiên cạnh hướng lên" (D77) pass tất cả, nhưng đo ra
   `near = 1/4` cho mọi trục — nhánh đó **không bao giờ chạy được**. Code chết.
3. Test slot đầu tiên của D79 pass, nhưng nó đang kiểm **phép chiếu của fixture**
   chứ không kiểm luật (xem §7).
4. **Nặng nhất — D83.** Mọi fixture Tier 1 đều là phép chiếu **affine**, mà dưới
   affine thì *trung bình của hai hình chiếu = hình chiếu của trung bình*. D81
   dựa vào đúng đẳng thức đó mà không biết. 781 test xanh suốt trong khi
   dimension đỏ lệch **69,5°** trên máy thật. Fixture **cũng là một giả định** —
   giờ `tc_dimensions.rb` có class `Pinhole` (phối cảnh thật + phép chiếu ngược
   về mặt phẳng ngang). Đừng xoá nó.

Hệ quả: **đo, đừng đoán.** Khi nghi ngờ, viết một probe scratch, in số ra, đọc
số. Scratch file để trong scratchpad session, xóa sau khi xong.

**D72 — ràng buộc main-thread.** Callback của HtmlDialog và của timer dispatch
trên main thread; mà một method test *chính là* main thread. Test không thể
`await` một timer. Vì vậy Tier 2 dùng **probe** (arm → return → report ở test
`zz_` sau) chứ không dùng test thẳng.

---

## 6. Ba tầng test

| Tier | Chạy ở đâu | Trạng thái |
|---|---|---|
| 1 | MRI thuần, `rake test`, CI | 783 runs, xanh |
| 2 | TestUp bên trong SketchUp, 10 suite | **0 lần chạy** — cần máy thật |
| 3 | Người thật trên hardware, ma trận 20 ô | **0 lần chạy** |

Chưa từng có một dòng nào trong `docs/features.md` chạy thật bên trong SketchUp.
Giữ nguyên câu cảnh báo đó ở đầu file cho tới khi Tier 2 chạy được.

---

## 7. Mười một quyết định gần nhất (D74–D84) — bối cảnh cho việc đang làm

**D74 — nút Scale của SketchUp mở tool của mình.**
Người dùng muốn "cùng một tool, chạy cùng Scale của SU, không phải tool riêng".
Đã xác định **không thể ride-along**: `Sketchup::Overlay` chỉ vẽ, không nhận
input (ghi ở `scale_overlay.rb:49`), và giữa lúc drag thì transformation của
instance chưa cập nhật. Nên: observer thứ bảy `Observers::Tools` bắt
`onActiveToolChanged` với tên `'ScaleTool'`, rồi `UI.start_timer(0, false)` để
đổi tool ở tick sau (đổi tool ngay trong callback là không hợp lệ).
Có điều kiện: nếu `Model::TargetResolver.from_selection` trả nil (geometry rời,
chọn nhiều vật, vật khóa) thì **giữ nguyên tool gốc của SU**. Cờ:
`Settings.replace_native_scale_tool`, mặc định true.

**D75 — vạch chia (ghost) chỉ hiện khi đang ngắm**, tức khi
`dragging_handle_id` hoặc `active_dim` khác nil. Thêm `MIN_GAP = 6.0` để tỉa bớt
vạch chồng nhau.

**D76 — điểm điều khiển đổi từ khối lập phương sang đĩa tròn**, 26 điểm (góc +
cạnh + tâm mặt), mặc định `handle_set = 'all'`. Việc đổi mặc định 14 → 26 được
dùng **cố ý như một kỹ thuật tìm bug**, và lòi ra hai bug đã ship:
- `DIM_OFFSET` = 26 < tầm với handle 41,5 → nhãn kích thước không bấm được
  (handle z=60 thắng nhãn z=50). Sửa: `DIM_OFFSET = HANDLE_REACH + DIM_CLEARANCE`
  = 53,5, suy ra chứ không hardcode.
- Một lượt relaxation để lại 8/26 handle bắt nhầm (cặp gần nhất 6,88 LP so với
  mục tiêu 11). Sửa: lặp tối đa 8 lượt. Sau khi sửa: đúng 11,00 LP, 0 bắt nhầm.

**D77 → D78 → D79 — vị trí ba đường kích thước.** Ba lần sửa cho cùng một khiếu
nại, và **D79 là luật hiện hành**:

`Dimensions.assign_slots` chạy **một lần mỗi frame**, phát cho mỗi trục một slot;
`best_edge` sau đó chọn cạnh *bên trong* slot đó.

| Slot | Trục nào nhận | Cạnh nào |
|---|---|---|
| `:left` | trục dựng đứng nhất **trên màn hình** | cạnh đứng trái nhất |
| `:front` | trong hai trục còn lại, cái có cạnh đáy nằm thấp hơn trên màn hình | cạnh đáy gần camera nhất |
| `:right` | trục còn lại | cạnh đáy phải nhất |

Tại sao D77/D78 sai: cả hai đều trả lời "chọn cạnh nào" bằng *gần camera nhất*,
áp cho từng trục **độc lập**. Cùng một câu hỏi hỏi ba lần thì nhận cùng một câu
trả lời ba lần — chiều cao và chiều sâu rơi vào cùng một góc, nhãn chồng lên
nhau. Ba đường kích thước phải được đặt **trong tương quan với nhau**, mà không
hàm per-axis nào làm được việc đó.

**Gán theo phép chiếu, KHÔNG theo chỉ số trục.** `if axis == 2 then left` đúng ở
một góc nhìn và sai ngay khi orbit, hoặc khi mở group có trục riêng.

⚠️ **Bẫy fixture — đọc trước khi sửa `tc_dimensions.rb`:** `FakeView#axonometric!`
chiếu **trục Y** thẳng đứng lên màn hình (X→(10,0), Y→(0,−10), Z→(−5,−8)). Nên
dưới fixture đó, **Y** nhận slot `:left`, hoàn toàn đúng luật. Test phải tìm
trục **theo slot** (`axis_in(:left)`), không được hardcode chỉ số. Có một test
riêng dùng phép chiếu Z-up thật để ghim trường hợp sẽ chạy trên máy người dùng.

Đo thật trên chậu cây 981×975×1365 mm, camera iso: Z→trái (390, 254) ·
X→phải (947, 585) · Y→trước (1000, 739) · hai nhãn gần nhau nhất **163 LP**.

**D80 — dimension chính luôn ghi đơn vị hiện hành.** Ảnh yêu cầu ghi `981 mm`,
`975 mm`, `1365 mm`; ảnh hiện tại chỉ có `800`, `400`, `100`. `Units.format_dimension`
vẫn dùng formatter của SketchUp cho giá trị, precision và locale, rồi chỉ khôi phục hậu tố
đơn vị nếu tuỳ chọn *Suppress units display* đã bỏ nó. Chỉ ba dimension chính dùng đường
này; dialog và mô tả snap vẫn tôn trọng tuỳ chọn model qua `Units.format`.

**D81 — hai dimension đáy offset trong world XY.** Chọn cạnh đáy đúng vẫn chưa đủ:
pháp tuyến 2D màn hình làm đường đỏ/xanh trông như chéo xuống Z âm. Với slot `:front`
và `:right`, lấy cạnh đo trong world, dựng pháp tuyến ngang `[-dy, dx, 0]`, rồi mới chiếu
lên màn hình và chuẩn hoá về 53,5 LP. Slot đứng `:left` vẫn dùng pháp tuyến màn hình.
Probe trước sửa đo sai lệch chuẩn hoá 0,6701; sau sửa bằng 0.

**D82 — hai shaft đáy được HẠ XUỐNG mặt phẳng đáy, không chạy dọc cạnh nó đo.**
D78 chọn cạnh đáy, D81 làm offset nằm ngang — cả hai đều trả lời "đặt shaft ở chỗ
cạnh thấp nhất", và câu đó chỉ trùng với yêu cầu *"đỏ và xanh lá luôn cùng mặt
phẳng ngang với mặt đáy"* khi vật thể đứng thẳng. **Vật thể nghiêng thì không có
cạnh đáy nào nằm ngang cả.** Nay `ground_bases` thay Z của hai đầu cạnh bằng
`Projector#world_bottom_z`, còn `extension` kéo đường gióng từ đúng điểm cực trị
của bbox xuống shaft. Đo trên hộp nghiêng 20°: trước sửa lệch **17,79 LP** và
dốc; sau sửa 0,0000 LP ở 0°, 20° và 35°+30°.

**D83 — dựng trong world, chiếu sau cùng; và Tier 1 mọc thêm camera phối cảnh.**
D81/D82 đều cộng một vector **trong không gian màn hình**. Hai cái sai, và chỉ
camera phối cảnh mới thấy được:
1. `ground_normal` trừ `candidate[:mid]` (**trung bình hai góc đã chiếu**) khỏi
   hình chiếu của trung điểm thật + 1 inch. Sai số đường cơ sở **6,774 px** so
   với vector thăm dò **4,603 px** → hướng lệch **69,5°**.
2. Kể cả đúng hướng thì vẫn sai cách dựng: một vector màn hình cộng cho cả hai
   đầu làm shaft song song với cạnh **trên màn hình**, mà song song trên màn
   hình không phải song song trong world → lệch **1,60°**.

Nay `ground_layout` đẩy hai điểm đáy sang ngang **trong world** rồi mới chiếu;
`ground_reach` lấy khoảng cách từ đầu nào "mua" được ít pixel nhất để DIM_OFFSET
vẫn là bảo đảm bấm được (D76) ở cả hai đầu. `ground_normal` đã xoá.

---

## 8. Chỗ code hay phải sờ tới

| Việc | File |
|---|---|
| Vị trí / chọn cạnh đường kích thước | `src/htu_scale++/render/parts/dimensions.rb` |
| Điểm điều khiển, tách chồng lấn | `src/htu_scale++/render/parts/handles.rb` |
| Vạch chia | `src/htu_scale++/render/parts/reference_ghosts.rb` |
| Ghép frame, cổng `aiming?` | `src/htu_scale++/render/layout.rb` |
| Chiếu DEF → logical pixel, `camera_depth` | `src/htu_scale++/render/projector.rb` |
| Hằng số khoảng cách | `src/htu_scale++/metrics.rb` |
| Màu | `src/htu_scale++/palette.rb` |
| Hình học cơ bản (đĩa, vòng) | `src/htu_scale++/render/prims.rb` |
| Bắt nút Scale của SU | `src/htu_scale++/app/observers.rb` + `app/model_binding.rb` |
| 19 khóa cấu hình | `src/htu_scale++/settings_schema.rb` |
| Giả lập SketchUp API cho Tier 1 | `test/support/su_stub.rb`, `test/support/fake_view.rb` |

**Thứ tự tầng của HUD:** 10 silhouette · 20 leader · 30 ghost · 40 đường kích
thước · 50 chữ số · 60 handle · 70 vạch snap · 90 tooltip. Chế độ `:passive`
return ngay sau tầng 10.

**Tọa độ màn hình: y tăng xuống dưới** (LP). Nhầm chỗ này là nguồn của phân nửa
số bug vị trí.

`Behavior#no_scale_mask` = bitmask tắt grip Scale gốc; **120** chừa lại 6 grip
mặt. Nó ghi vào ComponentDefinition nên **được lưu vào file `.skp`** — cẩn thận,
đây là thay đổi bền vững trên model của người dùng.

---

## 9. Còn lại phải làm

**Cần máy thật (M8/M9) — không làm được ở đây:**
- Chạy 10 suite Tier 2 trên SU2023 và SU2026.
- Đi hết ma trận Tier 3 20 ô trong `docs/qa/manual-checklist.md`.
- Cài thử một bản đã mã hóa Warehouse thật.

**Quyết định còn treo:**
- **LICENSE** — chưa có file nào. `NOTICE.md` nói rõ: **không được nộp lên
  Extension Warehouse khi chưa có LICENSE.** Cần chủ sản phẩm chọn.
- **O1 — một target hay nhiều?** PLAN §1 giới hạn đúng một Group/ComponentInstance.
  Khuyến nghị không đổi: **ship một target**. Từ D74, chọn nhiều vật rơi xuống
  tool Scale gốc của SU nên người dùng không bị kẹt — vấn đề chỉ còn là có mở
  rộng solver hay không, không còn là trường hợp bị bỏ rơi.

**Việc đang chờ phản hồi:** người dùng nói *"làm xong tôi sẽ check lại bằng
codex"* sau khi nhận D79. Nếu họ quay lại với nhận xét của codex, đọc nguyên văn
rồi đo lại, đừng nhận ngay là đúng — agent khác cũng báo sai được.

---

## 10. Cách người dùng làm việc

- **Viết tiếng Việt.** Xưng "tôi", gọi họ "anh".
- Họ gửi **ảnh chụp màn hình** làm đặc tả. Ảnh là nguồn sự thật; nếu ảnh và lời
  mô tả lệch nhau, hỏi lại bằng số đo cụ thể chứ đừng chọn bừa.
- Báo cáo mở bằng **chẩn đoán** (sai ở đâu, tại sao), rồi luật mới, rồi **số đo
  thật**, rồi các cổng gác. Bảng ngắn tốt hơn đoạn văn dài.
- **Báo lỗi của mình một cách thẳng thắn**, kể cả lỗi chỉ mình biết (như bẫy
  fixture ở §7). Họ đã tin tưởng dựa trên việc này.
- Đừng khoe cái chưa chạy thật. Câu "chưa có dòng nào từng chạy trong SketchUp"
  ở đầu `docs/features.md` là có chủ ý.

---

## 11. Mở đầu session mới nên chạy

```
cd e:\D\htu_scale++
rake verify && rake test        # phải xanh trước khi sửa bất cứ gì
tail -80 docs/decisions.md      # đọc vài quyết định gần nhất
```

Sau khi sửa xong: `rake verify && rake test && rake rbz && rake rbz:verify`,
rồi ghi quyết định mới vào `docs/decisions.md` kèm dòng *Reversing it:*.
