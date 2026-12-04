# CIA Research Activity – SQL Aggregations

**Topic:** Five Business KPIs Using SQL GROUP BY on a Retail Sales Dataset

## 1. Total Revenue by Product Category

**Business Value:** Helps management identify which product categories generate the highest revenue. This supports product performance analysis, inventory planning, and sales strategy decisions.

**SQL Concept:** `SUM()` with `GROUP BY`

```sql
SELECT
    product_category,
    SUM(quantity_sold * unit_price) AS total_revenue
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC;
```

## 2. Average Order Value (AOV) by Store

**Business Value:** Identifies stores with higher average customer spending. This helps management compare store performance and develop targeted marketing strategies.

**SQL Concept:** `AVG()` with `GROUP BY`

```sql
SELECT
    store_id,
    AVG(order_total) AS avg_order_value
FROM sales
GROUP BY store_id;
```

*Note: If the sales table contains multiple line items per order, order totals should first be calculated using `order_id` before calculating the average order value.*

## 3. Top-Selling Products by Quantity (Last 30 Days)

**Business Value:** Identifies the most popular products based on sales quantity. This helps businesses plan inventory, avoid stock shortages, and identify products suitable for promotions.

**SQL Concept:** `SUM()`, `WHERE`, `GROUP BY`, and `ORDER BY`

```sql
SELECT
    product_name,
    SUM(quantity_sold) AS total_quantity_sold
FROM sales
WHERE sales_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;
```

## 4. Discount Impact on Revenue by Week

**Business Value:** Helps management evaluate how discounts affect gross and net revenue. This supports better pricing decisions and discount strategy evaluation.

**SQL Concept:** `SUM()` with `GROUP BY`

```sql
SELECT
    DATE_TRUNC('week', sales_date) AS sales_week,
    SUM(discount_amount) AS total_discount_given,
    SUM(quantity_sold * unit_price) AS gross_revenue,
    SUM(quantity_sold * (unit_price - discount_amount)) AS net_revenue
FROM sales
GROUP BY DATE_TRUNC('week', sales_date)
ORDER BY sales_week;
```

## 5. Customer Purchase Frequency by Segment

**Business Value:** Helps identify customer purchasing patterns and distinguish frequent buyers from occasional customers. This supports customer segmentation, loyalty programmes, and targeted retention strategies.

**SQL Concept:** `COUNT()` with `GROUP BY`

```sql
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS purchase_frequency
FROM sales
GROUP BY customer_id
ORDER BY purchase_frequency DESC;
```

## Key Learnings

- Aggregate functions such as `SUM()`, `AVG()`, and `COUNT()` help calculate important business metrics.
- `GROUP BY` summarises transactional data into meaningful business categories.
- `ORDER BY` helps rank business performance.
- `WHERE` filters records before aggregation.
- SQL aggregations help organisations make data-driven business decisions.

**Conclusion:**

This research demonstrates how SQL aggregation techniques can be applied to retail sales data to calculate business KPIs, understand customer behaviour, evaluate product performance, and support management decision-making.