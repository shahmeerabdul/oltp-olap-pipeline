INSERT INTO warehouse.DimCustomer
SELECT
    CustomerID,
    CustomerName,
    City
FROM Customers;

INSERT INTO warehouse.DimProduct
SELECT
    ProductID,
    ProductName,
    Category
FROM Products;

INSERT INTO warehouse.DimDate
SELECT DISTINCT
    OrderDate,
    EXTRACT(MONTH FROM OrderDate),
    EXTRACT(YEAR FROM OrderDate)
FROM Orders;

INSERT INTO warehouse.FactSales
SELECT
    o.OrderDate,
    o.CustomerID,
    od.ProductID,
    od.Quantity,
    od.Quantity * p.Price
FROM Orders o
JOIN OrderDetails od
    ON o.OrderID = od.OrderID
JOIN Products p
    ON od.ProductID = p.ProductID;


