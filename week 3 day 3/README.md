# Week 3 — Day 3: Excel for Analysis

## Project
**Business scenario:** Indian ecommerce sales performance analysis  
**Dataset:** Synthetic training data containing 600 orders across four regions, ten products, five categories and four sales channels for FY2025.  
**Currency:** INR. The records are generated for learning and do not represent a real company.

## Learning objective
Use Excel PivotTables and Power Query for business data analysis and automated reporting.

## Deliverables
- `Week_3_Day_3_Excel_Analysis.xlsx` — sales data, KPI calculations, dashboard, summary tables, Power Query guide and PivotTable instructions.
- `ecommerce_sales.csv` — source data.
- `combine_monthly_csvs.pq` — Power Query M example for combining monthly CSV files.
- `work_log.md` — CIA insights and work log.

## Analysis included
- Revenue, cost, profit and profit margin by region, product and quarter.
- Quarter-over-quarter growth calculation guidance.
- Dashboard dropdown filters for region, quarter and category.
- Revenue charts and KPI threshold conditional formatting.
- Power Query folder import, data cleaning, type conversion, derived Year/Quarter and refresh workflow.

## Important Excel completion step
The workbook contains pivot-style summary tables and a dynamic formula-driven dashboard. To demonstrate *native* Excel PivotTables, calculated fields, PivotCharts and slicers, follow the `PivotTable_Steps` sheet in the workbook using desktop Excel. The workbook-generation library does not embed native Excel PivotTable caches or slicer objects.

## How to use
1. Open the workbook in Microsoft Excel.
2. Review `Sales_Data`, `Dashboard`, `Pivot_Summaries` and `KPI_Calculations`.
3. Follow `Power_Query_Guide` to connect a folder containing monthly CSV files and paste/use the M code in `combine_monthly_csvs.pq`.
4. Follow `PivotTable_Steps` to create native PivotTables and slicers.
5. Save the workbook after completing the native Excel objects.

## Git
```bash
git checkout -b feature/week-3-day-3
git add .
git commit -m "feat: excel-analysis week-3-day-3 complete"
git push origin feature/week-3-day-3
```

Then open a Pull Request from `feature/week-3-day-3` into the repository's target branch and paste the PR description from `pull_request_description.md`.
