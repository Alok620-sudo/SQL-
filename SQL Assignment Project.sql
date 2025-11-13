create Database ECommerceDB;
use ECommerceDB;

## creating table in ECommerceDB

create Table Categories (
CategoryID INT Primary Key,
CategoryName varchar(50) Not Null Unique
);

## creating table products

create table Products (
ProductID INT primary key,
ProductName Varchar(100) Not null unique,
CategoryID INT,
Price Decimal(10,2) Not Null,
StockQuantity INT,
Foreign Key (CategoryID) References Categories(CategoryID)
);

## creating table customers

create table Customers (
 CustomerID INT PRIMARY KEY, 
 CustomerName VARCHAR(100) NOT NULL,
 Email VARCHAR(100) UNIQUE,
JoinDate DATE 
);

## creating table for orders

create table Orders (
OrderID INT PRIMARY KEY, 
CustomerID INT,
OrderDate DATE NOT NULL,
TotalAmount DECIMAL(10,2),
foreign key (CustomerID) references Customers(customerID)
); 

use ECommerceDB;

insert into Categories (CategoryID, CategoryName)
values
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

insert into Products (ProductID, ProductName, CategoryID, Price, StockQuantity)
values
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel ; The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

insert into Customers (CustomerID, CustomerName, Email, JoinDate)
values
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

insert into Orders (OrderID, CustomerID, OrderDate, TotalAmount)
values
(101, 1, '2023-04-26', 1245.50),
(102, 2, '2023-10-12', 99.99),
(103, 1, '2023-07-01', 145.00),
(104, 3, '2023-01-14', 150.00),
(105, 2, '2023-09-24', 120.00),
(106, 1, '2023-06-19', 20.00);

use ecommercedb;
show tables;
select * from categories;
select * from customers;
select * from products;
select * from orders;

### 7. Generate a report showing CustomerName, Email, and the 
### TotalNumberofOrders for each customer. Include customers who have not placed 
### any orders, in which case their TotalNumberofOrders should be 0. Order the results 
### by CustomerName.

select c.CustomerName, c.Email,
count(o.OrderID) as TotalNumberofOrders
from Customers c
Left join Orders o
on
c.CustomerID = o.CustomerID
group by c.customerID
order by c.CustomerID;

###  8. Retrieve Product Information with Category: Write a SQL query to 
### display the ProductName, Price, StockQuantity, and CategoryName for all 
### products. Order the results by CategoryName and then ProductName alphabetically.

select 
p.ProductName,
p.Price,
p.StockQuantity,
c.CategoryName
from Products p
join Categories c
on
p.CategoryID = c.CategoryID
order by
c.CategoryName,
p.ProductName;

### 9. Write a SQL query that uses a Common Table Expression (CTE) and a 
### Window Function (specifically ROW_NUMBER() or RANK()) to display the 
### CategoryName, ProductName, and Price for the top 2 most expensive products in 
### each CategoryName.

with ProductRank as (
select
c.CategoryName,
p.ProductName,
P.Price,
Row_Number() over (
Partition by c.CategoryName
order by p.Price Desc
) as RankPosition
from Products p
join Categories c
on
p.CategoryID = c.CategoryID
)

select ProductName, Price, CategoryName
from ProductRank
where Rankposition <= 2
order by
categoryName,
price Desc;

## 10. Solving Sakila based questions

## Identify the top 5 customers based on the total amount they’ve spent. Include customer 
## name, email, and total amount spent. 

use sakila;
select * from customer;
select * from payment;

select 
c.first_name,
c.last_name,
c.email,
sum(p.amount) as total_amount_spent
from customer c
join payment p
on
c.customer_id = p.customer_id
group by 
c.customer_id, c.first_name, c.last_name, c.email
order by
total_amount_spent Desc
limit 5;






