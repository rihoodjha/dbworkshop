CREATE PROCEDURE dbo.usp_SalesOrderLine_Update
    @SalesOrderLineId INT,
    @SalesOrderId INT,
    @ProductId INT,
    @Quantity INT,
    @UnitPrice DECIMAL(18, 2)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    UPDATE dbo.SalesOrderLine
    SET
        SalesOrderId = @SalesOrderId,
        ProductId = @ProductId,
        Quantity = @Quantity,
        UnitPrice = @UnitPrice
    WHERE SalesOrderLineId = @SalesOrderLineId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Sales order line was not found.', 1;
    END;
END;
