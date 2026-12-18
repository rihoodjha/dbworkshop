CREATE TABLE dbo.Product
(
    ProductId INT IDENTITY (1, 1) NOT NULL,
    CategoryId INT NOT NULL,
    Sku NVARCHAR(40) NOT NULL,
    Name NVARCHAR(200) NOT NULL,
    UnitPrice DECIMAL(18, 2) NOT NULL,
    IsDiscontinued BIT NOT NULL
        CONSTRAINT DF_Product_IsDiscontinued DEFAULT (0),
    CONSTRAINT PK_Product PRIMARY KEY CLUSTERED (ProductId),
    CONSTRAINT FK_Product_Category FOREIGN KEY (CategoryId) REFERENCES dbo.Category (CategoryId),
    CONSTRAINT UQ_Product_Sku UNIQUE (Sku),
    CONSTRAINT CK_Product_Sku CHECK (LEN(Sku) > 0),
    CONSTRAINT CK_Product_Name CHECK (LEN(Name) > 0),
    CONSTRAINT CK_Product_UnitPrice CHECK (UnitPrice >= 0)
);
GO

CREATE NONCLUSTERED INDEX IX_Product_CategoryId
    ON dbo.Product (CategoryId);
