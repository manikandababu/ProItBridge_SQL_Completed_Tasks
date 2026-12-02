create database sales_management;

use sales_management;

create table productlines(
productline int auto_increment primary key,
textdescription varchar(100),
htmldescription varchar(100),
image longblob);

create table products(
productcode int primary key,
productname varchar(50),
productline varchar(50),
productscale varchar(50),
productvendor varchar(50),
productdescription varchar(100),
quantityinstock int,
buyprice float,
MSRP float,
foreign key (productline) references productlines(productline));

create table customers(
customernumber int auto_increment primary key,
customername varchar(20),
contactlastname varchar(20),
contactfirstname varchar(20),
phone int,
addressline1 varchar(100),
addressline2 varchar(100),
city varchar(10),
state varchar(10),
postalcode int,
country varchar(10),
salesrepemployeenumber int,
creditlimit float);

create table orders(
ordernumber int primary key,
orderdate date,
requireddate date,
shippeddate date,
status varchar(20),
comments varchar(100),
customernumber int,
foreign key(customernumber) references customers(customernumber));

create table orderdetails(
ordernumber int,
productcode varchar(20),
quantityordered int,
priceeach float,
orderlinenumber int,
foreign key(ordernumber) references orders(ordernumber),
foreign key(productcode) references products(productcode));

create table payments(
customernumber int,
checknumber int,
paymentdate date,
amount float,
foreign key(customernumber) references customers(customernumber));


create table employees(
employeenumber int,
lastname varchar(20),
firstname varchar(20),
extension int,
email varchar(20),
officecode int,
reportsto varchar(20),
jobtitle varchar(20));

create table offices(
officecode int auto_increment primary key,
city varchar(10),
phone varchar(20),
addressline1 varchar(100),
addressline2 varchar(100),
state varchar(10),
country varchar(10),
postalcode int,
territory varchar(20));


insert into offices(city,phone,addressline1,addressline2,state,country,postalcode,territory)
values
('Chennai', '+91-44-12345678', 'T Nagar', NULL, 'Tamil Nadu', 'India', '600017', 'APAC'),
('Bangalore', '+91-80-87654321', 'MG Road', NULL, 'Karnataka', 'India', '560001', 'APAC'),
('Chennai', '+91-44-12345678', 'T Nagar', NULL, 'Tamil Nadu', 'India', '600017', 'APAC'),
('Bangalore', '+91-80-87654321', 'MG Road', NULL, 'Karnataka', 'India', '560001', 'APAC'),
('Mumbai', '+91-22-45678901', 'Andheri East', 'MIDC Road', 'Kerala', 'India', '400069', 'APAC'),
('Delhi', '+91-11-23456789', 'Connaught Place', NULL, 'Delhi', 'India', '110001', 'APAC'),
('Hyderabad', '+91-40-34567890', 'Banjara Hills', 'Road No 12', 'Telangana', 'India', '500034', 'APAC'),
('Kochi', '+91-484-4567890', 'MG Road', NULL, 'Kerala', 'India', '682016', 'APAC'),
('Coimbatore', '+91-422-5678901', 'RS Puram', 'DB Road', 'Tamil Nadu', 'India', '641002', 'APAC'),
('Pune', '+91-20-67890123', 'Shivaji Nagar', NULL, 'Kerela', 'India', '411005', 'APAC'),
('Kolkata', '+91-33-78901234', 'Park Street', 'Camac Street', 'Bengal', 'India', '700016', 'APAC'),
('Ahmedabad', '+91-79-89012345', 'Navrangpura', NULL, 'Gujarat', 'India', '380009', 'APAC');

insert into employees(employeenumber,lastname,firstname,extension,email,officecode,reportsto,jobtitle)
values
(1002, 'Kumar', 'Arun', 'x101', 'arun.kumar@classic.com', '1', NULL, 'Sales Manager'),
(1056, 'Ravi', 'Suresh', 'x102', 'suresh.ravi@classic.com', '1', 1002, 'Sales Rep'),
(1076, 'Sharma', 'Neha', 'x103', 'neha.sharma@classic.com', '2', 1002, 'Sales Rep'),
(1002, 'Kumar', 'Arun', 'x101', 'arun.kumar@classic.com', '1', NULL, 'Sales Manager'),
(1056, 'Ravi', 'Suresh', 'x102', 'suresh.ravi@classic.com', '1', 1002, 'Sales Rep'),
(1076, 'Sharma', 'Neha', 'x103', 'neha.sharma@classic.com', '2', 1002, 'Sales Rep'),
(1088, 'Krishnan', 'Vijay', 'x104', 'vijay.krishnan@classic.com', '1', 1002, 'Sales Rep'),
(1102, 'Patel', 'Rahul', 'x105', 'rahul.patel@classic.com', '2', 1002, 'Sales Rep'),
(1120, 'Reddy', 'Priya', 'x106', 'priya.reddy@classic.com', '3', 1002, 'Sales Rep'),
(1145, 'Singh', 'Amit', 'x107', 'amit.singh@classic.com', '1', 1002, 'Sales Rep'),
(1168, 'Nair', 'Anjali', 'x108', 'anjali.nair@classic.com', '2', 1002, 'Sales Rep'),
(1185, 'Iyer', 'Karthik', 'x109', 'karthik.iyer@classic.com', '3', 1002, 'Sales Rep'),
(1200, 'Das', 'Sneha', 'x110', 'sneha.das@classic.com', '1', 1002, 'Sales Rep');

insert into customers(customernumber,customername,contactlastname,contactfirstname,phone,addressline1,addressline2,city,state,postalcode,country,salesrepemployeenumber,creditlimit)
values
(2003, 'Global Textiles', 'Kumar', 'Rajesh', '+91-9988776655', 'T Nagar', 'Pondy Bazaar', 'Chennai', 'Tamil Nadu', '600017', 'India', 1088, 175000),
(2004, 'Metro Distributors', 'Sharma', 'Priya', '+91-9876501234', 'Andheri East', NULL, 'Mumbai', 'Kerela', '400069', 'India', 1102, 250000),
(2005, 'Prime Solutions', 'Reddy', 'Kiran', '+91-9876543211', 'Banjara Hills', 'Road No 12', 'Hyderabad', 'Telangana', '500034', 'India', 1120, 180000),
(2006, 'Sunrise Enterprises', 'Nair', 'Anil', '+91-9876543212', 'MG Road', NULL, 'Kochi', 'Kerala', '682016', 'India', 1145, 125000),
(2007, 'Fashion Hub', 'Iyer', 'Meena', '+91-9876543213', 'RS Puram', 'DB Road', 'Coimbatore', 'Tamil Nadu', '641002', 'India', 1168, 220000),
(2008, 'Techno World', 'Singh', 'Rahul', '+91-9876543214', 'Connaught Place', NULL, 'Delhi', 'Delhi', '110001', 'India', 1185, 300000),
(2009, 'Eastern Exports', 'Das', 'Suman', '+91-9876543215', 'Park Street', 'Camac Street', 'Kolkata', 'Bengal', '700016', 'India', 1200, 275000),
(2010, 'Royal Agencies', 'Joshi', 'Neha', '+91-9876543216', 'Navrangpura', NULL, 'Ahmedabad', 'Gujarat', '380009', 'India', 1056, 160000);

insert into productlines(productline,textdescription,htmldescription,image)
values
('Vintage Cars', 'Collection of vintage and antique automobiles', NULL, NULL),
('Trucks and Buses', 'Commercial trucks, buses and heavy transport vehicles', NULL, NULL),
('Ships', 'Collection of passenger ships, cargo ships and naval vessels', NULL, NULL),
('Aircraft', 'Commercial aircraft, military planes and aviation models', NULL, NULL),
('Trains', 'Classic locomotives, passenger trains and railway models', NULL, NULL),
('Bicycles', 'Sports bicycles, mountain bikes and racing cycles', NULL, NULL),
('Scooters', 'Classic scooters and modern two-wheeler models', NULL, NULL),
('Construction Equipment', 'Heavy machinery and construction equipment models', NULL, NULL),
('Agricultural Machinery', 'Tractors, harvesters and agricultural equipment', NULL, NULL),
('Military Vehicles', 'Military tanks, armoured vehicles and defence models', NULL, NULL);

insert into products(productcode,productname,productline,productscale,productvendor,productdescription,quantityinstock,buyprice,MSRP)
values
('S18_1001', 'Vintage Mercedes Benz', 'Vintage Cars', '1:18', 'Classic Diecast','Vintage Mercedes Benz collectible model', 120, 3500, 4800),
('S18_1002', 'Volvo Heavy Truck', 'Trucks and Buses', '1:18', 'Autoart Studio','Detailed Volvo heavy duty truck model', 80, 5200, 7200),
('S18_1003', 'Titanic Passenger Ship', 'Ships', '1:700', 'Ocean Models','Classic Titanic passenger ship miniature', 65, 2800, 3900),
('S18_1004', 'Boeing 747 Aircraft', 'Aircraft', '1:200', 'Aviation Models','Commercial Boeing 747 aircraft collectible', 90, 4200, 5800),
('S18_1005', 'Steam Locomotive', 'Trains', '1:87', 'Railway Collectibles','Vintage steam powered locomotive model', 75, 3100, 4500),
('S18_1006', 'Mountain Bike Pro', 'Bicycles', '1:10', 'Sports Diecast','Professional mountain bicycle miniature', 150, 1800, 2600),
('S18_1007', 'Classic Vespa Scooter', 'Scooters', '1:12', 'Min Lin Diecast','Vintage Vespa scooter collectible model', 110, 2200, 3200),
('S18_1008', 'Excavator Machine', 'Construction', '1:50', 'Heavy Models','Hydraulic excavator construction machinery model', 55, 6500, 8900),
('S18_1009', 'Farm Tractor', 'Agricultural', '1:32', 'Green Field Models','Agricultural tractor collectible miniature', 100, 3800, 5200),
('S18_1010', 'Military Tank', 'Militvehicals', '1:35', 'Defence Collectibles','Armoured military tank scale model', 45, 4800, 6800);

insert into orders(ordernumber,orderdate,requireddate,shippeddate,status,comments,customernumber)
values
(30003, '2026-01-15', '2026-01-22', '2026-01-20', 'Shipped', 'Delivered successfully', 2003),
(30004, '2026-01-18', '2026-01-25', NULL, 'In Process', NULL, 2004),
(30005, '2026-01-20', '2026-01-28', '2026-01-26', 'Shipped', 'Customer confirmed delivery', 2005),
(30006, '2026-01-22', '2026-01-30', NULL, 'On Hold', 'Awaiting customer payment', 2006),
(30007, '2026-01-25', '2026-02-02', '2026-01-31', 'Shipped', 'Delivered before required date', 2007),
(30008, '2026-01-28', '2026-02-05', NULL, 'In Process', 'Goods packed and ready', 2008),
(30009, '2026-02-01', '2026-02-10', '2026-02-08', 'Shipped', 'Order delivered successfully', 2009),
(30010, '2026-02-04', '2026-02-12', NULL, 'On Hold', 'Pending stock availability', 2010),
(30011, '2026-02-07', '2026-02-15', '2026-02-13', 'Shipped', 'Customer acknowledged receipt', 2003),
(30012, '2026-02-10', '2026-02-18', NULL, 'In Process', NULL, 2005);

insert into payments(customernumber,checknumber,paymentdate,amount)
values
(2001, 'CHK1003', '2026-01-18', 25000),
(2002, 'CHK1004', '2026-01-20', 35000),
(2001, 'CHK1005', '2026-01-22', 18000),
(2002, 'CHK1006', '2026-01-25', 42000),
(2003, 'CHK1007', '2026-01-28', 30000),
(2003, 'CHK1008', '2026-02-01', 22000),
(2003, 'CHK1009', '2026-02-05', 50000),
(2004, 'CHK1010', '2026-02-08', 27500),
(2004, 'CHK1011', '2026-02-12', 15000),
(2004, 'CHK1012', '2026-02-15', 38000);

/* Task 1 – Aggregate Functions:
Problem 1: Total Employee Strength
The HR Manager wants to know the total number of employees working in the organisation to evaluate workforce strength.
Table: employees
Requirement: Calculate the total number of employees.
Expected SQL function: COUNT()
*/

select count(employeenumber) as Total_Employees
from employees;

/* Problem 2: Total Inventory Valuation
The Inventory Manager wants to calculate the total purchase value of all products currently available in stock to understand the company's inventory investment.
Table: products
Requirement: Calculate the total inventory purchase value using quantity in stock multiplied by buy price.
Expected SQL functions: SUM()
*/

select sum(quantityinstock*buyprice) as total_inventoryvalue
from products;

SELECT
    productname,
    quantityinstock,
    buyprice,
    (quantityinstock * buyprice) AS Inventory_Value
FROM products;

/*Problem 3: Average Customer Credit Limit
The Finance Manager wants to understand the average credit facility provided to customers to evaluate the company's overall credit exposure.
Table: customers
Requirement: Calculate the average credit limit provided to customers.
Expected SQL function: AVG()
*/

select avg(creditlimit) as avg_customercredit
from customers;

/* Task 2 – Aggregate Functions with WHERE
3 Problem Statements
Problem 4: High-Value Product Analysis
The Purchase Manager wants to identify the highest purchase price among products belonging to the 'Vintage Cars' product category to evaluate procurement costs.
Table: products
Requirement: Find the highest buy price for products belonging to Vintage Cars.
Condition: Productline = 'Vintage Cars'.
Expected SQL functions: MAX(), WHERE.
*/

select max(buyprice) as high_purchaseprice, productline
from products
where productline = 'Vintage Cars';

/*Problem 5: Total Payments Received During February
The Finance Manager wants to calculate the total payments received during February 2026 to monitor monthly cash collections.
Table: payments
Requirement: Calculate the total payment amount received during February 2026.
Condition: Payment date should fall between 1 February 2026 and 28 February 2026.
Expected SQL functions: SUM(), WHERE, BETWEEN.
*/

select sum(amount) as cash_collected
from payments
where paymentdate between '2026-02-01' and '2026-02-15';

/* Problem 6: Pending Order Count
The Sales Manager wants to know how many orders are currently in the 'In Process' status to monitor the pending order workload.
Table: orders
Requirement: Calculate the total number of orders currently in process.
Condition: Status = 'In Process'.
Expected SQL functions: COUNT(), WHERE.
*/


select count(ordernumber) as open_orders
from orders
where status = 'In Process';

/*Task 3 – Aggregate Functions with GROUP BY
3 Problem Statements
Problem 7: Customer-wise Payment Analysis
The Finance Manager wants to analyse how much payment has been received from each customer to identify major contributors to company cash collections.
Table: payments
Requirement: Display customer number and total payment amount received from each customer.
Expected SQL functions: SUM(), GROUP BY.
*/

select customernumber, sum(amount) as customer_paid
from payments
group by customernumber
order by customer_paid desc;

/*Problem 8: Product Category-wise Inventory Analysis
The Inventory Manager wants to evaluate stock availability across different product categories to identify which categories hold the highest inventory quantity.
Table: products
Requirement: Display each product line and its total quantity in stock.
Expected SQL functions: SUM(), GROUP BY.
*/

select productline,sum(quantityinstock) as stockqty
from products
group by productline
order by stockqty desc;

/*Problem 9: Order Status-wise Business Analysis
The Sales Manager wants to understand the distribution of customer orders across different order statuses to monitor delivery and processing performance.
Table: orders
Requirement: Display each order status and the total number of orders under that status.
Expected SQL functions: COUNT(), GROUP BY.
*/












