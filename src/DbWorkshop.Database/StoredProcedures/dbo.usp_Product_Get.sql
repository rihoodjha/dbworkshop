CREATE PROCEDURE dbo.usp_Product_Get
    @ProductId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ProductId,
        CategoryId,
        Sku,
        Name,
        UnitPrice,
        IsDiscontinued
    FROM dbo.Product
    WHERE ProductId = @ProductId;
END;
