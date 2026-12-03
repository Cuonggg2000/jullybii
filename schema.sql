-- Chạy file này trong Supabase: SQL Editor > New query > Run
create table if not exists products (
  id bigint generated always as identity primary key,
  name text not null,
  category text not null check (category in ('aodai','dam','thietke','phukien')),
  price text not null,
  bg_color text default '#f6c6d6',
  image_url text,
  images jsonb default '[]',
  description text,
  code text,
  size text,
  active boolean default true,
  sort_order int default 0
);
alter table products enable row level security;
-- Khách chỉ được xem sản phẩm đang bật. Thêm/sửa/xóa làm trong Supabase Table Editor.
create policy "public read active" on products for select using (active = true);

insert into products (name, category, price, bg_color, sort_order) values
('Váy hoa nhí hồng pastel dáng dài','dam','150.000đ','#f6c6d6',1),
('Áo dài Tết đỏ thêu hoa','aodai','200.000đ','#e8908f',2),
('Áo dài trắng trơn chụp ảnh','aodai','180.000đ','#e9e3ee',3),
('Đầm dự tiệc xanh ngọc','dam','250.000đ','#a9d8c9',4),
('Váy thiết kế tay bồng','thietke','300.000đ','#d9c1ee',5),
('Set áo dài cách tân','thietke','220.000đ','#f5d9a8',6),
('Vòng cổ và hoa cài tóc','phukien','40.000đ','#f2b9a8',7),
('Túi nơ vintage','phukien','50.000đ','#c8d3f0',8);

-- NẾU BẠN ĐÃ CHẠY BẢN CŨ, chỉ cần chạy 4 dòng dưới để thêm cột mới:
-- alter table products add column if not exists images jsonb default '[]';
-- alter table products add column if not exists description text;
-- alter table products add column if not exists code text;
-- alter table products add column if not exists size text;

-- Ví dụ 1 sản phẩm đầy đủ ảnh và mô tả:
-- insert into products (name,category,price,code,size,image_url,images,description) values
-- ('Hồng cầu vai size L','aodai','50.000đ','N113','L','https://.../anh1.jpg',
--  '["https://.../anh2.jpg","https://.../anh3.jpg"]',
--  E'GIÁ THUÊ:\n50K / ngày\n90K / 2 ngày\n120K / 3 ngày\n\nGửi feedback sau thuê để được giảm 10% lần sau');
