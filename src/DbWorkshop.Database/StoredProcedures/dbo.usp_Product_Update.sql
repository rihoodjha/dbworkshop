CREATE PROCEDURE dbo.usp_Product_Update
    @ProductId INT,
    @CategoryId INT,
    @Sku NVARCHAR(40),
    @Name NVARCHAR(200),
    @UnitPrice DECIMAL(18, 2),
    @IsDiscontinued BIT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    UPDATE dbo.Product
    SET
        CategoryId = @CategoryId,
        Sku = @Sku,
        Name = @Name,
        UnitPrice = @UnitPrice,
        IsDiscontinued = @IsDiscontinued
    WHERE ProductId = @ProductId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Product was not found.', 1;
    END;
END;
