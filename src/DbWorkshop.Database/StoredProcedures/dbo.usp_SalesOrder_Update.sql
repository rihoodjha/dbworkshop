CREATE PROCEDURE dbo.usp_SalesOrder_Update
    @SalesOrderId INT,
    @CustomerId INT,
    @OrderNumber NVARCHAR(20),
    @OrderDate DATE,
    @Status NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    UPDATE dbo.SalesOrder
    SET
        CustomerId = @CustomerId,
        OrderNumber = @OrderNumber,
        OrderDate = @OrderDate,
        Status = @Status
    WHERE SalesOrderId = @SalesOrderId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Sales order was not found.', 1;
    END;
END;
