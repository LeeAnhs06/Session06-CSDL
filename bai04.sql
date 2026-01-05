create database Bai04_ss06;
use Bai04_ss06;

create table products (
    product_id int primary key,
    product_name varchar(255),
    price decimal(10,2)
);

create table order_items (
    order_id int,
    product_id int,
    quantity int,
    foreign key (product_id) references products(product_id)
);

insert into products (product_id, product_name, price) 
values
(1, 'Ban phim', 500000),
(2, 'Chuot', 300000),
(3, 'Tai nghe', 700000),
(4, 'Man hinh', 3000000),
(5, 'Laptop', 15000000);

insert into order_items (order_id, product_id, quantity) 
values
(101, 1, 3),
(101, 2, 2),
(102, 3, 4),
(103, 4, 2),
(104, 5, 1),
(105, 5, 2);

select p.product_name, sum(oi.quantity) as total_sold
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select p.product_name,
       sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select p.product_name,
       sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity * p.price) > 5000000;
