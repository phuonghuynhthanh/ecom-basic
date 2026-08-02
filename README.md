# ShopSWP

ShopSWP là nền tảng thương mại điện tử đa nhà bán hàng, xây dựng với Spring Boot và giao diện JSP. Hệ thống tách quyền khách hàng, người bán và quản trị viên để hỗ trợ toàn bộ quy trình từ khám phá sản phẩm đến vận hành cửa hàng.

## Chức năng chính

- Khách hàng: đăng ký, đăng nhập, tìm kiếm sản phẩm, xem chi tiết, giỏ hàng, đặt hàng, theo dõi đơn và đánh giá sản phẩm.
- Seller: đăng ký cửa hàng, quản lý sản phẩm/biến thể, theo dõi đơn hàng và dashboard doanh thu.
- Admin: dashboard toàn hệ thống, quản lý người dùng, duyệt seller, quản lý sản phẩm và kiểm duyệt đánh giá.
- Tích hợp: tính phí giao hàng GHN và thanh toán VNPay thông qua biến môi trường.

## Công nghệ

- Java 17, Spring Boot 3, Spring Security, Spring Data JPA
- JSP/JSTL, HTML, CSS và JavaScript
- Microsoft SQL Server
- Docker Compose

## Chạy nhanh với Docker

Cài Docker Desktop, sau đó chạy tại thư mục project:

```powershell
docker compose up --build
```

Mở [http://localhost:18080](http://localhost:18080). Compose tự tạo SQL Server, database `shopswp` và khởi tạo dữ liệu demo ở lần chạy đầu.

Dừng các dịch vụ:

```powershell
docker compose down
```

Khởi tạo lại cơ sở dữ liệu sạch (xoá volume dữ liệu hiện tại):

```powershell
docker compose down -v
docker compose up --build
```

## Chạy không dùng Docker

Yêu cầu Java 17, Maven và một SQL Server đang chạy. Tạo database `shopswp`, sau đó đặt các biến môi trường datasource phù hợp và chạy:

```powershell
.\mvnw.cmd spring-boot:run
```

Các biến cấu hình thường dùng:

| Biến | Mục đích |
| --- | --- |
| `SPRING_DATASOURCE_URL` | Chuỗi kết nối SQL Server |
| `SPRING_DATASOURCE_USERNAME` | Tài khoản database |
| `SPRING_DATASOURCE_PASSWORD` | Mật khẩu database |
| `MSSQL_SA_PASSWORD` | Mật khẩu `sa` khi dùng Docker Compose |
| `VNPAY_TMN_CODE`, `VNPAY_HASH_SECRET` | Thông tin sandbox VNPay |
| `GHN_TOKEN`, `GHN_SHOP_ID` | Thông tin GHN |
| `MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD` | SMTP cho chức năng email |

## Dữ liệu demo

Ở database mới, ứng dụng tự seed tài khoản, cửa hàng, sản phẩm, giỏ hàng, đơn hàng và đánh giá để thuận tiện kiểm thử.

| Vai trò | Email | Mật khẩu |
| --- | --- | --- |
| Admin | `admin@shopswp.local` | `Demo@123` |
| Seller | `seller1@shopswp.local` | `Demo@123` |
| Customer | `customer@shopswp.local` | `Demo@123` |

Không đưa ảnh minh hoạ hoặc ảnh demo vào README này; phần trình bày trực quan được quản lý độc lập cho portfolio.

## Kiểm thử

```powershell
.\mvnw.cmd test
```

## Cấu trúc mã nguồn

```text
src/main/java/com/shopswp/
├── config/       # Security, MVC và cấu hình khởi tạo
├── controller/   # Controller client, seller và admin
├── domain/       # Entity, DTO và enum nghiệp vụ
├── reposirory/   # Spring Data repositories
└── service/      # Nghiệp vụ ứng dụng
```
