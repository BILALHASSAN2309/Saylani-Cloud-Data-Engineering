--  ASSIGNMENT 01 — Querying, Sorting & Filtering
--  Database : BikeStores
--  Topics   : SELECT, WHERE, ORDER BY, TOP/OFFSET-FETCH,
--             DISTINCT, AND / OR


--  Question 1 — SELECT & WHERE
--  Retrieve the first name, last name, city, and phone number
--  of all customers who live in the state of 'CA' (California)
--  and have a phone number on record.
--ANS:
SELECT FIRST_NAME,LAST_NAME,CITY,PHONE
FROM SALES.CUSTOMERS
WHERE 
 STATE='CA'AND PHONE IS NOT NULL
 ORDER BY FIRST_NAME ;

 ---  Question 2 — ORDER BY (Multiple Columns)
--  Fetch the product_id, product_name, model_year, and
--  list_price of all products.
--  Sort the results by model_year in descending order, and
--  within the same year sort by list_price in ascending order.
--ANS:
     SELECT PRODUCT_ID,PRODUCT_NAME,MODEL_YEAR,LIST_PRICE
     FROM PRODUCTION.PRODUCTS
     ORDER BY MODEL_YEAR DESC ,LIST_PRICE ASC;


--  Question 3 — TOP N & TOP PERCENT
--  a) Return the top 5 most expensive products showing only
--     product_name and list_price.
--  b) Return the top 5% of cheapest products (all columns).
--     How many rows does the 5% result return? Add the row
--     count as a comment in your answer.
--ANS:
--PART A:
SELECT TOP 5 PRODUCT_NAME,LIST_PRICE 
FROM PRODUCTION.PRODUCTS
ORDER BY LIST_PRICE DESC ;
 --PART B : 
 SELECT TOP 5 PERCENT PRODUCT_NAME,LIST_PRICE 
 FROM PRODUCTION.PRODUCTS
 ORDER BY LIST_PRICE ASC;


--  Question 4 — OFFSET & FETCH (Pagination)
--  The sales team wants to browse products page by page,
--  10 products per page, sorted by list_price descending.
--  Write queries to return:
--    a) Page 1  (rows  1 – 10)
--    b) Page 2  (rows 11 – 20)
--    c) Page 3  (rows 21 – 30)
----ANS:
--PAGE 1:
SELECT * FROM PRODUCTION.PRODUCTS 
ORDER BY LIST_PRICE DESC 
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY ;

--PAGE 2:
SELECT * FROM PRODUCTION.PRODUCTS 
ORDER BY LIST_PRICE DESC 
OFFSET 10 ROWS 
FETCH NEXT 10 ROWS ONLY ;

-- PAGE 3:
SELECT * FROM PRODUCTION.PRODUCTS 
ORDER BY LIST_PRICE DESC 
OFFSET 20 ROWS 
FETCH NEXT 10 ROWS ONLY ;


 --Question 5 — DISTINCT
--  a) List all unique states in which BikeStores has customers.
--     Sort the result alphabetically.
--  b) List every unique combination of state and city,
--     sorted by state then city (both ascending).
--  c) How many unique model years exist in the products table?
--     (Retrieve the distinct values; count them manually or
--     use COUNT — your choice.)
--ANS:
--PART 1:
SELECT DISTINCT STATE
FROM SALES.CUSTOMERS
ORDER BY STATE;

--PART 2:
SELECT DISTINCT STATE,CITY 
FROM SALES.CUSTOMERS
ORDER BY STATE ASC,CITY ASC; 


--PART 3:
SELECT COUNT (DISTINCT MODEL_YEAR ) 
AS TOTAL_DISTINCT_YEAR
FROM PRODUCTION.PRODUCTS  -- Count of unique model years

SELECT DISTINCT MODEL_YEAR AS UNIQUE_YEARS
FROM PRODUCTION.PRODUCTS  -- List of unique model years

-- SO THERE ARE TOTAL 4 DISTINT YEARS


--  Question 6 — Logical Operators (AND / OR)
--  Write a single query that returns the product_id,
--  product_name, brand_id, category_id, and list_price for
--  products that meet ALL of the following conditions:
--    • list_price is between $500 and $1500 (inclusive)
--    • model_year is 2019 OR 2020
--  Sort the results by list_price ascending.
--  Hint: use parentheses to control the order of evaluation.
--ANS:
SELECT PRODUCT_ID,PRODUCT_NAME,BRAND_ID,CATEGORY_ID,LIST_PRICE
FROM PRODUCTION.PRODUCTS
WHERE
(LIST_PRICE>=500 AND LIST_PRICE<=1500) AND (MODEL_YEAR=2019 OR MODEL_YEAR=2020)
ORDER BY LIST_PRICE ASC;


-- NAME: MUHAMMAD BILAL HASSAN
--R.no: 853415








