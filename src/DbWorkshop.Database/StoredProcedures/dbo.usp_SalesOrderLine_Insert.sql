CREATE PROCEDURE dbo.usp_SalesOrderLine_Insert
    @SalesOrderId INT,
    @ProductId INT,
    @Quantity INT,
    @UnitPrice DECIMAL(18, 2) = NULL,
    @SalesOrderLineId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @SalesOrderLineId = NULL;

    IF @UnitPrice IS NULL
    BEGIN
        SET @UnitPrice = (SELECT p.UnitPrice FROM dbo.Product AS p WHERE p.ProductId = @ProductId);

        IF @UnitPrice IS NULL
        BEGIN
            THROW 50404, N'Product was not found.', 1;
        END;
    END;

    DECLARE @Inserted TABLE
    (
        SalesOrderLineId INT NOT NULL
    );

    INSERT INTO dbo.SalesOrderLine
    (
        SalesOrderId,
        ProductId,
        Quantity,
        UnitPrice
    )
    OUTPUT inserted.SalesOrderLineId
        INTO @Inserted (SalesOrderLineId)
    VALUES
    (
        @SalesOrderId,
        @ProductId,
        @Quantity,
        @UnitPrice
    );

    SET @SalesOrderLineId = (SELECT i.SalesOrderLineId FROM @Inserted AS i);
END;
