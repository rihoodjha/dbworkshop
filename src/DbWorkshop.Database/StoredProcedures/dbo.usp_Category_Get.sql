CREATE PROCEDURE dbo.usp_Category_Get
    @CategoryId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CategoryId,
        Name,
        Description
    FROM dbo.Category
    WHERE CategoryId = @CategoryId;
END;
