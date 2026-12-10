-- Sales Reports Demo - business report queries
-- Target: Microsoft SQL Server (T-SQL). Run setup.sql first.

-- 1) Revenue per customer (customers with no orders show 0)
SELECT  c.CustomerID,
        c.FirstName + N' ' + c.LastName              AS Customer,
        COUNT(DISTINCT o.OrderID)                    AS OrderCount,
        COALESCE(SUM(oi.Quantity * oi.UnitPrice), 0) AS Revenue
FROM    dbo.Customers c
LEFT JOIN dbo.Orders     o  ON o.CustomerID = c.CustomerID
LEFT JOIN dbo.OrderItems oi ON oi.OrderID   = o.OrderID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY Revenue DESC;

-- 2) Revenue and units sold per category
SELECT  p.Category,
        SUM(oi.Quantity)                AS UnitsSold,
        SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM    dbo.OrderItems oi
JOIN    dbo.Products   p ON p.ProductID = oi.ProductID
GROUP BY p.Category
ORDER BY Revenue DESC;

-- 3) Products that have never been ordered
SELECT  p.ProductID, p.ProductName, p.Category
FROM    dbo.Products p
WHERE   NOT EXISTS (SELECT 1 FROM dbo.OrderItems oi WHERE oi.ProductID = p.ProductID);

-- 4) Customers who signed up but never ordered
SELECT  c.CustomerID, c.FirstName, c.LastName, c.City
FROM    dbo.Customers c
WHERE   NOT EXISTS (SELECT 1 FROM dbo.Orders o WHERE o.CustomerID = c.CustomerID);

-- 5) Monthly revenue with a running total
WITH Monthly AS (
    SELECT  DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1) AS MonthStart,
            SUM(oi.Quantity * oi.UnitPrice)                         AS Revenue
    FROM    dbo.Orders o
    JOIN    dbo.OrderItems oi ON oi.OrderID = o.OrderID
    GROUP BY DATEFROMPARTS(YEAR(o.OrderDate), MONTH(o.OrderDate), 1)
)
SELECT  MonthStart,
        Revenue,
        SUM(Revenue) OVER (ORDER BY MonthStart ROWS UNBOUNDED PRECEDING) AS RunningTotal
FROM    Monthly
ORDER BY MonthStart;

-- 6) Best-selling product in each category (by revenue)
WITH ProductSales AS (
    SELECT  p.Category,
            p.ProductName,
            SUM(oi.Quantity * oi.UnitPrice) AS Revenue,
            RANK() OVER (PARTITION BY p.Category
                         ORDER BY SUM(oi.Quantity * oi.UnitPrice) DESC) AS RankInCategory
    FROM    dbo.OrderItems oi
    JOIN    dbo.Products   p ON p.ProductID = oi.ProductID
    GROUP BY p.Category, p.ProductName
)
SELECT  Category, ProductName, Revenue
FROM    ProductSales
WHERE   RankInCategory = 1
ORDER BY Revenue DESC;

-- 7) Average order value
WITH OrderTotals AS (
    SELECT  OrderID, SUM(Quantity * UnitPrice) AS OrderTotal
    FROM    dbo.OrderItems
    GROUP BY OrderID
)
SELECT  COUNT(*)                         AS Orders,
        CAST(AVG(OrderTotal) AS DECIMAL(10,2)) AS AvgOrderValue
FROM    OrderTotals;

-- 8) Repeat customers (more than one order)
SELECT  c.CustomerID,
        c.FirstName + N' ' + c.LastName AS Customer,
        COUNT(*)                        AS OrderCount
FROM    dbo.Customers c
JOIN    dbo.Orders    o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
HAVING  COUNT(*) > 1
ORDER BY OrderCount DESC;

-- 9) Revenue by city
SELECT  c.City,
        COUNT(DISTINCT c.CustomerID)    AS Customers,
        SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM    dbo.Customers  c
JOIN    dbo.Orders     o  ON o.CustomerID = c.CustomerID
JOIN    dbo.OrderItems oi ON oi.OrderID   = o.OrderID
GROUP BY c.City
ORDER BY Revenue DESC;

-- 10) Each customer's first and most recent order
SELECT  c.FirstName + N' ' + c.LastName AS Customer,
        MIN(o.OrderDate)                AS FirstOrder,
        MAX(o.OrderDate)                AS LastOrder
FROM    dbo.Customers c
JOIN    dbo.Orders    o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY LastOrder DESC;
