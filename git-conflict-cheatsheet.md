# Git conflict cheat sheet

Use this to put two branches into a merge conflict during the workshop. Both branches start from the same `main` and change the same lines in the customer table, the customer procedures, and `README.md`. Git cannot combine those edits.

Repository: https://github.com/rihoodjha/dbworkshop

| Branch | Change |
| --- | --- |
| `feature/customer-loyalty` | Adds `LoyaltyTier` to `Customer` |
| `feature/customer-phone` | Adds `PhoneExtension` to `Customer` |

Leave `main` unchanged until the GitHub pull request demo. Merge one pull request, then open the second. The second pull request is the conflict.

## Before you start

From the repo root, on a clean `main`:

```bash
git checkout main
git pull origin main
git status
```

`git status` should say the working tree is clean. Commit or stash anything else before creating the branches.

## Branch 1: `feature/customer-loyalty`

```bash
git checkout -b feature/customer-loyalty
```

### `src/DbWorkshop.Database/Tables/dbo.Customer.sql`

Add this column after `Phone`:

```sql
    LoyaltyTier NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Customer_LoyaltyTier DEFAULT (N'Standard'),
```

Add this constraint after `CK_Customer_Email`:

```sql
    CONSTRAINT CK_Customer_LoyaltyTier CHECK (LoyaltyTier IN (N'Standard', N'Silver', N'Gold'))
```

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql`

Add this parameter after `@Phone`:

```sql
    @LoyaltyTier NVARCHAR(20) = N'Standard',
```

Add `LoyaltyTier` to the insert column list and to the values list, after `Phone` / `@Phone`.

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql`

Add this parameter after `@Phone`:

```sql
    @LoyaltyTier NVARCHAR(20),
```

Add this assignment after `Phone = @Phone`:

```sql
        LoyaltyTier = @LoyaltyTier,
```

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql`

Add `LoyaltyTier` to the select list after `Phone`.

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql`

Add `LoyaltyTier` to the select list after `Phone`.

### `README.md`

Replace the first paragraph with:

```markdown
SQL Server solution for a small sales database. Customers include a loyalty tier of Standard, Silver, or Gold.
```

Replace the tables bullet with:

```markdown
- `src/DbWorkshop.Database/Tables` — Customer (includes LoyaltyTier), Category, Product, SalesOrder, SalesOrderLine
```

Commit and return to `main`:

```bash
git add README.md src/DbWorkshop.Database/Tables/dbo.Customer.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql
git commit -m "Add customer loyalty tier"
git checkout main
```

## Branch 2: `feature/customer-phone`

Create this branch from `main`, not from the loyalty branch.

```bash
git checkout main
git checkout -b feature/customer-phone
```

### `src/DbWorkshop.Database/Tables/dbo.Customer.sql`

Add this column after `Phone`:

```sql
    PhoneExtension NVARCHAR(10) NULL,
```

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql`

Add this parameter after `@Phone`:

```sql
    @PhoneExtension NVARCHAR(10) = NULL,
```

Add `PhoneExtension` to the insert column list and to the values list, after `Phone` / `@Phone`.

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql`

Add this parameter after `@Phone`:

```sql
    @PhoneExtension NVARCHAR(10) = NULL,
```

Add this assignment after `Phone = @Phone`:

```sql
        PhoneExtension = @PhoneExtension,
```

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql`

Add `PhoneExtension` to the select list after `Phone`.

### `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql`

Add `PhoneExtension` to the select list after `Phone`.

### `README.md`

Replace the first paragraph with:

```markdown
SQL Server solution for a small sales database. Customers include an optional phone extension.
```

Replace the tables bullet with:

```markdown
- `src/DbWorkshop.Database/Tables` — Customer (includes PhoneExtension), Category, Product, SalesOrder, SalesOrderLine
```

Commit:

```bash
git add README.md src/DbWorkshop.Database/Tables/dbo.Customer.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql
git commit -m "Add customer phone extension"
```

## Put the branches in conflict

Push both branches:

```bash
git push -u origin feature/customer-loyalty
git push -u origin feature/customer-phone
```

Open and merge the loyalty pull request into `main`:

https://github.com/rihoodjha/dbworkshop/compare/main...feature/customer-loyalty?expand=1

That pull request merges cleanly. Merge it on GitHub, then update local `main`:

```bash
git checkout main
git pull origin main
```

Open the phone pull request into `main`:

https://github.com/rihoodjha/dbworkshop/compare/main...feature/customer-phone?expand=1

GitHub reports that the branch has conflicts that must be resolved. Leave this pull request open for the exercise.

To show the same conflict locally:

```bash
git checkout feature/customer-phone
git merge main
```

Git stops with unmerged paths. `git status` lists:

- `README.md`
- `src/DbWorkshop.Database/Tables/dbo.Customer.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql`

The customer table conflict looks like this. `HEAD` is the phone branch.

```text
<<<<<<< HEAD
    PhoneExtension NVARCHAR(10) NULL,
=======
    LoyaltyTier NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Customer_LoyaltyTier DEFAULT (N'Standard'),
>>>>>>> main
```

## If the merge does not conflict

The second branch was not created from the original `main`, or the two branches edited different lines. Delete the branches and repeat from a clean `main`:

```bash
git merge --abort
git checkout main
git branch -D feature/customer-loyalty feature/customer-phone
```

Delete the remote branches too if they were already pushed:

```bash
git push origin --delete feature/customer-loyalty
git push origin --delete feature/customer-phone
```

Do that only before either pull request has been merged. After the loyalty pull request is merged, reset `main` on GitHub before running the demo again.
