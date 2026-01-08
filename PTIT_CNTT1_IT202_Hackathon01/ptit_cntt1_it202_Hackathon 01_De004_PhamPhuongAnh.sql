create database hackathon01_phamphuonganh;

use hackathon01_phamphuonganh;

-- PHẦN 1: Tạo CSDL và các bảng:
-- 1. Tạo bảng (10 điểm) Tạo 4 bảng User, Product, Order, Order_Detail với cấu trúc và kiểu dữ liệu hợp lý. 
-- Đảm bảo có các khóa chính (PK) và khóa ngoại (FK) để liên kết các bảng.

create table users(
	user_id varchar(5) primary key,
	user_name varchar(100) not null,
	user_email varchar(100) not null unique,
	user_phone varchar(15) not null unique
);

create table product(
	product_id varchar(5) primary key,
    product_name varchar(150) not null,
    product_price decimal(10,2) not null,
    stock_quantity int not null
);

create table orders (
	order_id int auto_increment primary key,
	user_id varchar(5),
	order_date date not null ,
	total_price decimal(10, 2) not null,
	order_status varchar(20) not null,
    foreign key (user_id) references users(user_id)
);

create table order_detail(
	order_detail_id int auto_increment primary key,
	order_id int not null,
	product_id varchar(5) not null,
	quantity int not null,
	unit_price decimal(10,2) not null,
	foreign key (order_id) references orders(order_id),
    foreign key (product_id)references product(product_id)
);

-- 2. Chèn dữ liệu (8 điểm) Thêm dữ liệu vào 4 bảng đã tạo:

insert into users (user_id, user_name, user_email, user_phone) values 
('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', '036532628'),
('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890'),
('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901'),
('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

insert into product (product_id, product_name, product_price, stock_quantity) values
('P001', 'Áo thun nam', '199000', 50),
('P002', 'Quần jean nữ', '399000', 40),
('P003', 'Giày sneaker', '899000', 30),
('P004', 'Túi xách thời trang', '599000', 20),
('P005', 'Đồng hồ đeo tay', '1299000', 35);

insert into orders (user_id, order_date, total_price, order_status) values
('U001', '2025-05-01', '1098000', 'cancelled'),
('U002', '2025-05-02', '399000', 'completed'),
('U003', '2025-05-03', '1798000', 'processing'),
('U002', '2025-05-04', '599000', 'pending'),
('U005', '2025-05-01', '1299000', 'completed');

insert into order_detail(order_id, product_id, quantity, unit_price) values
(1, 'P001', 2, '199000'),
(2, 'P003', 1, '899000'),
(3, 'P002', 1, '399000'),
(4, 'P005', 3, '1299000'),
(5, 'P004', 2, '599000');


-- 3.  Cập nhật thông tin người dùng. Hãy viết câu lệnh cập nhật số điện thoại của người dùng có user_id = 'U003' thành "096532628".
update users set user_phone = '096532628' where user_id = 'U003';

-- 4. Do khách hàng đã huỷ đơn hàng có  order_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật order_status thành "Cancelled".
update orders set order_status = 'cancelled' where order_id = 3;

-- 5. Viết câu lệnh xóa tất cả các bản ghi trong bảng Order có order_status là "Cancelled" và order_date trước ngày "2025-03-04".
delete from orders where order_status = 'cancelled' and order_date < '2025-03-04';





-- PHẦN 2: Truy vấn dữ liệu cơ bản
-- 6. Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và ngày đặt hàng sau ngày “2025-03-01”.
select order_id, order_date, order_status from orders where order_status like 'completed' and order_date > '2025-03-01';

-- 7. Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”.
select user_name, user_email from users where user_phone like '09%';

-- 8. Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date. Kết quả sắp xếp theo (order_date) giảm dần.
select order_id, user_id, order_date from orders order by order_date desc;

-- 9. Lấy 3 bản ghi đầu tiên trong bảng Order có order_status là 'Completed'.
select * from orders where order_status like 'Completed' limit 3 offset 0;

-- 10. Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name) từ bảng User, 
-- bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
select user_id, user_name from users limit 3 offset 2;






-- PHẦN 3: Truy vấn dữ liệu nâng cao
-- 11.  Hiển thị danh sách đơn hàng gồm: order_id, user_name (từ bảng User), order_date và total_price. Chỉ lấy những đơn hàng có order_status = 'Completed'.
select order_id, user_name, order_date, total_price from orders o 
join users u on o.user_id = u.user_id and order_status like 'Completed';

-- 12.  Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có).
-- Kết quả phải bao gồm cả những sản phẩm chưa từng được bán.
select p.product_id, p.product_name, od.order_id from product p 
left join order_detail od on p.product_id = od.product_id;

-- 13.  Tính tổng số đơn hàng theo từng (order_status). Kết quả hiển thị 2 cột: order_status và Total_Order.
select o.order_status, count(*) as total_order from order_detail od
join orders o on o.order_id = od.order_id group by order_status; 

-- 14.  Thống kê số lượng đơn hàng của mỗi người dùng. Hiển thị user_id và Count_Order. Chỉ hiện những người dùng có từ 2 đơn hàng trở lên.
select u.user_id, count(*) as count_order from orders o
join users u on u.user_id = o.user_id group by user_id having count(*) >= 2; 

-- 15.  Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) 
-- có total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.
select order_id, order_date, total_price from orders where total_price > (select avg(total_price) from orders);

-- 16.  Hiển thị user_name và user_phone của những người dùng đã từng mua sản phẩm có product_name là “Giày sneaker”.
select user_id, user_name, user_phone from users where user_id = (
select user_id from orders where order_id = 
(select o.order_id from orders o join order_detail od on od.order_id = o.order_id and od.product_id = 
(select product_id from product where product_name = 'Giày sneaker')));

-- 17.  Hiển thị thông tin tổng hợp gồm: order_id, user_name, product_name, quantity và unit_price.
select o.order_id, u.user_name, p.product_name, od.quantity, od.unit_price from order_detail od
join product p on od.product_id =  p.product_id 
join orders o on o.order_id = od.order_id
join users u on u.user_id = o.user_id;










