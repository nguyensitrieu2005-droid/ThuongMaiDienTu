# Cấu trúc backend (mô hình 3 lớp)

Yêu cầu của trình duyệt đi qua các lớp theo thứ tự:

    Trình duyệt -> routes -> middleware -> controllers -> services -> MySQL
                                              |
                                            views (EJS) -> Trình duyệt

| Thư mục | Vai trò | Quy tắc |
|---|---|---|
| `server.js` | Khởi động server | Chỉ vài dòng |
| `app.js` | Cấu hình Express: session, view engine, gắn routes, xử lý lỗi | Không chứa nghiệp vụ |
| `routes/` | Khai báo địa chỉ URL và gắn controller, middleware | Không chứa logic |
| `middleware/` | Kiểm tra đăng nhập, quyền người bán, quyền admin, biến dùng chung cho view | Chạy trước controller |
| `controllers/` | Nhận yêu cầu, gọi service, trả về trang hoặc chuyển hướng | Không viết SQL |
| `services/` | Nghiệp vụ và câu lệnh SQL, kiểm tra dữ liệu, ném `UserError` khi người dùng nhập sai | Không biết gì về HTTP |
| `config/` | Hằng số, nhãn trạng thái | |
| `utils/` | Hàm tiện ích (slugify, thông báo, hàm cho view) | |
| `views/` | Giao diện EJS | |
| `database/` | Script SQL nâng cấp cơ sở dữ liệu | |
| `scripts/` | Công cụ dòng lệnh (tạo tài khoản admin) | |

## Ba nhóm chức năng

- **Người mua:** `store`, `auth`, `cart`, `order`, `account`
- **Người bán** (`/seller`): `controllers/seller/*`, `services/seller-*`
- **Quản trị** (`/admin`, đăng nhập riêng, phiên riêng): `controllers/admin/*`, `services/admin-*`

## Quy ước xử lý lỗi

- Lỗi do người dùng (nhập sai, hết hàng...): service ném `UserError`, controller bắt và hiện thông báo.
- Lỗi hệ thống khác: tự chuyển tới bộ xử lý lỗi tập trung ở cuối `app.js` (Express 5 hỗ trợ sẵn cho hàm async).
