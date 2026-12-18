CREATE PROCEDURE dbo.usp_Product_Insert
    @CategoryId INT,
    @Sku NVARCHAR(40),
    @Name NVARCHAR(200),
    @UnitPrice DECIMAL(18, 2),
    @IsDiscontinued BIT = 0,
    @ProductId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @ProductId = NULL;

    DECLARE @Inserted TABLE
    (
        ProductId INT NOT NULL
    );

    INSERT INTO dbo.Product
    (
        CategoryId,
        Sku,
        Name,
        UnitPrice,
        IsDiscontinued
    )
    OUTPUT inserted.ProductId
        INTO @Inserted (ProductId)
    VALUES
    (
        @CategoryId,
        @Sku,
        @Name,
        @UnitPrice,
        @IsDiscontinued
    );

    SET @ProductId = (SELECT i.ProductId FROM @Inserted AS i);
END;
