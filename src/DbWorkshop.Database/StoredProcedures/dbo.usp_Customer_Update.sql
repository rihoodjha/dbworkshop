CREATE PROCEDURE dbo.usp_Customer_Update
    @CustomerId INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Email NVARCHAR(256),
    @Phone NVARCHAR(30) = NULL,
    @PhoneExtension NVARCHAR(10) = NULL,
    @IsActive BIT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    UPDATE dbo.Customer
    SET
        FirstName = @FirstName,
        LastName = @LastName,
        Email = @Email,
        Phone = @Phone,
        PhoneExtension = @PhoneExtension,
        IsActive = @IsActive
    WHERE CustomerId = @CustomerId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Customer was not found.', 1;
    END;
END;
