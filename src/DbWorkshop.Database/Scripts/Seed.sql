/*
    Replaces the sales tables with a fixed test set.

    Category          10
    Customer          50
    Product           50
    SalesOrder        50
    SalesOrderLine    50

    Customers 41-50 have no orders. Every 10th customer is inactive.
    Products 36-50 have no sales. Products 46-50 are discontinued.
    Orders 36-50 have no lines. Order numbers divisible by 5 are Cancelled.
    Every 4th line is priced at 90% of the current product price.

    Run this in the DbWorkshop database. It deletes existing rows in these tables.
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

DELETE FROM dbo.SalesOrderLine;
DELETE FROM dbo.SalesOrder;
DELETE FROM dbo.Product;
DELETE FROM dbo.Category;
DELETE FROM dbo.Customer;

DECLARE @Number TABLE
(
    n INT NOT NULL PRIMARY KEY
);

WITH Tally AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM Tally
    WHERE n < 50
)
INSERT INTO @Number (n)
SELECT n
FROM Tally
OPTION (MAXRECURSION 50);

SET IDENTITY_INSERT dbo.Category ON;

INSERT INTO dbo.Category (CategoryId, Name, Description)
VALUES
    (1, N'Apparel', N'Clothing and accessories'),
    (2, N'Books', N'Fiction and reference'),
    (3, N'Electronics', N'Devices and accessories'),
    (4, N'Garden', N'Plants and outdoor care'),
    (5, N'Grocery', N'Pantry and household staples'),
    (6, N'Home', N'Furniture and decor'),
    (7, N'Outdoor', N'Camping and recreation'),
    (8, N'Sports', N'Fitness and team gear'),
    (9, N'Toys', N'Games and activities'),
    (10, N'Tools', N'Hand and power tools');

SET IDENTITY_INSERT dbo.Category OFF;

SET IDENTITY_INSERT dbo.Customer ON;

INSERT INTO dbo.Customer (CustomerId, FirstName, LastName, Email, Phone, IsActive)
SELECT
    n.n,
    CASE (n.n - 1) % 10
        WHEN 0 THEN N'Avery'
        WHEN 1 THEN N'Jordan'
        WHEN 2 THEN N'Riley'
        WHEN 3 THEN N'Cameron'
        WHEN 4 THEN N'Quinn'
        WHEN 5 THEN N'Harper'
        WHEN 6 THEN N'Morgan'
        WHEN 7 THEN N'Parker'
        WHEN 8 THEN N'Reese'
        ELSE N'Skyler'
    END,
    CASE (n.n + 3) % 10
        WHEN 0 THEN N'Nguyen'
        WHEN 1 THEN N'Patel'
        WHEN 2 THEN N'Garcia'
        WHEN 3 THEN N'Cohen'
        WHEN 4 THEN N'Rossi'
        WHEN 5 THEN N'Silva'
        WHEN 6 THEN N'Keller'
        WHEN 7 THEN N'Brooks'
        WHEN 8 THEN N'Rahman'
        ELSE N'Olsen'
    END,
    CONCAT(N'customer', RIGHT(CONCAT(N'0', n.n), 2), N'@example.test'),
    CASE
        WHEN n.n % 7 = 0 THEN NULL
        ELSE CONCAT(N'555-01', RIGHT(CONCAT(N'00', n.n), 2))
    END,
    CASE
        WHEN n.n % 10 = 0 THEN CAST(0 AS BIT)
        ELSE CAST(1 AS BIT)
    END
FROM @Number AS n;

SET IDENTITY_INSERT dbo.Customer OFF;

SET IDENTITY_INSERT dbo.Product ON;

INSERT INTO dbo.Product (ProductId, CategoryId, Sku, Name, UnitPrice, IsDiscontinued)
SELECT
    n.n,
    ((n.n - 1) % 10) + 1,
    CONCAT(N'SKU-', RIGHT(CONCAT(N'000', n.n), 3)),
    CONCAT(
        CASE (n.n - 1) % 10
            WHEN 0 THEN N'Apparel'
            WHEN 1 THEN N'Books'
            WHEN 2 THEN N'Electronics'
            WHEN 3 THEN N'Garden'
            WHEN 4 THEN N'Grocery'
            WHEN 5 THEN N'Home'
            WHEN 6 THEN N'Outdoor'
            WHEN 7 THEN N'Sports'
            WHEN 8 THEN N'Toys'
            ELSE N'Tools'
        END,
        N' Item ',
        ((n.n - 1) / 10) + 1
    ),
    CAST(5.00 AS DECIMAL(18, 2)) + (n.n * CAST(2.75 AS DECIMAL(18, 2))),
    CASE
        WHEN n.n > 45 THEN CAST(1 AS BIT)
        ELSE CAST(0 AS BIT)
    END
FROM @Number AS n;

SET IDENTITY_INSERT dbo.Product OFF;

SET IDENTITY_INSERT dbo.SalesOrder ON;

INSERT INTO dbo.SalesOrder (SalesOrderId, CustomerId, OrderNumber, OrderDate, Status)
SELECT
    n.n,
    ((n.n - 1) % 40) + 1,
    CONCAT(N'SO-2026-', RIGHT(CONCAT(N'000', n.n), 3)),
    DATEADD(DAY, (n.n - 1) * 7, CAST('2026-01-06' AS DATE)),
    CASE n.n % 5
        WHEN 1 THEN N'Draft'
        WHEN 2 THEN N'Submitted'
        WHEN 0 THEN N'Cancelled'
        ELSE N'Shipped'
    END
FROM @Number AS n;

SET IDENTITY_INSERT dbo.SalesOrder OFF;

SET IDENTITY_INSERT dbo.SalesOrderLine ON;

WITH Line AS
(
    SELECT
        n.n AS SalesOrderLineId,
        CASE
            WHEN n.n <= 35 THEN n.n
            ELSE n.n - 35
        END AS SalesOrderId,
        CASE
            WHEN n.n <= 35 THEN 1
            ELSE 2
        END AS LineSlot
    FROM @Number AS n
)
INSERT INTO dbo.SalesOrderLine (SalesOrderLineId, SalesOrderId, ProductId, Quantity, UnitPrice)
SELECT
    l.SalesOrderLineId,
    l.SalesOrderId,
    CASE
        WHEN l.LineSlot = 1 THEN ((l.SalesOrderId - 1) % 40) + 1
        ELSE ((l.SalesOrderId - 1) % 40) + 6
    END,
    ((l.SalesOrderLineId - 1) % 5) + 1,
    CASE
        WHEN l.SalesOrderLineId % 4 = 0 THEN CAST(ROUND(p.UnitPrice * CAST(0.90 AS DECIMAL(18, 2)), 2) AS DECIMAL(18, 2))
        ELSE p.UnitPrice
    END
FROM Line AS l
INNER JOIN dbo.Product AS p
    ON p.ProductId = CASE
        WHEN l.LineSlot = 1 THEN ((l.SalesOrderId - 1) % 40) + 1
        ELSE ((l.SalesOrderId - 1) % 40) + 6
    END;

SET IDENTITY_INSERT dbo.SalesOrderLine OFF;

DBCC CHECKIDENT ('dbo.Category', RESEED) WITH NO_INFOMSGS;
DBCC CHECKIDENT ('dbo.Customer', RESEED) WITH NO_INFOMSGS;
DBCC CHECKIDENT ('dbo.Product', RESEED) WITH NO_INFOMSGS;
DBCC CHECKIDENT ('dbo.SalesOrder', RESEED) WITH NO_INFOMSGS;
DBCC CHECKIDENT ('dbo.SalesOrderLine', RESEED) WITH NO_INFOMSGS;

COMMIT TRANSACTION;

SELECT
    TableName,
    [RowCount]
FROM
(
    VALUES
        (N'Category', (SELECT COUNT(*) FROM dbo.Category)),
        (N'Customer', (SELECT COUNT(*) FROM dbo.Customer)),
        (N'Product', (SELECT COUNT(*) FROM dbo.Product)),
        (N'SalesOrder', (SELECT COUNT(*) FROM dbo.SalesOrder)),
        (N'SalesOrderLine', (SELECT COUNT(*) FROM dbo.SalesOrderLine))
) AS Counted (TableName, [RowCount])
ORDER BY TableName;
