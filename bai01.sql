create database Bai01_ss06;
use Bai01_ss06;

insert into customers (customer_id, full_name, city) 
values
(1, 'Nguyen Van An', 'Ha Noi'),
(2, 'Tran Thi Binh', 'Hai Phong'),
(3, 'Le Van Cuong', 'Da Nang'),
(4, 'Pham Thi Dao', 'Ha Noi'),
(5, 'Hoang Van Em', 'HCM');

insert into orders (order_id, customer_id, order_date, status) 
values
(101, 1, '2024-01-10', 'completed'),
(102, 1, '2024-01-15', 'pending'),
(103, 2, '2024-02-01', 'completed'),
(104, 3, '2024-02-05', 'cancelled'),
(105, 3, '2024-02-10', 'completed');
select o.order_id, o.order_date, o.status, c.full_name
from orders o
join customers c on o.customer_id = c.customer_id;

select c.full_name, count(o.order_id) as total_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select c.full_name, count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;
