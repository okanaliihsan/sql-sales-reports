# Sales Reports in SQL Server

A small demo of the kind of reporting work I do: turning raw sales tables into answers a business can act on.

## What's inside

| File | What it does |
|---|---|
| `setup.sql` | Creates 4 tables (Customers, Products, Orders, OrderItems) with keys and constraints, and loads sample data |
| `reports.sql` | 10 report queries, each commented with the business question it answers |

## The reports

1. Revenue per customer, including customers who never ordered
2. Revenue and units sold per category
3. Products that have never been ordered
4. Customers who signed up but never ordered
5. Monthly revenue with a running total
6. Best-selling product in each category
7. Average order value
8. Repeat customers
9. Revenue by city
10. Each customer's first and most recent order

## Techniques used

- `INNER JOIN` and `LEFT JOIN` across 3–4 tables
- `GROUP BY` with `HAVING`
- `NOT EXISTS` subqueries for "never ordered" checks
- Common table expressions (`WITH`)
- Window functions: `SUM() OVER` for running totals, `RANK() OVER (PARTITION BY ...)` for top-per-group

## Sample results

Revenue per category:

| Category | Units sold | Revenue |
|---|---|---|
| Electronics | 13 | 777.00 |
| Home Office | 7 | 747.00 |
| Stationery | 24 | 171.00 |

Monthly revenue with running total:

| Month | Revenue | Running total |
|---|---|---|
| 2025-06 | 278.50 | 278.50 |
| 2025-07 | 528.50 | 807.00 |
| 2025-08 | 356.00 | 1,163.00 |
| 2025-09 | 532.00 | 1,695.00 |

## How to run

1. Open SQL Server Management Studio (or Azure Data Studio) and connect to any database.
2. Run `setup.sql`.
3. Run the queries in `reports.sql` one by one.

The sample data is made up and includes a product nobody bought and a customer with no orders, so the "never ordered" reports return real results.
