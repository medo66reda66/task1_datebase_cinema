CREATE DATABASE TASK1



--1.	Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE TABLE employees1(
id int,
salary decimal(8,2)
)

--2.	Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE employees1
ADD Department varchar(50)

--3.	Remove the "Salary" column from the "Employees" table.
ALTER TABLE employees1
DROP COLUMN salary 

--4.	Rename the "Department" column in the "Employees" table to "DeptName".
EXECUTE sp_rename 'employees1.Department' , 'DeptName' , 'column'

--5.	Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
create table Projects1(
project_id int,
project_name varchar(20)
)

--6.	Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE employees1
ADD constraint employees_id primary key (id)

--7.	Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE employees1
ADD constraint employees_name unique (DeptName)

--8.	Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE Customers1(
customerID int primary key ,
fristname varchar(20),
lastname varchar(20),
Email varchar(20),
Status varchar(20)
)

--9.	Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
alter table Customers1
ADD constraint customers_fl unique (fristname,lastname)

--10.	Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Sales.Orders(
OrderID int primary key,
CustomerID int references Customers1(customerID),
OrderDate datetime2,
TotalAmount decimal(8,2) check (TotalAmount>0)
)

--12.	Create a schema named "Sales" and move the "Orders" table into this schema
CREATE SCHEMA Sales
GO
use TASK1
go
--13.	Rename the "Orders" table to "SalesOrders
EXECUTE SP_RENAME 'Sales.Orders','SalesOrders'
