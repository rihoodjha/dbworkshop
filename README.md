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

## GitHub Actions

`.github/workflows/build-database.yml` and `.github/workflows/seed-database.yml` run on every push, every pull request, and when you start them by hand.

To run one by hand, open the **Actions** tab, choose **Build database** or **Seed database**, and select **Run workflow**.

When a run finishes, open it and download the files from **Artifacts** at the bottom of the page.

### Build database

This workflow builds `DbWorkshop.slnx` in Release. The build fails if the SQL model or static code analysis reports a warning.

The **DbWorkshop-dacpacs** artifact contains:

- `DbWorkshop.Database.dacpac` — tables and CRUD procedures
- `DbWorkshop.Reporting.dacpac` — report views and procedures

Publish a downloaded pair to a local SQL Server instance:

```bash
dotnet tool install -g microsoft.sqlpackage

sqlpackage /Action:Publish /SourceFile:DbWorkshop.Database.dacpac /TargetServerName:localhost /TargetDatabaseName:DbWorkshop

sqlpackage /Action:Publish /SourceFile:DbWorkshop.Reporting.dacpac /TargetServerName:localhost /TargetDatabaseName:DbWorkshop /p:IncludeCompositeObjects=true
```

Publish the database dacpac first. Publish the reporting dacpac second, with composite objects, so the report objects are added to the same `DbWorkshop` database.

### Seed database

This workflow starts SQL Server 2022 for the job, publishes `DbWorkshop.Database`, and runs `src/DbWorkshop.Database/Scripts/Seed.sql`. The script deletes existing rows in the five sales tables and loads a fixed test set:

| Table | Rows |
| --- | --- |
| Category | 10 |
| Customer | 50 |
| Product | 50 |
| SalesOrder | 50 |
| SalesOrderLine | 50 |

The job fails if those counts are not loaded. The SQL Server instance exists only while the job is running.

The **DbWorkshop-seeded** artifact contains `DbWorkshop.bacpac`, which is that schema plus the loaded rows. Import it into a new database:

```bash
sqlpackage /Action:Import /SourceFile:DbWorkshop.bacpac /TargetServerName:localhost /TargetDatabaseName:DbWorkshop
```

Import creates `DbWorkshop`. Drop the existing database first if that name is already in use.

To load the same data into a database you already published, run the seed script with that database selected:

```bash
sqlcmd -S localhost -d DbWorkshop -i src/DbWorkshop.Database/Scripts/Seed.sql
```
