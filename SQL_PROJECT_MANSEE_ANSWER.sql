
-- USE ECOMMERCE1;
-- ----------------------------------------------------------------------------
-- QUE 1:	Calculate the total revenue generated per month.

SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY month
ORDER BY month;
-- ------------------------------------------------------------------------
-- QUE  2.	Find the top 5 best-selling products by quantity.

SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC
LIMIT 5;

 -- --------------------------------------------------------------
 -- QUE 3 Customers Who Never Placed an Order
 
 SELECT C.CUSTOMER_ID , C.NAME FROM CUSTOMERS AS C LEFT JOIN 
 ORDERS AS O ON C.CUSTOMER_ID = O.CUSTOMER_ID WHERE O.ORDER_ID IS NULL;
 
 
 -- ---------------------------------------------------------------------
-- QUE 4.	Calculate the average order value (AOV) per customer.

SELECT 
    customer_id,
    AVG(total_amount) AS avg_order_value
FROM orders
GROUP BY customer_id;


-- ------------------------------------------------------------------------

-- QUE 5 Supplier Providing Most Products

SELECT 
    supplier_id,
    COUNT(*) AS total_products
FROM products
GROUP BY supplier_id
ORDER BY total_products DESC
LIMIT 1;
-- ---------------------------------------------------------------------
-- QUE 6.	List orders that include more than 3 different products.

SELECT order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id)>3;

-- -----------------------------------------------------------------------------
 -- QUE 7.	Find the month with the highest sales revenue.
 
 SELECT MONTH(order_date) AS month,
   SUM(TOTAL_AMOUNT) AS total_revenue  
 FROM orders  
 GROUP BY MONTH(order_date)
 ORDER BY total_revenue DESC
 LIMIT 1;
 
 
 -- ------------------------------------------------------------------------------
--  QUE 8.	Identify products that have never been ordered.

SELECT P.PRODUCT_NAME,
 O.PRODUCT_ID
 FROM PRODUCTS AS P LEFT JOIN ORDER_ITEMS AS O 
ON P.PRODUCT_ID = O.PRODUCT_ID
WHERE O.PRODUCT_ID IS NULL;

-- --------------------------------------------------------------------
-- QUE 9.	Calculate the total spending of each customer.

SELECT CUSTOMER_ID ,
SUM(TOTAL_AMOUNT) AS TOTAL_SPENDING 
FROM ORDERS
 GROUP BY CUSTOMER_ID;
 
--  ------------------------------------------------------------------------
-- QUE 10.	Find the most valuable customer (highest total spending).

SELECT C.CUSTOMER_ID,
 C.NAME , 
 SUM(O.TOTAL_AMOUNT) AS TOTAL_SPEND
 FROM ORDERS AS O JOIN CUSTOMERS AS C 
 ON O.CUSTOMER_ID = C.CUSTOMER_ID 
GROUP BY C.CUSTOMER_ID  ORDER BY TOTAL_SPEND DESC LIMIT 1;
