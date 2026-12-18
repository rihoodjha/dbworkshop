CREATE VIEW rpt.SalesOrderSummary
WITH SCHEMABINDING
AS
SELECT
    so.SalesOrderId,
    so.OrderNumber,
    so.OrderDate,
    so.Status,
    so.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email,
    LineCount = COUNT_BIG(sol.SalesOrderLineId),
    TotalQuantity = COALESCE(SUM(sol.Quantity), 0),
    OrderTotal = COALESCE(SUM(CAST(sol.Quantity AS DECIMAL(18, 2)) * sol.UnitPrice), CAST(0 AS DECIMAL(18, 2)))
FROM dbo.SalesOrder AS so
INNER JOIN dbo.Customer AS c
    ON c.CustomerId = so.CustomerId
LEFT JOIN dbo.SalesOrderLine AS sol
    ON sol.SalesOrderId = so.SalesOrderId
GROUP BY
    so.SalesOrderId,
    so.OrderNumber,
    so.OrderDate,
    so.Status,
    so.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email;
