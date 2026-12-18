# dbworkshop

SQL Server solution for a small sales database. `DbWorkshop.Database` defines the tables and CRUD stored procedures. `DbWorkshop.Reporting` is a same-database project that adds the `rpt` schema, summary views, and read-only report procedures.

Both projects target SQL Server 2022 (`Sql160`) and publish to a database named `DbWorkshop`.

## Layout

- `src/DbWorkshop.Database/Tables` — Customer, Category, Product, SalesOrder, SalesOrderLine
- `src/DbWorkshop.Database/StoredProcedures` — `usp_<Table>_Insert`, `Get`, `GetAll`, `Update`, and `Delete` (SalesOrderLine also has `GetByOrder`)
- `src/DbWorkshop.Reporting` — `rpt` views and report procedures over those tables

## Build

```bash
dotnet build DbWorkshop.slnx
```

## Publish

```bash
dotnet tool install -g microsoft.sqlpackage

sqlpackage /Action:Publish /SourceFile:src/DbWorkshop.Database/bin/Debug/DbWorkshop.Database.dacpac /TargetServerName:localhost /TargetDatabaseName:DbWorkshop

sqlpackage /Action:Publish /SourceFile:src/DbWorkshop.Reporting/bin/Debug/DbWorkshop.Reporting.dacpac /TargetServerName:localhost /TargetDatabaseName:DbWorkshop /p:IncludeCompositeObjects=true
```

Publish the database project for tables and CRUD. Publish the reporting project with composite objects to deploy those objects plus the report views and procedures.
