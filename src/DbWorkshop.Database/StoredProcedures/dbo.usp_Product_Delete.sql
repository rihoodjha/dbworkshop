CREATE PROCEDURE dbo.usp_Product_Delete
    @ProductId INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DELETE FROM dbo.Product
    WHERE ProductId = @ProductId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Product was not found.', 1;
    END;
END;
