CREATE PROCEDURE rpt.usp_TopProducts
    @StartDate DATE = NULL,
    @EndDate DATE = NULL,
    @TopN INT = 10
AS
BEGIN
    SET NOCOUNT ON;

    IF @TopN IS NULL OR @TopN < 1
    BEGIN
        THROW 50101, N'TopN must be at least 1.', 1;
    END;

    IF @StartDate IS NOT NULL AND @EndDate IS NOT NULL AND @StartDate > @EndDate
    BEGIN
        THROW 50100, N'The start date must be on or before the end date.', 1;
    END;

    SELECT TOP (@TopN)
        p.ProductId,
        p.Sku,
        ProductName = p.Name,
        CategoryName = cat.Name,
        QuantitySold = SUM(sol.Quantity),
        Revenue = SUM(CAST(sol.Quantity AS DECIMAL(18, 2)) * sol.UnitPrice)
    FROM dbo.SalesOrderLine AS sol
    INNER JOIN dbo.SalesOrder AS so
        ON so.SalesOrderId = sol.SalesOrderId
    INNER JOIN dbo.Product AS p
        ON p.ProductId = sol.ProductId
    INNER JOIN dbo.Category AS cat
        ON cat.CategoryId = p.CategoryId
    WHERE so.Status <> N'Cancelled'
      AND (@StartDate IS NULL OR so.OrderDate >= @StartDate)
      AND (@EndDate IS NULL OR so.OrderDate <= @EndDate)
    GROUP BY
        p.ProductId,
        p.Sku,
        p.Name,
        cat.Name
    ORDER BY Revenue DESC, QuantitySold DESC, p.Sku;
END;
