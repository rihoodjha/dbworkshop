CREATE PROCEDURE dbo.usp_Category_GetAll
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CategoryId,
        Name,
        Description
    FROM dbo.Category
    ORDER BY Name, CategoryId;
END;
