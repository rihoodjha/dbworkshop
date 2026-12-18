CREATE TABLE dbo.SalesOrderLine
(
    SalesOrderLineId INT IDENTITY (1, 1) NOT NULL,
    SalesOrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(18, 2) NOT NULL,
    CONSTRAINT PK_SalesOrderLine PRIMARY KEY CLUSTERED (SalesOrderLineId),
    CONSTRAINT FK_SalesOrderLine_SalesOrder FOREIGN KEY (SalesOrderId) REFERENCES dbo.SalesOrder (SalesOrderId),
    CONSTRAINT FK_SalesOrderLine_Product FOREIGN KEY (ProductId) REFERENCES dbo.Product (ProductId),
    CONSTRAINT UQ_SalesOrderLine_OrderProduct UNIQUE (SalesOrderId, ProductId),
    CONSTRAINT CK_SalesOrderLine_Quantity CHECK (Quantity > 0),
    CONSTRAINT CK_SalesOrderLine_UnitPrice CHECK (UnitPrice >= 0)
);
GO

CREATE NONCLUSTERED INDEX IX_SalesOrderLine_ProductId
    ON dbo.SalesOrderLine (ProductId);
