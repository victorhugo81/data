# Power Query in Excel

Sample data for [Power Query in Excel: Clean and Combine Data Without Formulas](https://victorhugosolis.com/posts/power-query-excel-clean-combine-data/).

## Files

| File | Rows | Description |
|---|---|---|
| `sales/sales-2026-01.csv` | 12 + 1 blank | January orders |
| `sales/sales-2026-02.csv` | 9 | February orders, with order 1016 exported twice |
| `sales/sales-2026-03.csv` | 11 + 1 blank | March orders, which repeat order 1020 from February |
| `new-month/sales-2026-04.csv` | 4 | April orders, to drop into the `sales` folder when you test **Refresh** |
| `products.csv` | 6 | Each product's category and unit price (same as in `excel-for-data-analysis/`) |
| `targets.csv` | 4 | Monthly sales targets per region in a wide layout (one column per month), for the Unpivot example |

The monthly files are a messy version of the 30 orders in [`excel-for-data-analysis/sales-data.csv`](../excel-for-data-analysis/sales-data.csv): extra spaces, inconsistent capitalization, blank rows, duplicate orders, and an empty `Notes` column. The messiness is intentional; don't fix the files by hand. After the cleaning steps in the guide you get the same 30 orders and 30,420 in revenue.

Put the three files from `sales/` in a folder of their own (for example `C:\Data\sales`), with nothing else in it, and keep `sales-2026-04.csv` somewhere else until the Refresh step.
