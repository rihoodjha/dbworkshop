CREATE VIEW rpt.CustomerActivity
WITH SCHEMABINDING
AS
SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email,
    c.IsActive,
    OrderCount = COUNT_BIG(DISTINCT CASE WHEN so.Status <> N'Cancelled' THEN so.SalesOrderId END),
    LifetimeValue = COALESCE(SUM(CASE WHEN so.Status <> N'Cancelled' THEN CAST(sol.Quantity AS DECIMAL(18, 2)) * sol.UnitPrice END), CAST(0 AS DECIMAL(18, 2))),
    LastOrderDate = MAX(CASE WHEN so.Status <> N'Cancelled' THEN so.OrderDate END)
FROM dbo.Customer AS c
LEFT JOIN dbo.SalesOrder AS so
    ON so.CustomerId = c.CustomerId
LEFT JOIN dbo.SalesOrderLine AS sol
    ON sol.SalesOrderId = so.SalesOrderId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email,
    c.IsActive;
