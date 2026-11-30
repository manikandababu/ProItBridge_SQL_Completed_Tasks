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

alter table offices
modify phone varchar(20);

describe offices;

insert into offices(city,phone,addressline1,addressline2,state,country,postalcode,territory)
values
('Chennai', '+91-44-12345678', 'T Nagar', NULL, 'Tamil Nadu', 'India', '600017', 'APAC'),
('Bangalore', '+91-80-87654321', 'MG Road', NULL, 'Karnataka', 'India', '560001', 'APAC');


insert into employees(employeenumber,lastname,firstname,extension,email,officecode,reportsto,jobtitle)
values
(1002, 'Kumar', 'Arun', 'x101', 'arun.kumar@classic.com', '1', NULL, 'Sales Manager'),
(1056, 'Ravi', 'Suresh', 'x102', 'suresh.ravi@classic.com', '1', 1002, 'Sales Rep'),
(1076, 'Sharma', 'Neha', 'x103', 'neha.sharma@classic.com', '2', 1002, 'Sales Rep');

alter table employees
modify extension varchar(10);

alter table employees
modify email varchar(50);

insert into customers(customernumber,customername,contactlastname,contactfirstname,phone,addressline1,addressline2,city,state,postalcode,country,salesrepemployeenumber,creditlimit)
values
(2001, 'ABC Traders', 'Rao', 'Vikram', '+91-9876543210','Anna Nagar', NULL, 'Chennai', 'Tamil Nadu', '600040', 'India', 1056, 150000),
(2002, 'XYZ Electronics', 'Patel', 'Amit', '+91-9123456789', 'Indiranagar', NULL, 'Bangalore', 'Karnataka', '560038', 'India', 1076, 200000);

alter table customers
modify phone varchar(20);

describe customers;


insert into productlines(productline,textdescription,htmldescription,image)
values
('Classic Cars', 'Vintage and classic model cars', NULL, NULL),
('Motorcycles', 'Racing and sports bikes', NULL, NULL);

alter table products
modify productline varchar(20);

show create table products;
ALTER TABLE products
DROP FOREIGN KEY products_ibfk_1;

describe products;

alter table productlines
modify productline varchar(50);

describe productlines;

insert into products(productcode,productname,productline,productscale,productvendor,productdescription,quantityinstock,buyprice,MSRP)
values
('S10_1678', '1969 Harley Davidson', 'Motorcycles', '1:10','Min Lin Diecast','Classic Harley Davidson bike model', 100, 4800, 6500),
('S12_1099', '1968 Ford Mustang', 'Classic Cars', '1:12','Autoart Studio', 'Classic Ford Mustang model', 50, 9500, 12000);

alter table products
modify productcode varchar(20);

show create table orderdetails;

alter table orderdetails
drop foreign key orderdetails_ibfk_2;

describe orderdetails;

alter table products
modify productcode varchar(20);

insert into orders(ordernumber,orderdate,requireddate,shippeddate,status,comments,customernumber)
values
(30001, '2026-01-10', '2026-01-15', '2026-01-13', 'Shipped', 'Delivered on time', 2001),
(30002, '2026-01-12', '2026-01-18', NULL, 'In Process', NULL, 2002);

insert into orderdetails
values
(30001, 'S10_1678', 2, 6500, 1),
(30002, 'S12_1099', 1, 12000, 1);

describe orderdetails;

insert into payments(customernumber,checknumber,paymentdate,amount)
values
(2001, 'CHK1001', '2026-01-16', 13000),
(2002, 'CHK1002', '2026-01-17', 12000);

alter table payments
modify checknumber varchar(20);

describe payments;




select * from offices;
select * from employees;
select * from customers;
select * from productlines;
select * from products;
select * from orders;
select * from orderdetails;
select * from payments;



