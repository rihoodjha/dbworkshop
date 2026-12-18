CREATE PROCEDURE dbo.usp_Product_GetAll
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
    ORDER BY Name, Sku;
END;
