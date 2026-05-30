-- ============================================================
-- ASSIGNMENT 04 — SET OPERATORS, CTEs, CONSTRAINTS & CASE
-- BikeStores Database
-- ============================================================


/* ============================================================
Q1.
The marketing team wants a single contact list of everyone in the system
— both staff members and customers.
Build a unified list showing full name and email for all of them.
Make sure no one is accidentally listed twice.
============================================================ */

SELECT
    first_name + ' ' + last_name AS full_name,
    email
FROM sales.customers

UNION

SELECT
    first_name + ' ' + last_name AS full_name,
    email
FROM sales.staffs;



/* ============================================================
Q2.
The logistics team wants to know which states have BOTH
a store location AND customers living there.
Find those states.
============================================================ */

SELECT DISTINCT state
FROM sales.customers
WHERE state IN (SELECT state FROM sales.stores);



/* ============================================================
Q3.
Management wants to identify stores that received zero orders
in the year 2018.
Find the store_ids that appear in sales.stores but did NOT
receive any orders in 2018.
============================================================ */

SELECT store_id
FROM sales.stores
WHERE store_id NOT IN
(
    SELECT store_id
    FROM sales.orders
    WHERE YEAR(order_date) = 2018
);



/* ============================================================
Q4.
The pricing team wants to flag overpriced products.
For each category, find all products whose list_price is
higher than the average list_price of their own category.
Show category_id, product_name, list_price, and the category average.
============================================================ */

WITH avg_cat AS
(
    SELECT
        category_id,
        AVG(list_price) AS avg_price
    FROM production.products
    GROUP BY category_id
)
SELECT
    p.category_id,
    p.product_name,
    p.list_price,
    a.avg_price
FROM production.products p
JOIN avg_cat a
    ON p.category_id = a.category_id
WHERE p.list_price > a.avg_price;



/* ============================================================
Q5.
HR wants to reward the hardest-working staff member.
Find all staff members whose order count is higher than
the average order count across all staff.
Show staff_id and their order_count.
============================================================ */

WITH staff_orders AS
(
    SELECT
        staff_id,
        COUNT(*) AS order_count
    FROM sales.orders
    GROUP BY staff_id
)
SELECT *
FROM staff_orders
WHERE order_count >
(
    SELECT AVG(order_count)
    FROM staff_orders
);



/* ============================================================
Q6.
The finance team needs a yearly performance report per store.
For each store and each year, calculate total revenue.
Then find only the years where a store's revenue
exceeded $1,000,000.
Show store_id, year, and total_revenue.
============================================================ */

WITH revenue_cte AS
(
    SELECT
        o.store_id,
        YEAR(o.order_date) AS order_year,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_revenue
    FROM sales.orders o
    JOIN sales.order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.store_id, YEAR(o.order_date)
)
SELECT *
FROM revenue_cte
WHERE total_revenue > 1000000;



/* ============================================================
Q7.
The business wants to launch a customer loyalty program.
Below is the table structure. Your job is to add the correct constraints:
- Each card must have a unique card number (not auto-generated).
- The card must be linked to a valid customer in sales.customers.
- Points balance cannot be negative.
- Tier must be one of: 'Bronze', 'Silver', or 'Gold'.
- Join date is required and cannot be empty.
- If a customer is deleted, their loyalty card record should also be deleted.
============================================================ */

CREATE TABLE sales.loyalty_cards
(
    card_number INT PRIMARY KEY,
    customer_id INT,
    points INT CHECK (points >= 0),
    tier VARCHAR(10) CHECK (tier IN ('Bronze','Silver','Gold')),
    join_date DATE NOT NULL,

    FOREIGN KEY (customer_id)
    REFERENCES sales.customers(customer_id)
    ON DELETE CASCADE
);



/* ============================================================
Q8.
The operations team realized that some orders in the database have
a shipped_date that is earlier than the order_date, which is impossible.
Add a rule to the table below that prevents this from happening.
============================================================ */

CREATE TABLE test_orders
(
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    shipped_date DATE
);

ALTER TABLE test_orders
ADD CONSTRAINT chk_ship_date
CHECK (shipped_date IS NULL OR shipped_date >= order_date);



/* ============================================================
Q9.
The sales team wants to see how quickly each order was shipped.
Using the difference between shipped_date and order_date:
- 'Fast'     — shipped within 2 days
- 'Normal'   — shipped in 3 to 5 days
- 'Delayed'  — shipped after 5 days
- 'Pending'  — not yet shipped (shipped_date is NULL)
============================================================ */

SELECT
    order_id,
    order_date,
    shipped_date,
    CASE
        WHEN shipped_date IS NULL THEN 'Pending'
        WHEN DATEDIFF(DAY, order_date, shipped_date) <= 2 THEN 'Fast'
        WHEN DATEDIFF(DAY, order_date, shipped_date) BETWEEN 3 AND 5 THEN 'Normal'
        ELSE 'Delayed'
    END AS shipping_speed
FROM sales.orders;



/* ============================================================
Q10.
The warehouse team wants to label stock levels for each product per store.
Using production.stocks:
- 'Out of Stock'  — quantity = 0
- 'Low Stock'     — quantity between 1 and 10
- 'Sufficient'    — quantity between 11 and 50
- 'Well Stocked'  — quantity above 50
============================================================ */

SELECT
    store_id,
    product_id,
    quantity,
    CASE
        WHEN quantity = 0 THEN 'Out of Stock'
        WHEN quantity BETWEEN 1 AND 10 THEN 'Low Stock'
        WHEN quantity BETWEEN 11 AND 50 THEN 'Sufficient'
        ELSE 'Well Stocked'
    END AS stock_status
FROM production.stocks
ORDER BY store_id, quantity;