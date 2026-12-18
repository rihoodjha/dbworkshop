CREATE TABLE dbo.Category
(
    CategoryId INT IDENTITY (1, 1) NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(400) NULL,
    CONSTRAINT PK_Category PRIMARY KEY CLUSTERED (CategoryId),
    CONSTRAINT UQ_Category_Name UNIQUE (Name),
    CONSTRAINT CK_Category_Name CHECK (LEN(Name) > 0)
);
