CREATE PROCEDURE dbo.usp_Category_Update
    @CategoryId INT,
    @Name NVARCHAR(100),
    @Description NVARCHAR(400) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    UPDATE dbo.Category
    SET
        Name = @Name,
        Description = @Description
    WHERE CategoryId = @CategoryId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Category was not found.', 1;
    END;
END;
