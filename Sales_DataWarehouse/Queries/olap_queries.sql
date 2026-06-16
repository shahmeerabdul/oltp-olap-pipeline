--total revenue
SELECT
    SUM(SalesAmount) AS TotalRevenue
FROM warehouse.FactSales;

--revenue by year
SELECT
    d.Year,
    SUM(f.SalesAmount) AS Revenue
FROM warehouse.FactSales f
JOIN warehouse.DimDate d
ON f.DateKey = d.DateKey
GROUP BY d.Year
ORDER BY d.Year;

--revenue by month
SELECT
    d.Month,
    SUM(f.SalesAmount) AS Revenue
FROM warehouse.FactSales f
JOIN warehouse.DimDate d
ON f.DateKey = d.DateKey
GROUP BY d.Month
ORDER BY d.Month;

--top 10 products
SELECT
    p.ProductName,
    SUM(f.QuantitySold) AS TotalSold
FROM warehouse.FactSales f
JOIN warehouse.DimProduct p
ON f.ProductKey = p.ProductKey
GROUP BY p.ProductName
ORDER BY TotalSold DESC
LIMIT 10;

--sales by category
SELECT
    p.Category,
    SUM(f.SalesAmount) AS Revenue
FROM warehouse.FactSales f
JOIN warehouse.DimProduct p
ON f.ProductKey = p.ProductKey
GROUP BY p.Category
ORDER BY Revenue DESC;

--top customers
SELECT
    c.CustomerName,
    SUM(f.SalesAmount) AS TotalSpent
FROM warehouse.FactSales f
JOIN warehouse.DimCustomer c
ON f.CustomerKey = c.CustomerKey
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 10;

--sales by city
SELECT
    c.City,
    SUM(f.SalesAmount) AS Revenue
FROM warehouse.FactSales f
JOIN warehouse.DimCustomer c
ON f.CustomerKey = c.CustomerKey
GROUP BY c.City
ORDER BY Revenue DESC;

