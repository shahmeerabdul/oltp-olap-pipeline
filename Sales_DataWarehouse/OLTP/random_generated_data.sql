INSERT INTO Customers(CustomerName, City)
SELECT
    'Customer ' || gs,
    (ARRAY['Karachi','Lahore','Islamabad','Peshawar','Quetta'])[floor(random()*5+1)]
FROM generate_series(1,1000) AS gs;

INSERT INTO Products(ProductName, Category, Price)
SELECT
    'Product ' || gs,
    (ARRAY['Electronics','Clothing','Books','Home','Sports'])[floor(random()*5+1)],
    round((random()*100000)::numeric,2)
FROM generate_series(1,100) AS gs;

INSERT INTO Orders(CustomerID, OrderDate)
SELECT
    floor(random()*1000 + 1)::INT,
    CURRENT_DATE - floor(random()*365)::INT
FROM generate_series(1,5000);

INSERT INTO OrderDetails(OrderID, ProductID, Quantity)
SELECT
    floor(random()*5000 + 1)::INT,
    floor(random()*100 + 1)::INT,
    floor(random()*5 + 1)::INT
FROM generate_series(1,10000);
