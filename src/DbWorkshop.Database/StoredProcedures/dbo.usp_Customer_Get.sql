CREATE PROCEDURE dbo.usp_Customer_Get
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CustomerId,
        FirstName,
        LastName,
        Email,
        Phone,
        PhoneExtension,
        CreatedAt,
        IsActive
    FROM dbo.Customer
    WHERE CustomerId = @CustomerId;
END;
