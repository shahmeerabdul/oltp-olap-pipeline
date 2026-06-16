CREATE TABLE warehouse.DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE warehouse.DimProduct (
    ProductKey INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50)
);

CREATE TABLE warehouse.DimDate (
    DateKey DATE PRIMARY KEY,
    Month INT,
    Year INT
);


