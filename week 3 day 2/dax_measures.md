# Week 3 — Day 2: DAX Basics

## Model assumptions

These examples use the Olist tables from the Power BI project:

- `olist_orders_dataset`
- `olist_order_items_dataset`
- `olist_customers_dataset`
- `olist_products_dataset`

They assume a relationship from `olist_orders_dataset[order_id]` (one) to
`olist_order_items_dataset[order_id]` (many), and a relationship from
`olist_customers_dataset[customer_id]` (one) to
`olist_orders_dataset[customer_id]` (many).

Create a proper Date table and relate it to the orders table using the purchase
date before using the YTD measure. Adjust table or column names if the model
uses different names.

> **Important data limitation:** The Olist order-items data contains `price` and
> `freight_value`, but does not provide product cost. Therefore, a genuine
> profit or profit-margin calculation cannot be calculated from the available
> fields alone. The profit-margin expression below is a template and requires
> a real cost column from another source.

---

## 1. Total Sales — Measure

```dax
Total Sales =
SUM ( olist_order_items_dataset[price] )
```

**Explanation:** Adds the item price values in the current filter context.
If a report user selects a product category, month, or customer segment, the
measure recalculates for the selected data.

**Business use:** Shows sales value in KPI cards, charts, and category reports.

**Note:** This is item-price revenue before any refund or cancellation adjustment.
For a paid-orders-only business metric, filter using the appropriate payment
or order-status logic in the model.

## 2. Sales YTD — Measure using DATESYTD()

```dax
Sales YTD =
CALCULATE (
    [Total Sales],
    DATESYTD ( 'Date'[Date] )
)
```

**Explanation:**
- `[Total Sales]` is the measure being calculated.
- `DATESYTD('Date'[Date])` returns dates from the beginning of the year through
  the current date in the filter context.
- `CALCULATE()` evaluates the measure using that date filter.

**Business use:** Tracks sales accumulated from the start of the year to the
selected date.

**Requirement:** A continuous Date table named `'Date'`, marked as a Date table,
with an active relationship to the relevant order purchase date.

## 3. Running Total Sales — Measure

```dax
Running Total Sales =
CALCULATE (
    [Total Sales],
    FILTER (
        ALL ( 'Date'[Date] ),
        'Date'[Date] <= MAX ( 'Date'[Date] )
    )
)
```

**Explanation:** Removes the current date filter, then reapplies all dates up
to and including the latest date in the current visual context. This creates
a cumulative total over time.

**Business use:** A cumulative sales line chart showing how sales build over
the selected period.

### Where EARLIER() fits

`EARLIER()` is mainly used in calculated columns when a nested row context needs
to refer back to an outer row context. It is not the normal function for a
dynamic running-total measure. The measure above is the recommended dynamic
running-total pattern.

An `EARLIER()` running-total calculated column requires a suitable date column
in the same table. For example, after creating a `Purchase Date` calculated
column in the order-items table using `RELATED()`, this pattern can be used:

```dax
Running Total Sales Column =
CALCULATE (
    SUM ( olist_order_items_dataset[price] ),
    FILTER (
        olist_order_items_dataset,
        olist_order_items_dataset[Purchase Date]
            <= EARLIER ( olist_order_items_dataset[Purchase Date] )
    )
)
```

This is a stored, row-by-row calculated column, not a slicer-responsive measure.
Rows with the same purchase date receive the same date-level cumulative value.
Use the measure above for interactive reporting.

## 4. Profit Margin % — Calculated column template

```dax
Profit Margin % =
DIVIDE (
    olist_order_items_dataset[price]
        - olist_order_items_dataset[cost],
    olist_order_items_dataset[price],
    0
)
```

**Explanation:** Calculates `(selling price - cost) / selling price` for each
row. `DIVIDE()` safely returns 0 when the denominator is zero.

**Data requirement:** This formula will work only if a valid `cost` column is
added to the order-items table (or brought in from a related cost table).
The current Olist dataset does not include product cost, so do not create or
report this as a real profit margin until cost data is available.

## 5. Total Customers — Measure

```dax
Total Customers =
DISTINCTCOUNT ( olist_customers_dataset[customer_unique_id] )
```

**Explanation:** Counts each unique customer once, even if the customer placed
multiple orders. The measure responds to the filters that reach the customer
table through the model relationships.

**Business use:** Tracks the customer base and supports customer segmentation.




