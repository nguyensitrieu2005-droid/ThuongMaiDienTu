# Thanh toán chuyển khoản QR trực tiếp cho từng cửa hàng

## Luồng hoạt động
1. Người bán vào **Kênh người bán > Thanh toán**, nhập ngân hàng, số tài khoản và tên chủ tài khoản.
2. Khách đặt hàng, chọn **Chuyển khoản ngân hàng (quét mã QR)**. Mỗi cửa hàng trong đơn có một mã QR riêng
   (chuẩn VietQR) với đúng số tiền (tiền hàng của shop + phí vận chuyển của shop) và nội dung `MP` + 8 chữ số.
3. Khách quét mã, chuyển khoản. Tiền vào **thẳng tài khoản của cửa hàng**.
4. Dịch vụ báo biến động số dư gọi webhook `POST /webhooks/bank`. Hệ thống tìm mã `MP........` trong nội dung,
   đối chiếu số tiền và tài khoản nhận, rồi ghi nhận đã thanh toán.
5. Trang thanh toán của khách (đang mở) tự cập nhật: cửa hàng nào nhận được tiền sẽ hiện "Đã thanh toán";
   khi tất cả cửa hàng đã nhận hiện "Thanh toán thành công!".

## Quy tắc an toàn
- Số tiền chuyển phải **không thấp hơn** số tiền cần trả (chuyển thừa vẫn nhận, thiếu thì bỏ qua).
- Nếu thông báo có số tài khoản nhận, phải khớp tài khoản của cửa hàng.
- Gửi lại cùng một giao dịch không ghi trùng. Đơn đã hủy không được ghi nhận.
- Webhook yêu cầu khóa `BANK_WEBHOOK_SECRET` (header `Authorization: Apikey ...` hoặc `secure-token`).
- Đơn chuyển khoản chỉ được giao cho vận chuyển sau khi đã nhận tiền.

## Tiền giữa sàn và cửa hàng
- Khách chuyển thẳng cho shop: shop giữ toàn bộ tiền, nên **nộp hoa hồng cho sàn**
  (admin: Thanh toán shop > Shop nộp hoa hồng cho sàn).
- Phương thức khác (ví dụ COD qua sàn): sàn trả shop phần tiền hàng trừ hoa hồng như trước.

## Chạy thử không cần ngân hàng
Đặt `BANK_WEBHOOK_SECRET` trong `.env`, khởi động server, đặt đơn chuyển khoản, rồi chạy:

    node scripts/simulate-bank-webhook.js MP00000001

Trang thanh toán của khách sẽ tự đổi sang "Thanh toán thành công".
