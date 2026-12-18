# Hướng dẫn dùng dữ liệu đã làm sạch (hotel_bookings_clean.csv)

Tài liệu này dành cho người làm phần phân tích tiếp theo. Đọc hết trước khi viết dòng mã đầu tiên.

## 1. Tệp nào là nguồn duy nhất
- `clean_data/hotel_bookings_clean.csv`: dữ liệu đã làm sạch. **Không sửa tay**; muốn đổi quy tắc thì sửa `notebook/01_PThao_Data_Cleaning.ipynb` và chạy lại.
- `clean_data/data_dictionary.csv`: ý nghĩa, kiểu, giá trị hợp lệ của từng cột.
- `clean_data/cleaning_log.csv` và `clean_data/manifest.json`: nhật ký xử lý và dấu vết tái lập (MD5 file gốc, phiên bản thư viện).

## 2. Cách đọc file (đúng kiểu dữ liệu)
File CSV không giữ kiểu ngày và kiểu nhóm có thứ tự. Luôn đọc bằng đoạn sau (hoặc hàm `load_clean` trong notebook 01, mục 8.2):

```python
import pandas as pd
LEAD_ORDER = ['0–7 ngày', '8–30 ngày', '31–90 ngày', '91–180 ngày', '>180 ngày']
df = pd.read_csv('clean_data/hotel_bookings_clean.csv',
                 parse_dates=['arrival_date', 'arrival_year_month', 'reservation_status_date'])
df['lead_time_group'] = pd.Categorical(df['lead_time_group'], categories=LEAD_ORDER, ordered=True)
```

## 3. Mỗi dòng là gì
Mỗi dòng là **một bản ghi đặt phòng**, có thể là một phòng trong một lần đặt nhiều phòng; **không** chắc là một khách khác nhau. Dữ liệu không có booking ID và không có mã phòng.

## 4. Chọn tập con theo mục đích (bắt buộc)
| Phân tích | Lọc | Vì sao |
|---|---|---|
| Số lượt đặt, tỷ lệ hủy, kênh đặt, lead time | Không lọc cờ; **chạy thêm** với `is_first_in_dup_group == 1` và báo cáo cả hai nếu khác nhau đáng kể | Kết quả nhạy với bản ghi trùng |
| Số đêm lưu trú | Loại `is_same_day_stay == 1` | 0 đêm không đo được thời gian ở |
| Quy mô nhóm khách | Loại `no_guest_recorded == 1` | Không ghi nhận số khách |
| ADR, doanh thu | `is_canceled == 0`, loại `adr_invalid`, `adr_zero`, `is_same_day_stay` | ADR của đơn hủy chỉ là giá niêm yết; ADR = 0 / 0 đêm không có nghĩa |

## 5. Các bẫy đã biết (đừng giẫm lại)
1. **Không gọi `drop_duplicates()` trên file sạch.** Các cột cờ giống hệt nhau giữa các bản sao nên chúng vẫn bị xóa, làm mất đặt phòng đoàn. Dùng `df[df['is_first_in_dup_group'] == 1]`.
2. `agent == 0` nghĩa là **không qua đại lý**, không phải đại lý số 0. Dùng `has_agent`.
3. `country == 'Unknown'` là thiếu dữ liệu, không phải một quốc gia (464/488 dòng ở Resort Hotel).
4. `reservation_status` và `reservation_status_date` là **kết cục** sau đặt phòng; không dùng làm biến giải thích khi dự báo / giải thích việc hủy (rò rỉ thông tin). `assigned_room_type` và `room_changed` cũng chỉ biết sau khi khách đến.
5. `is_canceled = 1` gồm cả `No-Show`.
6. Không dùng `arrival_date_week_number` (không theo tuần ISO). Tự tính từ `arrival_date`.
7. Dữ liệu chỉ có 07/2015–08/2017: 2015 chỉ có 6 tháng, 2017 chỉ có 8 tháng. Không so sánh tổng thô giữa các năm; chỉ 2016 đủ 12 tháng.
8. Nhóm `Non Refund` có tỷ lệ hủy ~95%: bất thường chưa giải thích được. Không suy ra "đặt cọc không hoàn tiền làm khách hủy".
9. Mọi so sánh chỉ là **tương quan**; không suy diễn quan hệ nhân quả.
10. Con số về **tháng cao điểm** và **tỷ lệ hủy** thay đổi theo cách xử lý bản ghi trùng (xem mục 3.3.7 notebook 01). Hãy nêu rõ cách đếm hoặc báo cáo cả hai.

## 6. Quy trình khi bạn cần thay đổi cách làm sạch
1. Sửa notebook 01 (chỉ sửa trong mục 4 và cập nhật lý do ở mục 3 tương ứng).
2. Chạy lại toàn bộ từ trên xuống (Restart and Run All). Bộ kiểm định mục 8.2 phải PASS 100%.
3. Cập nhật từ điển nếu thêm / bỏ cột (notebook sẽ dừng nếu quên).
4. Commit cùng lúc: notebook, `hotel_bookings_clean.csv`, `data_dictionary.csv`, `cleaning_log.csv`, `manifest.json`.
5. Báo cho cả nhóm số dòng mới và những gì thay đổi.

## 7. Danh sách kiểm tra trước khi nộp phần của bạn
- [ ] Đã đọc từ điển dữ liệu và mục 5 (các bẫy).
- [ ] Mỗi phân tích ghi rõ tập con đã lọc và số dòng còn lại.
- [ ] Kết quả nhạy với bản ghi trùng đã được báo cáo kèm điều kiện.
- [ ] Biểu đồ có tiêu đề, nhãn trục, đơn vị và nhận xét dựa trên số liệu.
- [ ] Notebook chạy được từ đầu trên máy sạch (Restart and Run All, không lỗi).
- [ ] Không có đường dẫn tuyệt đối (ví dụ `C:\Users\...`) trong mã.
