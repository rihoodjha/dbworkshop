CREATE VIEW rpt.ProductSales
WITH SCHEMABINDING
AS
SELECT
    p.ProductId,
    p.Sku,
    ProductName = p.Name,
    p.CategoryId,
    CategoryName = cat.Name,
    CurrentUnitPrice = p.UnitPrice,
    p.IsDiscontinued,
    QuantitySold = COALESCE(SUM(CASE WHEN so.Status <> N'Cancelled' THEN sol.Quantity END), 0),
    Revenue = COALESCE(SUM(CASE WHEN so.Status <> N'Cancelled' THEN CAST(sol.Quantity AS DECIMAL(18, 2)) * sol.UnitPrice END), CAST(0 AS DECIMAL(18, 2)))
FROM dbo.Product AS p
INNER JOIN dbo.Category AS cat
    ON cat.CategoryId = p.CategoryId
LEFT JOIN dbo.SalesOrderLine AS sol
    ON sol.ProductId = p.ProductId
LEFT JOIN dbo.SalesOrder AS so
    ON so.SalesOrderId = sol.SalesOrderId
GROUP BY
    p.ProductId,
    p.Sku,
    p.Name,
    p.CategoryId,
    cat.Name,
    p.UnitPrice,
    p.IsDiscontinued;
