create database amazondb;
use amazondb;

create table users(
userid int auto_increment primary key,
name varchar(150),
email varchar(150),
registerdate  date);

create table products(
productid int auto_increment primary key,
productdescription varchar(150),
price float,
productcategory varchar(150),
productstock  int);

create table orders(
orderid int auto_increment primary key,
userid int,
orderdate date,
totalamount float,
foreign key (userid) references users(userid)); 

create table orderdetails(
orderdetailsid int auto_increment primary key,
orderid int,
productid int,
orderedquantity int,
foreign key (orderid)  references orders(orderid),
foreign key (productid) references products(productid));

insert into users (name,email,registerdate)
values
('Alice Johnson', 'alice.j@example.com', '2024-01-15'),
('Bob Smith', 'bob.s@example.com', '2024-02-01'),
('Charlie Brown', 'charlie.b@example.com', '2024-03-10'),
('Daisy Ridley', 'daisy.r@example.com', '2024-04-12');

insert into products(productdescription,price,productcategory,productstock)
values
('Echo Dot', 49.99, 'Electronics', 120),
('Kindle Paperwhite', 129.99, 'Books', 50),
('Fire Stick', 39.99, 'Electronics', 80),
('Yoga Mat', 19.99, 'Fitness', 200),
('Wireless Mouse', 24.99, 'Electronics', 150);

insert into orders(userid,orderdate,totalamount)
values
(1, '2024-05-01', 79.98),
(2, '2024-05-03', 129.99),
(1, '2024-05-04', 49.99),
(3, '2024-05-05', 24.99);

insert into orderdetails(orderid,productid,orderedquantity)
values
(1, 1, 2),
(2, 2, 1),
(3, 1, 1),
(4, 5, 1);

/*Problem 1:Rank products by price within each category
Business requirement: The Amazon business team wants to identify the most expensive products in each category*/

select productdescription,price,productcategory,
rank() over(partition by productcategory order by price desc) as product_rank
from products;

/*Problem 2: Rank products by stock quantity within each category
Business requirement: The inventory team wants to rank products based on available stock within each category*/

select productdescription,productcategory,productstock,
dense_rank() over(partition by productcategory order by productstock DESC) as productstock_rank
from products;


/* Problem 3: Calculate cumulative order amount for each customer
Business requirement: The finance team wants to track the cumulative spending of each customer based on their order dates*/

select 
	u.name,
    o.userid,
    o.orderdate,
    o.totalamount,
round(sum(o.totalamount) over(partition by o.userid order by o.orderdate),2) as customer_spend
from orders o
join users u
ON u.userid = o.userid;

/*Problem 4: Calculate average order amount for each customer
Business requirement: The management team wants to compare each customer's individual order amount against their average order amount*/

select 
	u.name,
    o.orderid,
    o.totalamount,
avg(o.totalamount) over(partition by o.userid ) as average_order_amount
from users u
join orders o
ON u.userid = o.userid;

/*Problem 5: Count total orders placed by each customer
Business requirement: The sales team wants to identify how many orders each customer has placed*/

select 
	u.name,
    o.orderid,
    o.orderdate,
    o.totalamount,
count(o.orderid) over(partition by u.name) as total_orders_placed
from users u
join orders o
on u.userid = o.userid;

/*Task 2 : Stored Procedures 
Problem 1: Generate complete product details
Business requirement: The inventory management team wants to retrieve all product details whenever required*/

use amazondb;
Delimiter $$
create	procedure get_product_details()
begin
	select 
		productdescription,
        price,
        productcategory,
        productstock
	FROM products;
end $$
Delimiter ;

CALL get_product_details();

/*Problem 2: Retrieve orders for a particular customer
Business requirement: The sales team wants to retrieve all orders placed by a specific customer using their User ID*/

Delimiter $$
create procedure get_customer_order_details(IN enter_userid INT)
begin
select
	u.name,
    o.orderid,
    o.orderdate,
    o.totalamount
from orders o
join users u
on o.userid = u.userid
where o.userid = enter_userid;
END $$
Delimiter ;

call get_customer_order_details(1)

/*Problem 3: Calculate total orders placed by a customer
Business requirement: The management team wants to know the total number of orders placed by a particular customer*/

Delimiter $$
create procedure get_customer_orderslist (IN enter_userid INT)
begin
select
	u.name,
    o.orderid,
    o.orderdate,
    o.totalamount,
count(o.orderid) over(partition by u.name) as totalorders
from orders o
join users u
ON o.userid = u.userid
where o.userid = enter_userid;
end $$
delimiter ;
call get_customer_orderslist(1)
















