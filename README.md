# 🏨 Hotel Booking Analysis with Python

Phân tích nhu cầu đặt phòng và các yếu tố liên quan đến tỷ lệ hủy phòng tại hai loại khách sạn bằng Python.

## 📌 1. Giới thiệu đề tài

Dự án sử dụng bộ dữ liệu **Hotel Booking Demand** để khám phá xu hướng đặt phòng, phân tích tỷ lệ hủy phòng và tìm hiểu mối liên hệ giữa đặc điểm khách hàng, thời gian đặt trước và thời gian lưu trú.



### 🎯 Mục tiêu

- Khám phá dữ liệu và xu hướng nhu cầu đặt phòng.
- Phân tích tỷ lệ hủy phòng theo các yếu tố liên quan.
- Tìm hiểu đặc điểm khách hàng và thời gian lưu trú.
- Trực quan hóa kết quả bằng biểu đồ.
- Đưa ra nhận xét và kết luận dựa trên dữ liệu.

## 👥 2. Thành viên và phân công công việc

| Thành viên | Vai trò | Nhiệm vụ chính |
|---|---|---|
| **PThao – Người 1** | Data & Booking Demand | Khám phá dữ liệu, tiền xử lý, phân tích nhu cầu đặt phòng và xu hướng mùa vụ |
| **Phượng – Người 2** | Cancellation Analysis | Phân tích tỷ lệ hủy phòng, thời gian đặt trước và kênh đặt phòng |
| **Ngân – Người 3** | Customer & Stay Analysis | Phân tích đặc điểm khách hàng, quy mô nhóm khách và thời gian lưu trú |

### 👩‍💻 Người 1 – PThao: Dữ liệu và nhu cầu đặt phòng

**Nội dung thực hiện:**

- Giới thiệu nguồn dữ liệu, tác giả và giấy phép sử dụng.
- Đọc và khám phá dữ liệu bằng Pandas.
- Kiểm tra kiểu dữ liệu, dữ liệu thiếu, dữ liệu trùng lặp và giá trị bất hợp lý.
- Làm sạch dữ liệu và tạo các thuộc tính phục vụ phân tích.
- Phân tích số lượt đặt phòng theo loại khách sạn, tháng và năm.
- Xây dựng 3 biểu đồ và viết nhận xét.

**Sản phẩm bàn giao:**

- `01_Data_Cleaning.ipynb`
- File dữ liệu sau làm sạch.
- 3 biểu đồ kèm nhận xét.
- Nội dung tổng quan dữ liệu cho báo cáo.

### 👩‍💻 Người 2 – Phượng: Phân tích tỷ lệ hủy phòng

**Nội dung thực hiện:**

- Sử dụng bộ dữ liệu đã được Người 1 làm sạch.
- Kiểm tra các cột liên quan đến hủy phòng và thời gian đặt trước.
- Tạo nhóm thời gian đặt trước `lead_time_group`.
- Phân tích số lượng và tỷ lệ hủy phòng.
- So sánh tỷ lệ hủy giữa hai loại khách sạn.
- Phân tích tỷ lệ hủy theo kênh đặt phòng và thời gian đặt trước.
- Xây dựng 4 biểu đồ và viết nhận xét.

**Sản phẩm bàn giao:**

- `02_Cancellation_Analysis.ipynb`
- Các bảng thống kê và pivot table.
- 4 biểu đồ kèm nhận xét.
- Nội dung phân tích và kết luận cho báo cáo.

### 👩‍💻 Người 3 – Ngân: Phân tích khách hàng và thời gian lưu trú

**Nội dung thực hiện:**

- Sử dụng bộ dữ liệu đã được làm sạch thống nhất.
- Tạo thuộc tính `total_guests` và `guest_group`.
- Sử dụng thuộc tính `total_nights` do Người 1 tạo.
- Phân nhóm thời gian lưu trú thành ngắn, trung bình và dài.
- Phân tích quy mô nhóm khách và thời gian lưu trú trung bình.
- So sánh thời gian lưu trú giữa khách đi theo gia đình và khách đi ít người.
- Phân tích tỷ lệ hủy theo nhóm thời gian lưu trú.
- Xây dựng 3 biểu đồ và viết nhận xét.

**Sản phẩm bàn giao:**

- `03_Customer_Stay_Analysis.ipynb`
- Các bảng thống kê và pivot table.
- 3 biểu đồ kèm nhận xét.
- Nội dung phân tích và kết luận cho báo cáo.

## 📊 3. Các câu hỏi phân tích

### Phần 1 – Nhu cầu đặt phòng

1. Có bao nhiêu lượt đặt phòng ở mỗi loại khách sạn?
2. City Hotel và Resort Hotel có tỷ trọng đặt phòng như thế nào?
3. Tháng nào có số lượng đặt phòng cao nhất?
4. Năm nào có số lượng đặt phòng cao nhất?

### Phần 2 – Tỷ lệ hủy phòng

5. Tổng số lượt đặt phòng bị hủy và không bị hủy là bao nhiêu?
6. Tỷ lệ hủy phòng của City Hotel và Resort Hotel khác nhau thế nào?
7. Kênh đặt phòng nào có tỷ lệ hủy cao nhất?
8. Thời gian đặt trước có liên quan như thế nào đến tỷ lệ hủy phòng?

### Phần 3 – Khách hàng và thời gian lưu trú

9. Nhóm khách có quy mô bao nhiêu người chiếm tỷ trọng lớn nhất?
10. Thời gian lưu trú trung bình tại mỗi loại khách sạn là bao nhiêu?
11. Khách đi theo nhóm gia đình có số đêm lưu trú khác khách đi ít người không?
12. Tỷ lệ hủy phòng thay đổi như thế nào theo số đêm lưu trú?

## 🧰 4. Công nghệ sử dụng

- **Python** – ngôn ngữ lập trình.
- **Pandas, NumPy** – xử lý và phân tích dữ liệu.
- **Matplotlib, Seaborn** – trực quan hóa dữ liệu.
- **Jupyter Notebook** – thực hiện và trình bày phân tích.
- **Git, GitHub** – quản lý mã nguồn và cộng tác nhóm.

## 📁 5. Cấu trúc dự án

```text
Hotel-Booking-Analysis/
│
├── data/
│   ├── README.md
│   └── processed/
│       └── hotel_bookings_cleaned.csv
│
├── notebooks/
│   ├── 01_Data_Cleaning.ipynb
│   ├── 02_Cancellation_Analysis.ipynb
│   ├── 03_Customer_Stay_Analysis.ipynb
│   └── Hotel_Booking_Analysis.ipynb
│
├── reports/
│   ├── report.pdf
│   └── slides.pptx
│
├── figures/
│
├── README.md
└── requirements.txt
```

*Lưu ý: Tên file dữ liệu, báo cáo và notebook cần được cập nhật theo đúng các file thực tế của nhóm.*

## 🗂️ 6. Dữ liệu

Dự án sử dụng bộ dữ liệu **Hotel Booking Demand**, chứa thông tin về hoạt động đặt phòng của City Hotel và Resort Hotel.

Dữ liệu gốc có khoảng **119.390 dòng và 32 cột**.

Các bước xử lý dữ liệu gồm:

- Kiểm tra dữ liệu thiếu và dữ liệu trùng lặp.
- Kiểm tra kiểu dữ liệu và giá trị bất hợp lý.
- Xử lý các trường ngày tháng.
- Tạo các thuộc tính phục vụ phân tích.
- Thống nhất một bộ dữ liệu đã làm sạch để cả ba thành viên sử dụng.

Không tự động xóa tất cả các dòng có dữ liệu thiếu. Các giá trị cần được xem xét dựa trên ý nghĩa của từng thuộc tính.

File CSV gốc được hướng dẫn tải từ nguồn dữ liệu; không đưa lên GitHub nếu không cần thiết.

## 🤝 7. Phối hợp nhóm

| Công việc chung | Người phụ trách |
|---|---|
| Tiền xử lý dữ liệu chính | PThao – Người 1 |
| Kiểm tra chất lượng dữ liệu | Cả 3 thành viên |
| Phân tích nhu cầu đặt phòng | PThao – Người 1 |
| Phân tích tỷ lệ hủy phòng | Phượng – Người 2 |
| Phân tích khách hàng và lưu trú | Ngân – Người 3 |
| Quản lý GitHub và kiểm tra commit | Phượng – Người 2 |
| README và cấu trúc dự án | PThao – Người 1 |
| Ghép notebook và kiểm thử | Ngân – Người 3 |
| Báo cáo và slide | Mỗi người phụ trách phần của mình |
| Thuyết trình và trả lời câu hỏi | Cả 3 thành viên |

Mỗi thành viên có trách nhiệm kiểm tra tính thống nhất của dữ liệu và phối hợp khi ghép notebook. Người 2 và Người 3 hỗ trợ kiểm tra dữ liệu để giảm tải cho Người 1 trong giai đoạn tiền xử lý.

## 🗓️ 8. Tiến độ thực hiện

| Giai đoạn | Công việc | Người thực hiện |
|---|---|---|
| Ngày 1 | Tạo GitHub, tải dữ liệu, phân công | Cả nhóm |
| Ngày 2–3 | Khám phá và làm sạch dữ liệu | Người 1, Người 2 và Người 3 cùng kiểm tra |
| Ngày 4–5 | Phân tích theo từng hướng | Cả nhóm |
| Ngày 6 | Hoàn thiện biểu đồ và nhận xét | Cả nhóm |
| Ngày 7 | Ghép notebook và kiểm tra kết quả | Cả nhóm |
| Ngày 8 | Viết báo cáo và làm slide | Cả nhóm |
| Ngày 9 | Kiểm tra GitHub và chạy lại notebook | Cả nhóm |
| Ngày 10 | Tập thuyết trình và demo | Cả nhóm |


## 📌 9. Kết quả kỳ vọng

Dự án hướng đến việc làm rõ:

- Xu hướng và tính mùa vụ trong nhu cầu đặt phòng.
- Các yếu tố có mối liên hệ với tỷ lệ hủy phòng.
- Sự khác biệt về đặc điểm khách hàng và thời gian lưu trú giữa hai loại khách sạn.
- Các phát hiện được hỗ trợ bằng bảng thống kê và biểu đồ.

Kết quả được tổng hợp trong notebook, báo cáo và slide thuyết trình.

---

**Dự án học tập nhóm – Python Data Analysis**
