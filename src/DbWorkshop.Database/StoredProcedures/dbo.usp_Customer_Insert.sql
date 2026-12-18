CREATE PROCEDURE dbo.usp_Customer_Insert
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Email NVARCHAR(256),
    @Phone NVARCHAR(30) = NULL,
    @PhoneExtension NVARCHAR(10) = NULL,
    @LoyaltyTier NVARCHAR(20) = N'Standard',
    @CustomerId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @CustomerId = NULL;

    DECLARE @Inserted TABLE
    (
        CustomerId INT NOT NULL
    );

    INSERT INTO dbo.Customer
    (
        FirstName,
        LastName,
        Email,
        Phone
    )
    OUTPUT inserted.CustomerId
        INTO @Inserted (CustomerId)
    VALUES
    (
        @FirstName,
        @LastName,
        @Email,
        @Phone
    );

    SET @CustomerId = (SELECT i.CustomerId FROM @Inserted AS i);
END;
