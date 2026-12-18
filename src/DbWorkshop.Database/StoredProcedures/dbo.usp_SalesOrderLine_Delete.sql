CREATE PROCEDURE dbo.usp_SalesOrderLine_Delete
    @SalesOrderLineId INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DELETE FROM dbo.SalesOrderLine
    WHERE SalesOrderLineId = @SalesOrderLineId;

    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50404, N'Sales order line was not found.', 1;
    END;
END;
