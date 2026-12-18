# Git conflict cheat sheet

Use this to put two branches into a merge conflict on your machine. Create `dev` from `main`, then create both feature branches from that same `dev`. Merge them into `dev` locally. Git cannot combine the edits.

Pull requests are the next workshop. This exercise stays on the local repo.

| Branch | Change |
| --- | --- |
| `dev` | Integration branch created from `main`. Both features merge here. |
| `feature/customer-loyalty` | Adds `LoyaltyTier` to `Customer` |
| `feature/customer-phone` | Adds `PhoneExtension` to `Customer` |

`main` stays unchanged.

## Before you start

From the repo root, on a clean `main`:

```bash
git checkout main
git pull origin main
git status
```

`git status` should say the working tree is clean. Commit or stash anything else before creating the branches.

Create `dev` from `main`:

```bash
git checkout -b dev
```

## Branch 1: `feature/customer-loyalty`

Create this branch from `dev`.

```bash
git checkout dev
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

Commit and return to `dev`:

```bash
git add README.md src/DbWorkshop.Database/Tables/dbo.Customer.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql
git commit -m "Add customer loyalty tier"
git checkout dev
```

## Branch 2: `feature/customer-phone`

Create this branch from `dev`, not from the loyalty branch.

```bash
git checkout dev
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

## Merge into `dev`

Merge loyalty first. That merge is clean because `dev` does not have the phone edits yet.

```bash
git checkout dev
git merge feature/customer-loyalty
```

Merge the phone branch into `dev`. Git stops with a conflict.

```bash
git merge feature/customer-phone
```

`git status` lists these unmerged paths:

- `README.md`
- `src/DbWorkshop.Database/Tables/dbo.Customer.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql`

The customer table conflict looks like this. `HEAD` is `dev`, which already contains the loyalty column.

```text
<<<<<<< HEAD
    LoyaltyTier NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Customer_LoyaltyTier DEFAULT (N'Standard'),
=======
    PhoneExtension NVARCHAR(10) NULL,
>>>>>>> feature/customer-phone
```

Leave the merge in this state while the students inspect the conflict markers. `main` is still the original branch.

## If the merge does not conflict

The phone branch was not created from the original `dev`, or the two branches edited different lines. Abort the merge if one is in progress, then delete the local branches and start again from `main`:

```bash
git merge --abort
git checkout main
git branch -D dev feature/customer-loyalty feature/customer-phone
```
