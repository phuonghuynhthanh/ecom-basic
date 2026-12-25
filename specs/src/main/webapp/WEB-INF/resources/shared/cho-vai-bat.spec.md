# Spec: cho-vai-bat

Phạm vi: `src/main/webapp/WEB-INF/resources/**`, `src/main/webapp/WEB-INF/view/**`.
Loại: refactor giao diện. Chế độ: tự động. Bảng màu do agent chọn (tự động, cần xem lại).

## 1. Mục tiêu

Làm lại giao diện ShopSWP với bảng màu có lý do riêng. Xanh cobalt phủ kín đầu trang kèm nút vàng là cặp màu mặc định của trang mẫu, không nói gì về việc sàn có nhiều gian hàng.

## 2. Bối cảnh và kiến thức

Hình ảnh gốc: Dãy sạp trong chợ, mỗi sạp một tấm bạt khác màu, bảng giá viết đỏ.

"AI Slop" ở đây là những lựa chọn xuất hiện vì quen tay: nền gần đen với một màu chói, nền kem với xanh rừng hoặc cam đất, tím chuyển xanh, chữ nhỏ viết hoa phía trên mọi tiêu đề, lưới thẻ giống hệt nhau. Cách tránh là lấy màu từ một vật có thật trong việc mà ứng dụng phục vụ.

```mermaid
flowchart LR
  A[Vật có thật] --> B[Biến màu theo vai trò]
  B --> C[Thành phần dùng chung]
  C --> D[Các màn hình]
```

## 3. Hành vi

| Vai trò | Màu |
| --- | --- |
| nền trang | `#ffffff` |
| dải bạt đầu trang | `#bfe6e1` |
| chữ | `#1d1a1a` |
| chữ phụ | `#5a5353` |
| hành động và giá | `#c4261d` |
| đường kẻ | `#d9d4d2` |
| màu bạt từng gian hàng | `#1b6f8a`, `#7a8b1f`, `#b4571a`, `#8a3b5e`, `#2f6b3c`, `#46505e` |

1. Mỗi gian hàng có một màu bạt cố định tính từ mã gian hàng, hiện ở mép mái hiên của ô gian hàng, nhãn gian hàng trong giỏ và trong đơn.
2. Mái hiên là hình vẽ CSS hoặc SVG ở đầu ô gian hàng, không phải vạch màu bên cạnh thẻ.
3. Lỗi và xóa phải phân biệt được với nút chính cũng màu đỏ: dùng nút viền kèm biểu tượng và chữ.
4. Khu người bán và quản trị nền trắng, thanh bên sáng, không phủ một màu đậm.
5. Màu nằm trong biến theo vai trò; template và component không viết mã màu thẳng.
6. Không đổi chức năng, đường dẫn, tên trường biểu mẫu, quyền hạn, nội dung dữ liệu.

## 4. Quyết định

| Lựa chọn | Được | Mất |
| --- | --- | --- |
| **Bảng màu mới và sửa bố cục màn chính** (chọn) | khác hẳn bản cũ, chức năng giữ nguyên | phải quay lại video |
| Chỉ đổi giá trị biến màu | nhanh | bố cục cũ vẫn mang nét trang mẫu |

## 5. Tiêu chí nghiệm thu

- Dựng Docker thành công.
- `impeccable detect` không còn mục nào chưa giải thích; axe không có lỗi mức serious trở lên ở 1440, 768 và 375 px; không tràn ngang.
- Đi trọn luồng chính trên bản chạy thật.
