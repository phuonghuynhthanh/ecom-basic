# giao-dien-san

## Vị trí

Tệp `src/main/webapp/WEB-INF/resources/shared/shop.css` cùng ba khung JSP: `client/layout/header.jsp`, `seller/layout/master.jsp`, `admin/layout/master.jsp`.

## Mục đích

Ba vai trò (khách, người bán, quản trị) nhìn thấy cùng một sàn. Khách mua được hàng từ đầu tới cuối ngay trên bản chạy local.

## Bối cảnh và kiến thức

Mỗi trang đang có tệp CSS riêng với nền chuyển màu và bóng đổ khác nhau. Trang thanh toán gọi API GHN để lấy tỉnh, quận, phường. Khi `GHN_TOKEN` trống, danh sách này rỗng và khách không đặt được hàng.

```mermaid
flowchart LR
    Client[Trang khách] --> Shop[shop.css]
    Seller[Trang người bán] --> Shop
    Admin[Trang quản trị] --> Shop
    Checkout[Thanh toán] -->|/shipping/ghn| Controller
    Controller -->|có token| GHN[API GHN]
    Controller -->|không có token| Local[Địa chỉ mẫu và ShippingService]
```

## Quyết định và trade-off

| Quyết định | Phương án | Ưu | Nhược |
| --- | --- | --- | --- |
| Cách đổi giao diện | Viết lại mọi trang JSP | Sạch nhất | Thay đổi rất lớn với kho mã của nhóm |
| | Đổi bảng màu trong CSS cũ, thêm một tệp chung, viết lại trang chính | Giữ được cấu trúc và JavaScript của nhóm | Còn CSS cũ |

Đã chọn: phương án hai (tự động, cần xem lại).

| Quyết định | Phương án | Ưu | Nhược |
| --- | --- | --- | --- |
| Khi thiếu token GHN | Báo lỗi | Đúng thực tế | Không chạy thử được đặt hàng |
| | Dùng ba tỉnh mẫu và phí 30.000 đồng | Chạy được trọn luồng | Phí không phải giá GHN thật |

Đã chọn: dùng dữ liệu mẫu, chỉ khi `ghn.token` trống (tự động, cần xem lại).

## Đầu vào

Model attribute và session attribute hiện có. Biến `ghn.token`.

## Đầu ra

Cùng đường dẫn, tên trường và API như trước.

## Logic

1. Màu chủ đạo là xanh cobalt; vàng nghệ chỉ dùng cho nút mua và số trên giỏ hàng.
2. Trang chủ mở đầu bằng ô tìm kiếm và sản phẩm thật, sau đó tới các gian hàng.
3. Bỏ nội dung không có thật: giá gạch và mức giảm 20% tự tính, nhãn "Hot" theo thứ tự, địa chỉ và số điện thoại mẫu, liên kết dẫn tới trang không tồn tại, nút chat không hoạt động.
4. Nhấn Enter ở trang đăng nhập gửi biểu mẫu.
5. `/seller/register` đưa khách chưa đăng nhập tới trang đăng nhập thay vì trả mã 500.
6. JavaScript của trang người bán chỉ nạp một lần, sau Chart.js.
7. Dữ liệu mẫu có tên sản phẩm khớp với ảnh.

## Trường hợp biên

- Sản phẩm chưa có đánh giá: hiện "Chưa có đánh giá" thay vì 0 sao.
- Không có kết quả: hiện lời nhắn và liên kết xóa lọc.

## Kiểm thử

- `mvn test` và `docker compose build app` thành công.
- Chạy thật ba vai trò: tìm, xem, thêm giỏ, đặt hàng, đánh giá; người bán thêm sản phẩm; quản trị duyệt gian hàng.
- axe ở 1440, 768 và 375 px.
