# Conflict scenarios

The merge of `feature/customer-phone` into `dev` is already in progress. `dev` has the loyalty tier changes. The phone branch has the phone extension changes. Pick **one** scenario and finish it in Visual Studio. Use `visual-studio-merge-cheatsheet.md` for the editor steps.

Every scenario updates these files:

- `README.md`
- `src/DbWorkshop.Database/Tables/dbo.Customer.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Insert.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Update.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_Get.sql`
- `src/DbWorkshop.Database/StoredProcedures/dbo.usp_Customer_GetAll.sql`

When you are done, the files have no `<<<<<<<` markers, the solution builds, and the merge commit names your scenario.

In the merge editor, **Current** is `dev` (loyalty). **Incoming** is `feature/customer-phone`.

## 1. Keep the loyalty tier

Keep Current for every conflict.

`Customer` has `LoyaltyTier` and `CK_Customer_LoyaltyTier`. It does not have `PhoneExtension`. The procedures and `README.md` mention the loyalty tier only.

Commit message:

```text
Merge branch 'feature/customer-phone' into dev

Keep the loyalty tier.
```

## 2. Keep the phone extension

Take Incoming for every conflict.

`Customer` has `PhoneExtension`. It does not have `LoyaltyTier`. The merge can leave `CK_Customer_LoyaltyTier` in the table because that constraint was already on `dev` and was not part of a conflict. Delete that constraint before you build.

The procedures and `README.md` mention the phone extension only.

Commit message:

```text
Merge branch 'feature/customer-phone' into dev

Keep the phone extension.
```

## 3. Keep both columns

Keep both sides, then edit the result so each column appears once.

`Phone` stays as it is. Add both new columns after it:

```sql
    LoyaltyTier NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Customer_LoyaltyTier DEFAULT (N'Standard'),
    PhoneExtension NVARCHAR(10) NULL,
```

Keep this constraint:

```sql
    CONSTRAINT CK_Customer_LoyaltyTier CHECK (LoyaltyTier IN (N'Standard', N'Silver', N'Gold'))
```

Use this parameter order on insert, after `@Phone`:

```sql
    @LoyaltyTier NVARCHAR(20) = N'Standard',
    @PhoneExtension NVARCHAR(10) = NULL,
```

Add both names to the insert column list and the values list, in that same order. On update, add `@LoyaltyTier NVARCHAR(20)` and `@PhoneExtension NVARCHAR(10) = NULL`, and assign both columns. On both get procedures, select `LoyaltyTier` and `PhoneExtension` after `Phone`.

Use this opening paragraph and tables bullet in `README.md`:

```markdown
SQL Server solution for a small sales database. Customers include a loyalty tier of Standard, Silver, or Gold, and an optional phone extension.
```

```markdown
- `src/DbWorkshop.Database/Tables` — Customer (includes LoyaltyTier and PhoneExtension), Category, Product, SalesOrder, SalesOrderLine
```

Commit message:

```text
Merge branch 'feature/customer-phone' into dev

Keep the loyalty tier and the phone extension.
```

## 4. Negotiate the rules

Keep both columns, but change the rules from both branches.

`LoyaltyTier` is optional. `PhoneExtension` is required. Put this after `Phone`:

```sql
    LoyaltyTier NVARCHAR(20) NULL,
    PhoneExtension NVARCHAR(10) NOT NULL,
```

Replace the loyalty check with:

```sql
    CONSTRAINT CK_Customer_LoyaltyTier CHECK (LoyaltyTier IS NULL OR LoyaltyTier IN (N'Standard', N'Silver', N'Gold'))
```

Remove `DF_Customer_LoyaltyTier` if it is still in the file.

Insert parameters after `@Phone`:

```sql
    @LoyaltyTier NVARCHAR(20) = NULL,
    @PhoneExtension NVARCHAR(10),
```

Update parameters after `@Phone`:

```sql
    @LoyaltyTier NVARCHAR(20) = NULL,
    @PhoneExtension NVARCHAR(10),
```

Include both columns in the insert list, the insert values, the update assignments, and both get select lists. `PhoneExtension` has no default, so the insert procedure must pass `@PhoneExtension`.

Use this opening paragraph and tables bullet in `README.md`:

```markdown
SQL Server solution for a small sales database. Loyalty tier is optional. Phone extension is required.
```

```markdown
- `src/DbWorkshop.Database/Tables` — Customer (optional LoyaltyTier, required PhoneExtension), Category, Product, SalesOrder, SalesOrderLine
```

Commit message:

```text
Merge branch 'feature/customer-phone' into dev

Make loyalty tier optional and phone extension required.
```

## 5. Replace both ideas with a note

Do not keep `LoyaltyTier` or `PhoneExtension`. Add an optional note instead.

Put this after `Phone`:

```sql
    CustomerNote NVARCHAR(200) NULL,
```

Remove `DF_Customer_LoyaltyTier`, `CK_Customer_LoyaltyTier`, and `PhoneExtension` if any of them remain.

Insert and update each take this parameter after `@Phone`:

```sql
    @CustomerNote NVARCHAR(200) = NULL,
```

Include `CustomerNote` and `@CustomerNote` in the insert column list, the insert values, the update assignment, and both get select lists.

Use this opening paragraph and tables bullet in `README.md`:

```markdown
SQL Server solution for a small sales database. Customers include an optional note. The loyalty tier and phone extension proposals were not kept.
```

```markdown
- `src/DbWorkshop.Database/Tables` — Customer (includes CustomerNote), Category, Product, SalesOrder, SalesOrderLine
```

Commit message:

```text
Merge branch 'feature/customer-phone' into dev

Replace both customer proposals with an optional note.
```
