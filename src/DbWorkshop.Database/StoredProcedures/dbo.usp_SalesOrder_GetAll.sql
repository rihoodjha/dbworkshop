CREATE PROCEDURE dbo.usp_SalesOrder_GetAll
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
    ORDER BY OrderDate DESC, OrderNumber;
END;
