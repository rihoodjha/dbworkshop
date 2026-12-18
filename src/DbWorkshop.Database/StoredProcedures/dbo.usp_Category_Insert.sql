CREATE PROCEDURE dbo.usp_Category_Insert
    @Name NVARCHAR(100),
    @Description NVARCHAR(400) = NULL,
    @CategoryId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @CategoryId = NULL;

    DECLARE @Inserted TABLE
    (
        CategoryId INT NOT NULL
    );

    INSERT INTO dbo.Category
    (
        Name,
        Description
    )
    OUTPUT inserted.CategoryId
        INTO @Inserted (CategoryId)
    VALUES
    (
        @Name,
        @Description
    );

    SET @CategoryId = (SELECT i.CategoryId FROM @Inserted AS i);
END;
