CREATE PROCEDURE dbo.usp_Customer_GetAll
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CustomerId,
        FirstName,
        LastName,
        Email,
        Phone,
        LoyaltyTier,
        PhoneExtension,
        CreatedAt,
        IsActive
    FROM dbo.Customer
    ORDER BY LastName, FirstName, CustomerId;
END;
