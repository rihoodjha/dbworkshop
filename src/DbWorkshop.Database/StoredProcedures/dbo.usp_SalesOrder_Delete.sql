CREATE PROCEDURE dbo.usp_SalesOrder_Delete
    @SalesOrderId INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DELETE FROM dbo.SalesOrder
    WHERE SalesOrderId = @SalesOrderId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Sales order was not found.', 1;
    END;
END;
