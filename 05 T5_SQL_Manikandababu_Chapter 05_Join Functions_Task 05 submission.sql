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

/* 1. INNER JOIN – Matching records from both tables*/
/* Question 1: Display all customers (user names) along with their order IDs and order dates*/

select 
	users.name,
    orders.orderid,
    orders.orderdate
from users
inner join orders
	on users.userid = orders.userid;
    
/* Question 02:
Display all order IDs along with product names, product prices and ordered quantities*/

select 
	orderdetails.orderid,
    products.productdescription,
    products.price,
    orderdetails.orderedquantity
    
from orderdetails
inner join	products
	on orderdetails.productid = products.productid;
    
/*Left Inner join
Question 01: Display all registered users along with their order details. 
Include users who have never placed an order.*/

select 
	users.name,
    orders.orderid,
    orders.orderdate,
    orders.totalamount
from users
left join orders
	on users.userid = orders.userid;

/* question 02:
Display all products along with their ordered quantities. Include products that have never been ordered*/

select
	products.productdescription,
    products.productcategory,
    orderdetails.orderedquantity
from products
left join orderdetails
	on products.productid = orderdetails.productid;

/* RIGHT JOIN – All records from the right table
1.Question 01:
Display all orders along with the corresponding customer names. Include every order even if customer details are unavailable*/

select 
	orders.orderid,
    orders.orderdate,
    orders.totalamount,
    users.name,
    users.email
from users
right join orders
	on users.userid = orders.userid;

/*Question 02: 
Display all order details along with product descriptions and prices. Include every order detail 
even if a matching product is unavailabl*/

select
	products.productdescription,
    products.price,
    orderdetails.orderdetailsid
from orderdetails
right join products
	on orderdetails.productid = products.productid;

/* 4. FULL OUTER JOIN – All matching and non-matching records:
Question 01: Display all users and their orders, including users without orders 
and orders without matching users*/

select
	users.name,
    orders.orderid,
    orders.orderdate,
    orders.totalamount
from users
full join orders
		on users.userid = orders.userid;

SELECT
    users.name,
    orders.orderid,
    orders.orderdate,
    orders.totalamount
FROM users
LEFT JOIN orders
    ON users.userid = orders.userid

UNION

SELECT
    users.name,
    orders.orderid,
    orders.orderdate,
    orders.totalamount
FROM users
RIGHT JOIN orders
    ON users.userid = orders.userid;
    
    /*CROSS JOIN – Cartesian product:
    Question 01: 
    Generate all possible combinations of users and products.*/
    
    select
		users.name,
        products.productdescription
	from users
    cross join products;


/*SELF JOIN – Joining a table with itself 
Question 01:
Identify pairs of different products belonging to the same product category*/

SELECT
    A.productdescription AS Product_1,
    B.productdescription AS Product_2,
    A.productcategory
FROM products A
INNER JOIN products B
ON A.productcategory = B.productcategory
AND A.productid < B.productid;
















