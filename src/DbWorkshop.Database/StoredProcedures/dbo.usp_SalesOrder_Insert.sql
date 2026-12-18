CREATE PROCEDURE dbo.usp_SalesOrder_Insert
    @CustomerId INT,
    @OrderNumber NVARCHAR(20),
    @OrderDate DATE,
    @Status NVARCHAR(20) = N'Draft',
    @SalesOrderId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @SalesOrderId = NULL;

    DECLARE @Inserted TABLE
    (
        SalesOrderId INT NOT NULL
    );

    INSERT INTO dbo.SalesOrder
    (
        CustomerId,
        OrderNumber,
        OrderDate,
        Status
    )
    OUTPUT inserted.SalesOrderId
        INTO @Inserted (SalesOrderId)
    VALUES
    (
        @CustomerId,
        @OrderNumber,
        @OrderDate,
        @Status
    );

    SET @SalesOrderId = (SELECT i.SalesOrderId FROM @Inserted AS i);
END;
