# Visual Studio merge cheat sheet

Use this to finish the scenario you picked in `student-conflict-scenarios.md`. The instructor has already merged `feature/customer-phone` into `dev` and left the merge in conflict. Stay on `dev`. Do not start another merge.

## Open the conflict

1. Start Visual Studio.
2. Choose **File > Open > Project/Solution** and open `DbWorkshop.slnx`.
3. Check the status bar. The branch name is `dev`.
4. Open **View > Git Changes**.

The conflicted files are listed under **Unmerged Changes**. You should see `README.md`, `dbo.Customer.sql`, and the four `usp_Customer` procedures. If that list is empty, stop and ask the instructor.

## What the two sides mean

| Label | Branch | Contents |
| --- | --- | --- |
| Current | `dev` | Loyalty tier |
| Incoming | `feature/customer-phone` | Phone extension |

## Resolve one file

1. Double-click a file under **Unmerged Changes**. The merge editor opens.
2. Incoming is on one side and Current is on the other. The **Result** pane is the file you will keep.
3. Resolve each conflict with the choice for your scenario:

| Scenario | What to do |
| --- | --- |
| 1. Keep the loyalty tier | Select **Take Current** (`F11`) |
| 2. Keep the phone extension | Select **Take Incoming** (`F10`), then follow the extra cleanup in the scenario |
| 3. Keep both columns | Check both sides, then edit **Result** so the scenario text appears once |
| 4. Negotiate the rules | Check both sides, then replace the result with the scenario text |
| 5. Replace both ideas with a note | Clear both new columns in **Result** and type the `CustomerNote` text from the scenario |

Checking both sides only stacks the two edits. SQL can end up with a missing comma, a duplicate column, or a constraint whose column was removed. Read **Result** before you accept it.

4. Select **Accept Merge**.
5. Repeat for all six files.

For scenarios 1 and 2, Visual Studio 2026 version 18.11 or later can resolve every file at once. Right-click **Unmerged Changes** and choose **Keep All Current** (scenario 1) or **Take All Incoming** (scenario 2). Scenario 2 still needs the loyalty constraint removed from `dbo.Customer.sql`.

## Check the result

1. Press `Ctrl+Shift+F` and search the solution for `<<<<<<<`. There should be no matches.
2. Choose **Build > Build Solution**. Fix any error in the six files, then build again.
3. Compare the customer table, the four procedures, and the opening of `README.md` with the scenario you picked.

## Commit the merge

1. Return to **Git Changes**.
2. Leave the merge subject as `Merge branch 'feature/customer-phone' into dev`.
3. Add the second line from your scenario.
4. Select **Commit**.

The branch stays `dev`. **Git Changes** no longer shows unmerged files. `main` is unchanged.
