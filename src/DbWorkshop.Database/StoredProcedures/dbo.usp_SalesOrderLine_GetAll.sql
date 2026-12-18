CREATE PROCEDURE dbo.usp_SalesOrderLine_GetAll
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        SalesOrderLineId,
        SalesOrderId,
        ProductId,
        Quantity,
        UnitPrice
    FROM dbo.SalesOrderLine
    ORDER BY SalesOrderId, SalesOrderLineId;
END;
