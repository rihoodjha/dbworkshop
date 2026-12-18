CREATE PROCEDURE rpt.usp_CustomerOrderHistory
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Customer WHERE CustomerId = @CustomerId)
    BEGIN
        THROW 50404, N'Customer was not found.', 1;
    END;

    SELECT
        so.SalesOrderId,
        so.OrderNumber,
        so.OrderDate,
        so.Status,
        sol.SalesOrderLineId,
        sol.ProductId,
        p.Sku,
        ProductName = p.Name,
        sol.Quantity,
        sol.UnitPrice,
        LineTotal = CAST(sol.Quantity AS DECIMAL(18, 2)) * sol.UnitPrice
    FROM dbo.SalesOrder AS so
    LEFT JOIN dbo.SalesOrderLine AS sol
        ON sol.SalesOrderId = so.SalesOrderId
    LEFT JOIN dbo.Product AS p
        ON p.ProductId = sol.ProductId
    WHERE so.CustomerId = @CustomerId
    ORDER BY so.OrderDate, so.OrderNumber, p.Sku;
END;
