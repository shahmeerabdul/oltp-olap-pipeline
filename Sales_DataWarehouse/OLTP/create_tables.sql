create table customers(
CustomerID serial primary key,
CustomerName varchar(255),
City varchar(255)
);

create table products(
ProductID serial primary key,
ProductName varchar(255),
Category varchar(255),
Price numeric(10,2)
);

CREATE TABLE Orders (
OrderID SERIAL PRIMARY KEY,
CustomerID INT REFERENCES Customers(CustomerID),
OrderDate DATE
);

CREATE TABLE OrderDetails (
OrderDetailID SERIAL PRIMARY KEY,
OrderID INT REFERENCES Orders(OrderID),
PoductID INT REFERENCES Products(ProductID),
Quantity INT
);