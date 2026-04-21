/*
Chỉ có thể sử dụng group by để gộp khi cột phải chứa hàm tổ hợp
chỉ phần tên của group by thì không cần -> có thể thêm cột room_name trong group by
*/
create database ss6bai2;
use ss6bai2;
create table hotels(
id int primary key auto_increment,
name varchar(50) not null
);
create table rooms(
hotel_id int,
foreign key(hotel_id) references hotels(id),
room_name varchar(50) not null,
price_per_night decimal(10,2) not null
);
INSERT INTO hotels (name) VALUES 
('Grand Plaza'), 
('Ocean View'), 
('City Center');
INSERT INTO rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard', 100.00),
(1, 'Deluxe', 200.00),
(1, 'Suite', 350.00),
(1, 'Single', 80.00),
(2, 'Standard', 120.00),
(2, 'Deluxe', 250.00),
(2, 'Single', 95.00),
(3, 'Standard', 90.00),
(3, 'Deluxe', 180.00),
(3, 'Suite', 400.00);
select r.hotel_id,r.room_name,min(r.price_per_night) as price_each_night
from rooms as r inner join hotels as h
on r.hotel_id = h.id
group by r.hotel_id,r.room_name;
