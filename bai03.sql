create database Bai03_ss06;
use Bai03_ss06;

insert into customers (customer_id, full_name, city) values
(1, 'Nguyen Van An', 'Ha Noi'),
(2, 'Tran Thi Binh', 'Hai Phong'),
(3, 'Le Van Cuong', 'Da Nang'),
(4, 'Pham Thi Dao', 'Ha Noi'),
(5, 'Hoang Van Em', 'HCM');

insert into orders (order_id, customer_id, order_date, status, total_amount) values
(101, 1, '2024-01-10', 'completed', 3000000),
(102, 1, '2024-01-15', 'pending',   2500000),
(103, 2, '2024-02-01', 'completed', 5000000),
(104, 3, '2024-02-05', 'cancelled', 1500000),
(105, 3, '2024-02-10', 'completed', 7000000);

select order_date, sum(total_amount) as total_revenue
from orders
group by order_date;

select order_date, count(order_id) as total_orders
from orders
group by order_date;

select order_date, sum(total_amount) as total_revenue
from orders
group by order_date
having sum(total_amount) > 10000000;