create database BookStoreDB;
use BookStoreDB;
create table Category(
category_id int primary key auto_increment not null,
category_name varchar(100) not null,
description varchar(255)
);
create table book(
book_id int primary key auto_increment not null,
title varchar(150) not null,
status int default 1,
publish_date date,
price decimal (12,2),
category_id int,
 foreign key(category_id) references Category(category_id)
);
create table BookOrder(
order_id int primary key auto_increment not null,
customer_name varchar(100) not null,
book_id int ,
foreign key(book_id) references Book(book_id) ON DELETE CASCADE,
order_date date DEFAULT(CURRENT_DATE),
delivery_date date
);
alter table book 
add author_name VARCHAR(100) NOT NULL;

alter table BookOrder
modify customer_name varchar(200);

alter table BookOrder
add constraint delivery_date check( delivery_date >= order_date);

insert into Category(category_id,category_name,description)
values(1,'IT & Tech', 'Sách lập trình'),
	(2, 'Business', 'Sách kinh doanh'),
    (3, 'Novel','Tiểu thuyết');
insert into book(book_id,title,status,publish_date,price,category_id,author_name)
values(1,'Clean' , 1, '2020-05-10' , 500000 ,1,' Robert C.Martin'),
(2, 'Đắc NhânTâm' ,0, '2018-08-20', 150000 ,2, 'Dale Carnrnegie'),
(3, 'JavaScript Nâng cao' ,1 , '2023-01-15' ,350000 ,1, 'KyKyle Simpson'),
(4, 'Nhà Giả Kim' ,0, '2015-11-25' ,120000, 3 ,'Paulo Coelho');

insert into BookOrder(order_id ,customer_name ,book_id ,order_date, delivery_date)
values(101,'Nguyen Hai Nam', 1, '2025-01-10' ,'2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05' ,'2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

update book 
set price = price +50000
where category_id =1 ;

set sql_safe_updates = 0;
update BookOrder
set delivery_date = '2025-12-31'
where delivery_date is null;

delete from BookOrder
where order_date < '2025-02-01';
