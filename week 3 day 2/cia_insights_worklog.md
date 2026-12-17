# Week 3 — Day 2: CIA learning notes

## DAX measure vs calculated column

Preparation notes to review alongside the CIA session:

- A calculated column is evaluated for each row and stored in the model.
- A measure is evaluated when a visual requests it and responds to filter
  context.
- Calculated columns are useful for row-level attributes; measures are useful
  for aggregations and dynamic KPIs.
- Example calculated-column use: margin per item, provided valid cost data
  exists.
- Example measure use: total sales, which changes with report filters.

## Common DAX functions for financial reporting

Functions worth researching and practising:

- `SUM()` and `SUMX()` for totals and row-wise expressions.
- `CALCULATE()` to modify filter context.
- `DIVIDE()` for safe ratios such as margin percentage.
- `DATESYTD()` and `TOTALYTD()` for year-to-date reporting.
- `DATEADD()` and `SAMEPERIODLASTYEAR()` for period comparisons.
- `FILTER()` and `ALL()` for cumulative totals and custom filter logic.

