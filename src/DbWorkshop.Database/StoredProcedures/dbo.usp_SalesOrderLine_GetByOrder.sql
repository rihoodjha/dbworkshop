CREATE PROCEDURE dbo.usp_SalesOrderLine_GetByOrder
    @SalesOrderId INT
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
    WHERE SalesOrderId = @SalesOrderId
    ORDER BY SalesOrderLineId;
END;
