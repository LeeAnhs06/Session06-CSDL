create database Bai05_ss06;
use Bai05_ss06;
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

insert into products (product_id, product_name, price) values
(1, 'Ban phim', 500000),
(2, 'Chuot', 300000),
(3, 'Tai nghe', 700000),
(4, 'Man hinh', 3000000),
(5, 'Laptop', 15000000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 3),
(101, 2, 2),
(102, 3, 4),
(103, 4, 2),
(104, 5, 1),
(105, 5, 2);

select c.full_name,
       count(o.order_id) as total_orders,
       sum(o.total_amount) as total_spent,
       avg(o.total_amount) as avg_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 3
   and sum(o.total_amount) > 10000000
order by total_spent desc;
