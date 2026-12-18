CREATE PROCEDURE dbo.usp_SalesOrder_Get
    @SalesOrderId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        SalesOrderId,
        CustomerId,
        OrderNumber,
        OrderDate,
        Status,
        CreatedAt
    FROM dbo.SalesOrder
    WHERE SalesOrderId = @SalesOrderId;
END;
