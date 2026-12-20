# Đối chiếu số liệu Power BI

Kiểm tra tĩnh từ CSV Python và trường trong model.bim/visual.json: PASS. Có 2 clustered column chart, 3 Card, 4 Slicer, 4 measure. Chưa chạy Power BI Desktop: bảng dưới là số kỳ vọng để kiểm thử tương tác thật trên Windows, không phải log chạy Desktop.

| Bộ lọc thử | Tổng lượt | Hủy | Tỷ lệ |
|---|---:|---:|---:|
| Toàn bộ (bỏ mọi lọc) | 119.390 | 44.224 | 37.04% |
| Chỉ giữ sau lọc | 86.637 | 23.985 | 27.68% |
| Giữ dòng đầu nhóm (cờ = 1) | 87.396 | 24.025 | 27.49% |
| Toàn bộ – City Hotel | 79.330 | 33.102 | 41.73% |
| Toàn bộ – Resort Hotel | 40.060 | 11.122 | 27.76% |
| Toàn bộ – City, 6+ đêm | 5.366 | 2.427 | 45.23% |
| Đã lọc – Resort, 6+ đêm | 10.974 | 3.144 | 28.65% |
| Toàn bộ – 6+ đêm, >180 ngày | 5.292 | 2.314 | 43.73% |
| Toàn bộ – 1–2 đêm, >180 ngày | 9.006 | 6.031 | 66.97% |

Đối với ô giao nhau, lọc đúng nhóm đêm và khách sạn/lead time hoặc đọc tooltip. Xóa lọc sau mỗi phép thử. Chọn “Bị loại khi lọc trùng và cờ” chỉ xem các dòng bị loại; xóa lựa chọn để xem toàn bộ dữ liệu.
