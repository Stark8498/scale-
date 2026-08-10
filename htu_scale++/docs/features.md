# Bảng feature — thao tác, độ hoàn thiện, việc còn lại

Viết tay (không sinh tự động, khác `docs/settings.md`). Nguồn: `docs/PLAN.md` §9
(bản đồ 17 feature) và §13 (sổ rủi ro), đối chiếu với mã nguồn thật trong `src/`.

Cập nhật: 2026-08-06 · phiên bản 0.1.0 · 764 test Tier 1 xanh, 32.107 assertion.

---

## Điều phải đọc trước bảng

**Chưa có dòng nào trong bảng này từng chạy bên trong SketchUp.**

Toàn bộ 754 test là **Tier 1** — Ruby thuần, chạy trong CI, không có SketchUp.
Chúng chứng minh được phần toán, phần dựng hình học, phần định dạng số, phần
trạng thái. Chúng **không** chứng minh được: một nét vẽ có hiện đúng chỗ không,
một phím bấm có tới nơi không, một dialog có mở ra không.

10 bộ **Tier 2** (`test/testup/`) và ma trận 20 ô **Tier 3**
(`docs/qa/manual-checklist.md`) đã viết xong nhưng **0 lần chạy** — cần máy có
SketchUp. Cột "cần làm thêm" bên dưới chính là danh sách đó, chia theo feature.

## Thang độ hoàn thiện

| Ký hiệu | Nghĩa |
|---|---|
| 🟢 **Xong** | Mã hoàn chỉnh, Tier 1 xanh, **không còn rủi ro riêng**. Chỉ cần bấm thử một lần cho có. |
| 🟡 **Chờ máy thật** | Mã hoàn chỉnh, Tier 1 xanh, nhưng còn **một rủi ro cụ thể** mà chỉ SketchUp đóng được. Test đã viết sẵn, chưa chạy. |
| 🟠 **Chưa xác minh** | Có một giả định trong mã **chưa ai kiểm chứng**. Nếu sai thì feature lệch, và test Tier 1 vẫn xanh vì nó mã hoá đúng cái giả định đó. |
| ⚪ **Không có** | Chưa tồn tại. |

---

## Bảng chính — 17 feature

| # | Feature | Thao tác trên SketchUp | Độ hoàn thiện | Cần làm thêm gì |
|---|---|---|---|---|
| 0 | **Nút Scale mở tool của ta** (D74) | Chọn 1 group/component → bấm **S**, hoặc nút **Scale** gốc, hoặc **Tools ▸ Scale** → ra tool của extension này. Tắt: Extensions ▸ HTU Scale++ ▸ *Scale button opens HTU Scale++*. | 🟡 Chờ máy thật | **Đây là thứ Tier 1 không kiểm được**: test khẳng định đúng cái hằng số mà mã cũng dùng để so, nên hằng số sai thì test vẫn xanh mãi mãi. Phải chạy 3 probe trong `TC_Tool_Lifecycle` — chúng bấm Scale thật và **in ra tên mà SketchUp thực sự gọi tool đó**. Nếu sai, sửa `Observers::Tools::NATIVE_SCALE`, một dòng. |
| 1 | **Scale tương tác, không đều** | Chọn 1 group/component → bấm **S** hoặc nút Scale → **click một tay nắm, rê chuột (nút thả ra), click lần nữa để chốt** — *hoặc* giữ-kéo-thả như cũ. Cả hai đều chạy (D106), giống Scale gốc của SketchUp. Esc huỷ. | 🟡 Chờ máy thật | Chạy `TC_Single_Operation`: một lần scale (dù click-rê-click hay giữ-kéo) phải sinh **đúng một** mục Undo. Chạy `TC_Nested_Target` trên group lồng 3 tầng có xoay và lật gương. Rủi ro #1 (nhân sai phía / sai điểm cố định) **đã đóng ở M2** bằng toạ độ góc tính tay. |
| 2 | **Viền vàng bao vật thể** | Tự hiện khi tool đang bật và có vật thể được chọn. Không có nút. | 🟡 Chờ máy thật | Rủi ro #11: thứ tự vẽ `draw2d` không có tài liệu. Tier 3 §2.2 — orbit giữa lúc đang chọn, **bật thêm overlay của extension khác**, tìm viền đôi / nền đôi / nhấp nháy. |
| 3 | **Ba đường kích thước theo trục** | Tự hiện. Bật/tắt: menu, hoặc chuột phải trên vật thể. | 🟡 Chờ máy thật | Chạy `TC_Draw_Smoke`: 8 hình thử × 5 góc nhìn × 2 chế độ trong **một** test. Đọc số trên màn hình so với Entity Info của SketchUp. |
| 4 | **Chữ kích thước xoay theo trục** | Tự động, chữ nằm dọc theo đường kích thước. Cỡ chữ đổi trong Settings. | 🟡 Chờ máy thật | Rủi ro #4 (tessellation) **đã đóng ở M6** bằng hai oracle độc lập. Còn lại: chạy `TC_Glyph_Format` — 5 hệ đơn vị × 4 kiểu độ dài × 6 mức chính xác × 15 giá trị, bắt ký tự thiếu (hiện thành `#`). |
| 5 | **Bấm vào số, gõ kích thước** | Click nhãn kích thước → nhãn được đóng khung → gõ vào ô VCB → **Enter**. Một số = trục đang chọn; **ba số cách nhau bằng `;`** = cả ba trục. Enter khi chưa gõ gì = sang trục kế. **Đang kéo mà gõ số thì đó là hệ số**, không phải chiều dài. | 🟡 Chờ máy thật | Không có tín hiệu gõ từng phím trong API, nên **không có echo trực tiếp** — chỉ khung quanh nhãn và dòng status báo là đang chờ. Cái đó phải nhìn mắt: Tier 3 §2.1. Gõ thử `600`, `2' 6"`, `10,5`, và ba số có `;`. |
| 6 | **Tay nắm đẩy ra theo pixel + đường dẫn** | Tự động. Ẩn/hiện: menu *Show handles*. Bộ tay nắm trong Settings: góc / **6 mặt** / góc+mặt / tất cả 26. Chọn **faces** là được đúng 6 grip như file HTU, nhưng **không ghi gì vào file `.skp`**. | 🟡 Chờ máy thật | Rủi ro #5 (tay nắm chồng nhau ở góc nhìn trực giao) **đã đóng ở Tier 1**. Rủi ro #6 **còn mở và không test nào làm được**: đặt cạnh nhau hộp 0,01″ / 1″ / 1000″ rồi kéo — số pixel để nhân đôi kích thước phải **cảm giác như nhau**. 10 phút, bằng tay. |
| ~~7~~ | ~~Toolbar bám con trỏ~~ | — | **Đã bỏ (D43)** | Không mất chức năng nào: mọi lệnh của nó đều còn trên menu và chuột phải. Mất phần tiện tay, không mất khả năng. |
| 8 | **Khoá trục X / Y / Z / XYZ** | Menu, hoặc chuột phải. **Shift** = đều (uniform) tạm thời, **Alt** = bỏ khoá tạm thời — chỉ trong một lần kéo, **không ghi đè cài đặt**. | 🟡 Chờ máy thật | Trên macOS phím vật lý của `COPY_MODIFIER_MASK` / `ALT_MODIFIER_MASK` **không giống Windows**. Tier 3 phải bấm thử và **ghi lại phím thật trên từng hệ**, rồi sửa lại phần trợ giúp cho khớp. |
| 9 | **Điểm gốc: tay nắm / góc đối / tâm** | Menu và chuột phải. **Ctrl** = lấy tâm tạm thời, tính lại từ đúng vị trí chuột lúc nhấn. | 🟡 Chờ máy thật | Cùng vấn đề phím trên macOS như #8. Thêm: `TC_Nested_Target` kiểm **điểm cố định không được xê dịch trong không gian world** ở cả ba chế độ. |
| 10 | **Ẩn/hiện kích thước** | Toolbar 👁, menu, chuột phải. | 🟢 Xong | Bấm thử một lần. |
| 11 | **Cỡ chữ S / M / L** | Settings ▸ `dim_text_size` → 12 / 15 / 19. | 🟠 Chưa xác minh | Phụ thuộc rủi ro #2/#3 (xem hàng *Đơn vị pixel* bên dưới). Nhìn cả ba cỡ ở **100 % và 200 % DPI** — nếu đơn vị pixel sai thì chữ đúng cỡ ở mức này và sai gấp đôi ở mức kia. |
| 12 | **Kích thước của vật thể lân cận** | Menu *Measure nearby sizes*. **Không còn vẽ vạch** — ghost đã bỏ (D104). Chỉ còn là ứng viên snap và danh sách trong dialog. | 🟡 Chờ máy thật | Mở một **model thật, nặng**, vào một context có nhiều vật thể cùng cấp: xác nhận trần 200 dòng và ngân sách 100 ms có cắt đúng lúc, và việc cắt không làm treo khung hình. |
| 13 | **Kích thước yêu thích** | Toolbar ⭐ hoặc menu *Favorite Dimensions…* → dialog → bấm một dòng để áp dụng. Nhập/xuất CSV. Lưu theo **inch** nên đổi đơn vị model là danh sách tự đổi nhãn. | 🟡 Chờ máy thật | **Rủi ro #8 — nặng nhất còn lại.** Dialog chạy tốt khi cài từ mã nguồn, và hỏng **chỉ trong bản `.rbz` đã mã hoá**. Phải cài **một bản mã hoá thật qua Extension Warehouse** rồi mở dialog. Tier 1 và Tier 2 đều mù chỗ này vì cả hai chạy từ mã nguồn. |
| 14 | **Snap theo bước tròn** | Menu / chuột phải *Snap to increments*. Bước = `snap_increment`; để **0.0** thì tự suy từ đơn vị của model (mm cho hệ mét, 1/16″ cho hệ inch, 10 mm cho model đo bằng mét). **Không vẽ vạch** — thước đã bỏ (D102), snap vẫn chạy. | 🟡 Chờ máy thật | Thử ở model mm và model inch: kéo và đọc số, nó phải dừng đúng bội của bước. Kèm `TC_Settings_Roundtrip` cho mốc `0.0` — nó phải quay về là Float, không phải String. |
| 15 | **Scale vừa khít vật thể cha** | Vào bên trong group/component cha → chọn con → menu / chuột phải *Scale to parent*. Chế độ `stretch` / `fit` / `fill` × 5 tập trục, trong Settings. | 🟡 Chờ máy thật | Thử cả 3 chế độ trong group lồng nhau. Lưu ý theo thiết kế: lệnh này **chỉ phóng tại chỗ quanh tâm của chính nó**, không đẩy vật thể vào giữa cha — dời chỗ là một thao tác khác, và một lệnh không được là hai operation. Nếu anh muốn nó **cũng căn giữa**, đó là quyết định sản phẩm, nói tôi thêm. |
| 16 | **Reset về kích thước gốc** | Toolbar ↺ / menu / chuột phải *Reset to original size*. Nút xám đi nếu vật thể chưa từng bị scale. | 🟡 Chờ máy thật | **Rủi ro #10 — sai là vĩnh viễn.** Mốc gốc ghi vào file `.skp`, **ghi lần đầu thắng**, nên nếu bắt sai thời điểm thì không lần kéo nào sau đó sửa lại được. Chạy `TC_Applier_Undo`, và chạy nhánh `HTU_MANUAL_SAVE_RELOAD`: lưu file, đóng, mở lại, Reset vẫn phải về đúng chỗ. |
| 17 | **Lưu cài đặt** | Menu *Settings…* → dialog. Form **sinh từ schema**, nên không có danh sách thứ hai để quên một khoá. 18 khoá, mọi khoá đều có nơi dùng thật. | 🟡 Chờ máy thật | `Sketchup.write_default` / `read_default` **không ổn định kiểu** — bỏ vào Float, lấy ra String. Chạy `TC_Settings_Roundtrip` trên **cả SU2023 và SU2026**, trên **cả Windows (registry) và macOS (plist)** — bốn kho lưu khác nhau. Test bắt buộc xoá cache trước khi đọc lại, không thì nó đọc bản trong RAM và chứng minh số không. |
| 18 | **Tự đồng bộ theo model** | Không có thao tác. Tự cập nhật khi đổi vùng chọn, Undo, vào/ra context, File ▸ New. | 🟡 Chờ máy thật | **Rủi ro #9, chỉ có trên Windows:** sau File ▸ New, SketchUp dùng lại **cùng một** đối tượng model nhưng xoá sạch danh sách overlay, và không có callback nào cho ô tick trong bảng Overlays. Triệu chứng: phần vẽ **im lặng tắt hẳn**. Chạy `TC_Overlay_Install` + nhánh `HTU_MANUAL_FILE_NEW`. |

---

## Ngoài feature — những thứ chặn phát hành

| Hạng mục | Thao tác trên SketchUp | Độ hoàn thiện | Cần làm thêm gì |
|---|---|---|---|
| **Đơn vị pixel (HiDPI)** | Không thấy được. Nằm dưới **mọi** thứ được vẽ. | 🟠 Chưa xác minh | Đơn vị của `view.vpwidth` / `vpheight` **chưa ai kiểm chứng** (rủi ro #3), và SU2025 đổi cách tính (rủi ro #2). Nguy hiểm ở chỗ: test Tier 1 mã hoá đúng cái giả định đó nên **vẫn xanh dù sai**. `TC_Px_Units` in sẵn các số ra Ruby Console — chỉ cần chạy **ở 100 % rồi chạy lại ở 200 %**. Chạy một lần ở 100 % không chứng minh gì. |
| **Menu / chuột phải** | 18 mục menu, 12 mục chuột phải — cùng **một** registry, nên dấu tick không thể lệch nhau. Toolbar đã bỏ (D101). | 🟡 Chờ máy thật | Kiểm dấu tick của radio và toggle khớp với Settings, ở cả **giao diện sáng và tối**. |
| **Cầu nối dialog (CEF)** | Hai dialog: Favorites, Settings. | 🟡 Chờ máy thật | Rủi ro #12: khả năng của CEF trên **SU2023** còn mập mờ, và **một lỗi cú pháp JS = dialog trắng trơn, phía Ruby không hay biết gì**. Mở cả hai dialog trên SU2023 và SU2026 → chuột phải ▸ Inspect Element → console phải sạch. |
| **Chẩn đoán** | Menu ▸ *Diagnostics* → ghi phiên bản, nền tảng, cài đặt vào log. | 🟢 Xong | Bấm thử; dán kết quả vào §6 của checklist Tier 3. |
| **Gói `.rbz` mã hoá** | Cài qua Window ▸ Extension Manager. | 🟡 Chờ máy thật | **Đóng gói qua Signature Portal của Trimble, đừng tự mã hoá trước.** Đây là ô duy nhất mà cả Tier 1 lẫn Tier 2 đều mù. |
| **`LICENSE`** | — | ⚪ **Không có** | **Cần anh quyết.** Mã nguồn mở hay đóng-và-bán qua Warehouse — hai đường cho ra hai nội dung `NOTICE.md` khác nhau. Dù chọn đường nào, văn bản OFL vẫn phải đi kèm bộ chữ. `NOTICE.md` đang ghi thẳng: **chưa có `LICENSE` thì đừng nộp Warehouse.** |
| **O1 — nhiều vật thể một lúc** | Chọn nhiều rồi bấm **Scale** → rơi về **Scale gốc của SketchUp**. | 🟡 Chờ máy thật | **Không còn gấp sau D74.** Trước đây đa vùng chọn bị từ chối kèm một dòng status; giờ nó tự nhường cho tool gốc, nên người dùng không bị kẹt — họ được đúng hành vi mà họ sẽ có nếu không cài extension này. Câu hỏi còn lại chỉ là *có mở rộng bộ giải hay không*, không còn là *trường hợp này có được xử lý hay không*. Khuyến nghị không đổi: **phát hành bản một vật thể trước.** |

---

## Tóm tắt

**18 feature: 17 mã đã hoàn chỉnh và Tier 1 xanh, 1 đã bỏ có chủ đích (#7).**
Không feature nào còn thiếu mã. Feature **#0** không có trong 17 feature gốc — nó
được thêm sau M8 theo yêu cầu của chủ sản phẩm (**D74**).

Việc còn lại **không phải là viết thêm** — mà là chạy, trên máy có SketchUp:

1. Chạy **10 bộ Tier 2** trên SU2023 và SU2026 — phần lớn hàng 🟡 ở trên đóng lại bằng bước này. **Chạy `TC_Tool_Lifecycle` trước tiên**: nếu feature #0 hỏng thì mọi thứ còn lại là một tool không ai mở được bằng đường thường.
2. Đi **20 ô ma trận Tier 3** (tối thiểu 10 ô đã đánh dấu ●) — đóng #6 (cảm giác kéo), #11 (thứ tự vẽ), #2/#3 (đơn vị pixel), và phím bổ trợ trên macOS.
3. Cài **một bản mã hoá thật** — đóng #8, ô mù duy nhất của cả hai tầng test tự động.

Và hai quyết định là của anh, không phải của tôi: **`LICENSE`** và **O1**.
