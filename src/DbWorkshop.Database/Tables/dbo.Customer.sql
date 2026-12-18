CREATE TABLE dbo.Customer
(
    CustomerId INT IDENTITY (1, 1) NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(256) NOT NULL,
    Phone NVARCHAR(30) NULL,
    LoyaltyTier NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Customer_LoyaltyTier DEFAULT (N'Standard'),
    PhoneExtension NVARCHAR(10) NULL,
    CreatedAt DATETIME2(0) NOT NULL
        CONSTRAINT DF_Customer_CreatedAt DEFAULT (SYSUTCDATETIME()),
    IsActive BIT NOT NULL
        CONSTRAINT DF_Customer_IsActive DEFAULT (1),
    CONSTRAINT PK_Customer PRIMARY KEY CLUSTERED (CustomerId),
    CONSTRAINT UQ_Customer_Email UNIQUE (Email),
    CONSTRAINT CK_Customer_FirstName CHECK (LEN(FirstName) > 0),
    CONSTRAINT CK_Customer_LastName CHECK (LEN(LastName) > 0),
    CONSTRAINT CK_Customer_Email CHECK (LEN(Email) > 0),
    CONSTRAINT CK_Customer_LoyaltyTier CHECK (LoyaltyTier IN (N'Standard', N'Silver', N'Gold'))
);
