CREATE PROCEDURE dbo.usp_Category_Delete
    @CategoryId INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DELETE FROM dbo.Category
    WHERE CategoryId = @CategoryId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Category was not found.', 1;
    END;
END;
