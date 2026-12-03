# Jullybii – hướng dẫn đưa web lên mạng

Web này là file tĩnh (index.html), không cần cài Node hay build gì.

## Cách 1: Đưa lên Vercel (nhanh nhất)
1. Tạo tài khoản tại vercel.com (đăng nhập bằng GitHub hoặc Google).
2. Bấm Add New > Project, chọn kéo thả thư mục này (hoặc đẩy lên GitHub rồi Import).
3. Bấm Deploy. Xong sẽ có link dạng ten-ban.vercel.app.

## Cách 2: Chạy thử trên máy
Mở thư mục trong terminal rồi chạy: `npx serve .`  (cần cài Node.js), hoặc bấm đúp index.html.

## Nối Supabase để tự thêm/sửa sản phẩm
1. Tạo project tại supabase.com.
2. Vào SQL Editor, dán nội dung schema.sql, bấm Run.
3. Vào Project Settings > API, copy `Project URL` và khóa `anon public`.
4. Dán 2 giá trị đó vào config.js, rồi deploy lại.
5. Muốn thêm sản phẩm: vào Table Editor > products > Insert row.
   - `image_url`: link ảnh chính. `images`: danh sách ảnh khác dạng ["link2","link3"] (hiện ở mục "Ảnh khác từ sản phẩm").
   - `description`: mô tả, giá thuê theo ngày, ưu đãi. Xuống dòng được.
   - `code`, `size`: mã và size hiển thị đầu phần mô tả.
   - Ảnh nên upload lên Supabase Storage (bucket public) hoặc Cloudinary rồi dán link.
   - Đã chạy schema bản cũ? Xem 4 dòng `alter table` ở cuối schema.sql.

Lưu ý: chỉ dùng khóa `anon public` trong config.js, tuyệt đối không dùng khóa `service_role`.

## Sửa thông tin shop
Mở index.html, tìm số điện thoại, email, địa chỉ, link Zalo/Facebook và thay bằng của bạn.
