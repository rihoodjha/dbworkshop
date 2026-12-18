CREATE PROCEDURE rpt.usp_SalesByDateRange
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF @StartDate IS NULL OR @EndDate IS NULL OR @StartDate > @EndDate
    BEGIN
        THROW 50100, N'Start date and end date are required, and the start date must be on or before the end date.', 1;
    END;

    SELECT
        SalesOrderId,
        OrderNumber,
        OrderDate,
        Status,
        CustomerId,
        FirstName,
        LastName,
        Email,
        LineCount,
        TotalQuantity,
        OrderTotal
    FROM rpt.SalesOrderSummary
    WHERE OrderDate >= @StartDate
      AND OrderDate <= @EndDate
    ORDER BY OrderDate, OrderNumber;
END;
