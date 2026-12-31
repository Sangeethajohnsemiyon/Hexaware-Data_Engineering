create database salesperformancedb;

CREATE TABLE Customers
(
    CustomerId INT IDENTITY(1,1) NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    CustomerType VARCHAR(20) NOT NULL
);

CREATE TABLE Products
(
    ProductId INT IDENTITY(1,1) NOT NULL,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

CREATE TABLE Sales
(
    SaleId INT IDENTITY(1,1) NOT NULL,
    CustomerId INT NOT NULL,
    ProductId INT NOT NULL,
    SaleDate DATETIME NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    TotalAmount DECIMAL(12,2) NOT NULL,
    PaymentMode VARCHAR(30) NOT NULL,
    OrderStatus VARCHAR(30) NOT NULL
);


;WITH Numbers AS
(
    SELECT TOP (100000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Num
    FROM sys.all_objects A
    CROSS JOIN sys.all_objects B
)
INSERT INTO Customers
(
    CustomerName,
    Email,
    City,
    CustomerType
)
SELECT
    CONCAT('Customer ', Num),
    CONCAT('customer', Num, '@example.com'),

    CASE Num % 6
        WHEN 0 THEN 'Hyderabad'
        WHEN 1 THEN 'Bangalore'
        WHEN 2 THEN 'Chennai'
        WHEN 3 THEN 'Mumbai'
        WHEN 4 THEN 'Delhi'
        ELSE 'Pune'
    END,

    CASE
        WHEN Num % 10 = 0 THEN 'Premium'
        ELSE 'Regular'
    END

FROM Numbers;


CREATE TABLE #SalesData
(
    CustomerId INT,
    ProductId INT,
    SaleDate DATETIME,
    Quantity INT,
    PaymentMode VARCHAR(30),
    OrderStatus VARCHAR(30)
);

INSERT INTO #SalesData
SELECT TOP (1000000)

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 100000 + 1,

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 1000 + 1,

    DATEADD
    (
        SECOND,
        ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 94694400,
        CAST('20240101' AS DATETIME)
    ),

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 10 + 1,

    CASE ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 4
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Debit Card'
        ELSE 'Cash'
    END,

    CASE ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 10
        WHEN 0 THEN 'Cancelled'
        WHEN 1 THEN 'Pending'
        ELSE 'Delivered'
    END

FROM sys.all_objects A
CROSS JOIN sys.all_objects B
CROSS JOIN sys.all_objects C;


SELECT
    OBJECT_NAME(object_id) AS TableName,
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id IN
(
    OBJECT_ID('Customers'),
    OBJECT_ID('Products'),
    OBJECT_ID('Sales')
);

CREATE CLUSTERED INDEX IX_SaleId
ON #TestSales(SaleId);

SET STATISTICS PROFILE ON;

SELECT *
FROM #TestSales WITH (FORCESCAN)
WHERE SaleId = 500000;

SET STATISTICS PROFILE OFF;