# Retail Sales and Inventory Management (SQL Project)

A practical beginner-friendly **MySQL 8.0** project for managing a small retail store. It tracks products, suppliers, customers, orders, order items, and stock movements.

## Business problem

A store needs to know what it sells, who buys it, which products are running low, and how much revenue it earns. This database keeps that information in related tables and provides reports for day-to-day decisions.

## Database tables

- `suppliers` — supplier contact details
- `products` — product catalogue, price, and current stock
- `customers` — customer information
- `orders` — customer purchases and order status
- `order_items` — products and quantities within each order
- `stock_movements` — records of stock received or adjusted

## Run the project

Run these files in order in MySQL Workbench or the MySQL command-line client:

1. `schema.sql` — creates the database and tables.
2. `sample_data.sql` — inserts realistic sample records.
3. `reports.sql` — runs sales, inventory, and customer reports.

Command-line example:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < reports.sql
```

## Reports included

- Total revenue and number of orders
- Best-selling products by quantity
- Revenue by product category
- Customers and their total spending
- Orders with customer details
- Products below the reorder level
- Products that have never been ordered
- Monthly sales summary
- Average order value

## SQL concepts demonstrated

Database and table creation, primary and foreign keys, constraints, INSERT, UPDATE, JOIN, LEFT JOIN, GROUP BY, HAVING, aggregate functions, subqueries, CASE expressions, and views.

## Notes

- Built for MySQL 8.0+.
- The sample data is fictional.
- The reports are read-only; they do not change stock automatically when an order is inserted.
