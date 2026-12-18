CREATE TABLE dbo.SalesOrder
(
    SalesOrderId INT IDENTITY (1, 1) NOT NULL,
    CustomerId INT NOT NULL,
    OrderNumber NVARCHAR(20) NOT NULL,
    OrderDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_SalesOrder_Status DEFAULT (N'Draft'),
    CreatedAt DATETIME2(0) NOT NULL
        CONSTRAINT DF_SalesOrder_CreatedAt DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT PK_SalesOrder PRIMARY KEY CLUSTERED (SalesOrderId),
    CONSTRAINT FK_SalesOrder_Customer FOREIGN KEY (CustomerId) REFERENCES dbo.Customer (CustomerId),
    CONSTRAINT UQ_SalesOrder_OrderNumber UNIQUE (OrderNumber),
    CONSTRAINT CK_SalesOrder_OrderNumber CHECK (LEN(OrderNumber) > 0),
    CONSTRAINT CK_SalesOrder_Status CHECK (Status IN (N'Draft', N'Submitted', N'Shipped', N'Cancelled'))
);
GO

CREATE NONCLUSTERED INDEX IX_SalesOrder_CustomerId_OrderDate
    ON dbo.SalesOrder (CustomerId, OrderDate);
