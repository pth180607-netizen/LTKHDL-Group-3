# Power BI – Phần 03: tương tác với tỷ lệ hủy theo số đêm dự kiến

## Trạng thái bàn giao
Dự án nguồn `Hotel_Phan3.pbip` có mô hình, Power Query, 4 measure DAX, 2 biểu đồ, 3 KPI, 4 slicer. Đây là bản dự án PBIP dựng từ cấu trúc PBIR/TMSL, đã kiểm tra cú pháp JSON và đối chiếu số liệu CSV bằng Python, **chưa kiểm thử mở trong Power BI Desktop**. Không phải PBIX. Máy thực hiện không có Power BI Desktop, vì vậy không thể xác nhận tương thích hoặc lưu định dạng nhị phân `.pbix`. Không đổi đuôi `.pbip` thành `.pbix`.

## 1. Mở dự án (Windows, Power BI Desktop)
1. Giải nén toàn bộ thư mục `powerbi` (không tách riêng file .pbip khỏi hai thư mục `.Report` và `.SemanticModel`). Nếu đã chạy notebook mới, sử dụng CSV mới do notebook xuất. Đóng Power BI Desktop trước khi thay đường dẫn.
2. Trong VS Code, mở Terminal PowerShell tại thư mục `powerbi` và chạy:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\CAI_DAT_DUONG_DAN_POWERBI.ps1
   ```
   Lệnh chỉ cấu hình đường dẫn tuyệt đối trên máy hiện tại vào tham số `BookingCsvPath` của mô hình; không đổi chính sách hệ thống (chỉ phiên PowerShell con). Có thể thay thủ công trong Power BI: Home > Transform data > Manage Parameters > BookingCsvPath, chọn đường dẫn thật tới `03_powerbi_bookings.csv`.
3. Mở `Hotel_Phan3.pbip` bằng bản Power BI Desktop cập nhật. Nếu phiên bản yêu cầu, bật Power BI Project / enhanced report format trong Options > Preview features và khởi động lại. Refresh hoặc Transform data > Close & Apply. Nếu hỏi quyền truy cập file, chọn nguồn CSV cục bộ. Kiểm tra KPI và biểu đồ theo mục 3 và tệp KIEM_THU_SO_LIEU_POWER_BI.md. Nếu PBIP không mở được, dùng phương án dựng thủ công ở mục 2 (không cần PBIP).
4. File > Save As > Power BI Desktop file (*.pbix) > `03_Hotel_Customer_Stay.pbix`. Kiểm tra bằng cách đóng và mở lại file .pbix. Nộp .pbix cùng CSV, hướng dẫn kết nối lại, notebook Python. Khi chuyển máy, đổi tham số CSV hoặc Data source settings > Change Source rồi Refresh.

## 2. Cách dựng thủ công nếu dự án PBIP không tương thích
1. Power BI Desktop > Get data > Text/CSV > chọn `03_powerbi_bookings.csv`, UTF-8, delimiter comma, Transform Data. Đổi tên bảng thành `Bookings`. Các cột `total_guests`, `total_nights`, `lead_time`, `arrival_date_year`, `is_canceled`,  `is_first_in_dup_group`, `stay_order`, `lead_order` và cờ khác chọn Whole number. Các nhãn khác (bao gồm `trang_thai_loc`) chọn Text. Close & Apply.
2. Data view: chọn cột `stay_group` > Column tools > Sort by column > `stay_order`; chọn `lead_time_group` > Sort by column > `lead_order`. Không dùng sum đối với nhóm/cờ khi làm trục hoặc slicer.
3. Tạo từng measure bằng Modeling > New measure (mỗi measure một lần):
   ```dax
   Tong luot dat = COUNTROWS(Bookings)
   Luot huy = SUM(Bookings[is_canceled])
   Luot khong huy = [Tong luot dat] - [Luot huy]
   Ty le huy = DIVIDE([Luot huy], [Tong luot dat])
   ```
   Định dạng `Ty le huy` là Percentage, 2 chữ số thập phân; số lượt Whole number. Nếu bản địa hóa DAX dùng dấu `;`, đổi dấu phân cách trong DIVIDE.
4. Tạo 3 Card: `[Tong luot dat]`, `[Luot huy]`, `[Ty le huy]`. Thêm 4 Slicer: `hotel`, `arrival_date_year`, `market_segment`, `trang_thai_loc` (chọn “Giữ sau lọc trùng và cờ” để xem 86.637 dòng; xóa lựa chọn để xem toàn bộ 119.390 dòng; “Bị loại khi lọc trùng và cờ” chỉ xem 32.753 dòng bị loại). Nếu cần kiểm tra cách giữ dòng đầu nhóm, xóa bộ lọc trạng thái và chọn `is_first_in_dup_group = 1` trong Filters pane.
5. **Biểu đồ 1** (Hình 3.3b): Clustered column chart. X-axis `stay_group`; Y-axis `[Ty le huy]`; Legend `hotel`; Tooltips `[Tong luot dat]`, `[Luot huy]`. Tên: “Tỷ lệ hủy theo số đêm dự kiến và loại khách sạn (%)”. Bật data labels, bắt đầu trục Y từ 0, định dạng %; xanh City, cam Resort.
6. **Biểu đồ 2** (Hình 3.5a): Clustered column chart. X-axis `stay_group`; Y-axis `[Ty le huy]`; Legend `lead_time_group`; Tooltips `[Tong luot dat]`, `[Luot huy]`. Tên: “Tỷ lệ hủy theo số đêm dự kiến và thời gian đặt trước (%)”. Bật data labels và tooltip. Đây là cách thể hiện tương tác của cùng bảng pivot, không cần dùng ảnh PNG. Nhóm 0 đêm giữ riêng để KPI tổng không lệch.
7. Format > Edit interactions: slicer lọc cả hai biểu đồ và KPI. Kiểm tra khi bấm City/Resort, năm, phân khúc hoặc trạng thái sau lọc. Save As .pbix.

## 3. Bộ số đối chiếu khi thay đổi bộ lọc
| KPI / nhóm | Toàn bộ bản ghi – bỏ chọn mọi slicer | Lọc trùng và cờ – chỉ giữ sau lọc |
|---|---:|---:|
| Tổng lượt | 119.390 | 86.637 |
| Hủy (bao gồm No-Show) | 44.224 | 23.985 |
| Tỷ lệ hủy | 37,04% | 27,68% |
| 0 đêm | 4,90% | Không có |
| 1–2 đêm | 35,83% | 22,38% |
| 3–5 đêm | 38,99% | 30,25% |
| 6+ đêm | 35,92% | 32,61% |
| City Hotel, 6+ đêm | 45,23% | 41,96% |
| Resort Hotel, 6+ đêm | 31,90% | 28,65% |

Khi bỏ lọc, tổng tỷ lệ là tổng số hủy / tổng số lượt đặt, không phải trung bình tỷ lệ nhóm. Kiểm tra chi tiết trong notebook 03 mục 3.7–3.9. Đặt trước >180 ngày, 6+ đêm: 43,73% (toàn bộ bản ghi). Đặt trước >180 ngày, 1–2 đêm: 66,97% (toàn bộ bản ghi). Kết luận thận trọng: tỷ lệ thay đổi theo cơ cấu mẫu và nhóm.

## 4. Nguồn hướng dẫn kỹ thuật
- https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview
- https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report
- https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-dataset
- https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-query-overview

## 5. Kiểm thử trước nộp
Xem `KIEM_THU_SO_LIEU_POWER_BI.md` (9 tình huống lọc). Đã xác minh trường dữ liệu, measure và cấu hình 2 visual/3 card/4 slicer bằng Python, chưa kiểm thử kết xuất hoặc tương tác trên Desktop. Chỉ công nhận điểm cộng khi `.pbix` mở lại được, Refresh thành công và các số khớp.
