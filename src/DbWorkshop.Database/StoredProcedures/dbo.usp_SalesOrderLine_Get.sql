CREATE PROCEDURE dbo.usp_SalesOrderLine_Get
    @SalesOrderLineId INT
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
    WHERE SalesOrderLineId = @SalesOrderLineId;
END;
