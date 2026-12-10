-- Sales Reports Demo - schema and sample data
-- Target: Microsoft SQL Server (T-SQL)

IF OBJECT_ID('dbo.OrderItems', 'U') IS NOT NULL DROP TABLE dbo.OrderItems;
IF OBJECT_ID('dbo.Orders', 'U')     IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products', 'U')   IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Customers', 'U')  IS NOT NULL DROP TABLE dbo.Customers;
GO

CREATE TABLE dbo.Customers (
    CustomerID   INT           NOT NULL PRIMARY KEY,
    FirstName    NVARCHAR(50)  NOT NULL,
    LastName     NVARCHAR(50)  NOT NULL,
    City         NVARCHAR(50)  NOT NULL,
    SignupDate   DATE          NOT NULL
);

CREATE TABLE dbo.Products (
    ProductID    INT            NOT NULL PRIMARY KEY,
    ProductName  NVARCHAR(100)  NOT NULL,
    Category     NVARCHAR(50)   NOT NULL,
    UnitPrice    DECIMAL(10,2)  NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE dbo.Orders (
    OrderID      INT   NOT NULL PRIMARY KEY,
    CustomerID   INT   NOT NULL REFERENCES dbo.Customers(CustomerID),
    OrderDate    DATE  NOT NULL
);

CREATE TABLE dbo.OrderItems (
    OrderID      INT            NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID    INT            NOT NULL REFERENCES dbo.Products(ProductID),
    Quantity     INT            NOT NULL CHECK (Quantity > 0),
    UnitPrice    DECIMAL(10,2)  NOT NULL,  -- price at the time of the order
    PRIMARY KEY (OrderID, ProductID)
);
GO

INSERT INTO dbo.Customers (CustomerID, FirstName, LastName, City, SignupDate) VALUES
(1, N'Emma',   N'Clark',    N'London',     '2025-01-12'),
(2, N'Liam',   N'Turner',   N'Manchester', '2025-02-03'),
(3, N'Olivia', N'Hughes',   N'London',     '2025-02-20'),
(4, N'Noah',   N'Walker',   N'Bristol',    '2025-03-08'),
(5, N'Ava',    N'Wright',   N'Leeds',      '2025-03-15'),
(6, N'Lucas',  N'Green',    N'Manchester', '2025-04-01'),
(7, N'Mia',    N'Baker',    N'London',     '2025-04-22'),
(8, N'Ethan',  N'Hall',     N'Bristol',    '2025-05-10');

INSERT INTO dbo.Products (ProductID, ProductName, Category, UnitPrice) VALUES
(1,  N'Wireless Headphones', N'Electronics', 79.00),
(2,  N'Mechanical Keyboard', N'Electronics', 120.00),
(3,  N'USB-C Hub',           N'Electronics', 35.00),
(4,  N'Notebook A5',         N'Stationery',  6.50),
(5,  N'Gel Pen Set',         N'Stationery',  9.00),
(6,  N'Desk Lamp',           N'Home Office', 42.00),
(7,  N'Ergonomic Chair',     N'Home Office', 249.00),
(8,  N'Monitor Stand',       N'Home Office', 55.00),
(9,  N'Wireless Mouse',      N'Electronics', 29.00),
(10, N'Sticky Notes',        N'Stationery',  4.00);   -- never ordered (on purpose)

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate) VALUES
(101, 1, '2025-06-02'),
(102, 2, '2025-06-05'),
(103, 1, '2025-06-18'),
(104, 3, '2025-07-01'),
(105, 4, '2025-07-09'),
(106, 5, '2025-07-14'),
(107, 1, '2025-07-30'),
(108, 6, '2025-08-03'),
(109, 3, '2025-08-11'),
(110, 2, '2025-08-19'),
(111, 7, '2025-09-02'),
(112, 4, '2025-09-15'),
(113, 3, '2025-09-28');
-- Customer 8 (Ethan Hall) has no orders (on purpose)

INSERT INTO dbo.OrderItems (OrderID, ProductID, Quantity, UnitPrice) VALUES
(101, 2, 1, 120.00),
(101, 9, 1,  29.00),
(102, 4, 5,   6.50),
(102, 5, 2,   9.00),
(103, 1, 1,  79.00),
(104, 7, 1, 249.00),
(104, 8, 1,  55.00),
(105, 3, 2,  35.00),
(106, 6, 1,  42.00),
(106, 4, 3,   6.50),
(107, 9, 2,  29.00),
(107, 3, 1,  35.00),
(108, 1, 2,  79.00),
(109, 5, 4,   9.00),
(109, 6, 1,  42.00),
(110, 2, 1, 120.00),
(111, 7, 1, 249.00),
(111, 1, 1,  79.00),
(112, 8, 2,  55.00),
(113, 9, 1,  29.00),
(113, 4, 10,  6.50);
GO
