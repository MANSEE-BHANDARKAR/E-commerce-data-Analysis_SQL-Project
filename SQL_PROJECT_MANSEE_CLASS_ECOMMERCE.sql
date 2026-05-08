create database Ecommerce1;
use Ecommerce1;
-- -----------------------------------------------------------------------------------
-- TABLE 1: •	customers: customer_id (PK), name, email, registration_date

create table customers(customer_id int primary key,
name varchar(30),
email varchar(40),
registration_date date );
select * from customers;
INSERT INTO customers (customer_id, name, email, registration_date) VALUES
(1, 'Ravi Kumar', 'ravi.kumar@gmail.com', '2023-01-15'),
(2, 'Priya Sharma', 'priya.sharma@yahoo.com', '2023-02-10'),
(3, 'Amit Patel', 'amit.patel@gmail.com', '2023-03-05'),
(4, 'Sneha Deshmukh', 'sneha.deshmukh@gmail.com', '2023-03-20'),
(5, 'Rahul Verma', 'rahul.verma@hotmail.com', '2023-04-12'),
(6, 'Neha Gupta', 'neha.gupta@gmail.com', '2023-05-01'),
(7, 'Karan Mehta', 'karan.mehta@yahoo.com', '2023-06-18'),
(8, 'Pooja Singh', 'pooja.singh@gmail.com', '2023-07-25'),
(9, 'Arjun Nair', 'arjun.nair@gmail.com', '2023-08-09'),
(10, 'Meera Iyer', 'meera.iyer@hotmail.com', '2023-09-30'),
(11, 'Suresh Reddy', 'suresh.reddy@gmail.com', '2023-10-05'),
(12, 'Kavita Joshi', 'kavita.joshi@yahoo.com', '2023-10-18'),
(13, 'Ankit Agarwal', 'ankit.agarwal@gmail.com', '2023-11-02'),
(14, 'Divya Kapoor', 'divya.kapoor@hotmail.com', '2023-11-15'),
(15, 'Mohit Bansal', 'mohit.bansal@gmail.com', '2023-12-01'),
(16, 'Ritu Saxena', 'ritu.saxena@yahoo.com', '2023-12-20'),
(17, 'Nikhil Jain', 'nikhil.jain@gmail.com', '2024-01-08'),
(18, 'Ayesha Khan', 'ayesha.khan@gmail.com', '2024-01-22'),
(19, 'Vikram Singh', 'vikram.singh@hotmail.com', '2024-02-10'),
(20, 'Shreya Ghosh', 'shreya.ghosh@gmail.com', '2024-02-25'),
(21, 'Manish Tiwari', 'manish.tiwari@yahoo.com', '2024-03-05'),
(22, 'Rohan Das', 'rohan.das@gmail.com', '2024-03-18'),
(23, 'Komal Choudhary', 'komal.choudhary@gmail.com', '2024-04-02'),
(24, 'Aditya Kulkarni', 'aditya.kulkarni@gmail.com', '2024-04-15'),
(25, 'Tanvi Patil', 'tanvi.patil@hotmail.com', '2024-05-01'),
(26, 'Harsh Vardhan', 'harsh.vardhan@gmail.com', '2024-05-20'),
(27, 'Pankaj Yadav', 'pankaj.yadav@yahoo.com', '2024-06-10'),
(28, 'Isha Malhotra', 'isha.malhotra@gmail.com', '2024-06-25'),
(29, 'Deepak Chatterjee', 'deepak.chatterjee@gmail.com', '2024-07-05'),
(30, 'Nisha Shetty', 'nisha.shetty@hotmail.com', '2024-07-20');

-- -----------------------------------------------------------------------------
-- TABLE 2: •products: product_id (PK), product_name, category, price, supplier_id (FK)

create table products(product_id int primary key,
		product_name varchar(20),
		category varchar(20),
		price DECIMAL, supplier_id int , 
		CONSTRAINT fk_supplier FOREIGN KEY (supplier_id) REFERENCES SUPPLIERS(SUPPLIERS_id) );
SELECT * FROM products;
INSERT INTO products (product_id, product_name, category, price, supplier_id) VALUES
(1, 'Parle-G Biscuits', 'Snacks', 10, 1),
(2, 'Good Day Biscuits', 'Snacks', 30, 2),
(3, 'Lays Chips', 'Snacks', 20, 3),
(4, 'Kurkure Masala', 'Snacks', 20, 4),
(5, 'Maggi Noodles', 'Instant Food', 15, 5),
(6, 'Yippee Noodles', 'Instant Food', 20, 6),
(7, 'Amul Milk', 'Dairy', 30, 7),
(8, 'Amul Butter', 'Dairy', 55, 8),
(9, 'Amul Cheese', 'Dairy', 120, 9),
(10, 'Coca Cola', 'Beverages', 40, 10),
(11, 'Pepsi', 'Beverages', 40, 11),
(12, 'Red Bull', 'Beverages', 125, 12),
(13, 'Tropicana Juice', 'Beverages', 60, 13),
(14, 'Real Mango Juice', 'Beverages', 70, 14),
(15, 'Tata Salt', 'Groceries', 25, 15),
(16, 'Aashirvaad Atta', 'Groceries', 250, 16),
(17, 'Sunflower Oil', 'Groceries', 180, 17),
(18, 'Basmati Rice', 'Groceries', 500, 18),
(19, 'Surf Excel', 'Household', 120, 19),
(20, 'Vim Liquid', 'Household', 60, 20),
(21, 'Harpic Cleaner', 'Household', 85, 21),
(22, 'Colgate Toothpaste', 'Personal Care', 90, 22),
(23, 'Lux Soap', 'Personal Care', 35, 23),
(24, 'Dove Shampoo', 'Personal Care', 180, 24),
(25, 'Dettol Handwash', 'Personal Care', 99, 25),
(26, 'Britannia Bread', 'Bakery', 40, 26),
(27, 'Marie Gold Biscuits', 'Snacks', 25, 27),
(28, 'Hide & Seek Cookies', 'Snacks', 35, 28),
(29, 'Bru Coffee', 'Beverages', 150, 29),
(30, 'Nescafe Coffee', 'Beverages', 170, 30);


-- ----------------------------------------------------------------------
-- TABLE 3:•	suppliers: suppliers_id (PK), supplier_name, contact_email

CREATE TABLE suppliers(suppliers_id int PRIMARY KEY,
 Supplier_name varchar(30),
 contact_email varchar(30));
SELECT * FROM SUPPLIERS;
INSERT INTO suppliers (suppliers_id, supplier_name, contact_email) VALUES
(1, 'Ravi Supplies', 'ravi.supplies@gmail.com'),
(2, 'Priya Traders', 'priya.traders@gmail.com'),
(3, 'Amit Distributors', 'amit.dist@gmail.com'),
(4, 'Sneha Enterprises', 'sneha.ent@gmail.com'),
(5, 'Rahul Wholesale', 'rahul.wholesale@gmail.com'),
(6, 'Neha Suppliers', 'neha.suppliers@gmail.com'),
(7, 'Karan Traders', 'karan.traders@gmail.com'),
(8, 'Pooja Distributors', 'pooja.dist@gmail.com'),
(9, 'Arjun Enterprises', 'arjun.ent@gmail.com'),
(10, 'Meera Wholesale', 'meera.wholesale@gmail.com'),
(11, 'Suresh Suppliers', 'suresh.suppliers@gmail.com'),
(12, 'Kavita Traders', 'kavita.traders@gmail.com'),
(13, 'Ankit Distributors', 'ankit.dist@gmail.com'),
(14, 'Divya Enterprises', 'divya.ent@gmail.com'),
(15, 'Mohit Wholesale', 'mohit.wholesale@gmail.com'),
(16, 'Ritu Suppliers', 'ritu.suppliers@gmail.com'),
(17, 'Nikhil Traders', 'nikhil.traders@gmail.com'),
(18, 'Ayesha Distributors', 'ayesha.dist@gmail.com'),
(19, 'Vikram Enterprises', 'vikram.ent@gmail.com'),
(20, 'Shreya Wholesale', 'shreya.wholesale@gmail.com'),
(21, 'Manish Suppliers', 'manish.suppliers@gmail.com'),
(22, 'Rohan Traders', 'rohan.traders@gmail.com'),
(23, 'Komal Distributors', 'komal.dist@gmail.com'),
(24, 'Aditya Enterprises', 'aditya.ent@gmail.com'),
(25, 'Tanvi Wholesale', 'tanvi.wholesale@gmail.com'),
(26, 'Harsh Suppliers', 'harsh.suppliers@gmail.com'),
(27, 'Pankaj Traders', 'pankaj.traders@gmail.com'),
(28, 'Isha Distributors', 'isha.dist@gmail.com'),
(29, 'Deepak Enterprises', 'deepak.ent@gmail.com'),
(30, 'Nisha Wholesale', 'nisha.wholesale@gmail.com');



-- -----------------------------------------------------------------------
-- table 4•	orders: order_id (PK), customer_id (FK), order_date, total_amount

create table orders
(order_id int primary key, 
customer_id int,
order_date date,
total_amount DECIMAL , 
constraint fk_orders FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(CUSTOMER_ID)
);
SELECT * FROM ORDERS;
INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(1, 1, '2024-01-05', 150),
(2, 2, '2024-01-06', 220),
(3, 3, '2024-01-07', 90),
(4, 4, '2024-01-08', 310),
(5, 5, '2024-01-09', 180),
(6, 6, '2024-01-10', 250),
(7, 7, '2024-01-11', 120),
(8, 8, '2024-01-12', 400),
(9, 9, '2024-01-13', 160),
(10, 10, '2024-01-14', 280),
(11, 11, '2024-01-15', 320),
(12, 12, '2024-01-16', 210),
(13, 13, '2024-01-17', 140),
(14, 14, '2024-01-18', 360),
(15, 15, '2024-01-19', 100),
(16, 16, '2024-01-20', 260),
(17, 17, '2024-01-21', 190),
(18, 18, '2024-01-22', 300),
(19, 19, '2024-01-23', 200),
(20, 20, '2024-01-24', 420),
(21, 21, '2024-01-25', 135),
(22, 22, '2024-01-26', 290),
(23, 23, '2024-01-27', 170),
(24, 24, '2024-01-28', 340),
(25, 25, '2024-01-29', 280),
(26, 26, '2024-01-30', 160),
(27, 27, '2024-01-31', 375),
(28, 28, '2024-02-01', 220),
(29, 29, '2024-02-02', 195),
(30, 30, '2024-02-03', 410);




-- ------------------------------------------------------------------------------
-- TABLE 5:•	order_items: order_item_id (PK), order_id (FK), product_id (FK), quantity, unit_price

CREATE TABLE ORDER_ITEMS(order_item_id int primary key ,
order_id int,
 product_id int,
 quantity int,
 unit_price DECIMAL,
 constraint fk_ord Foreign key (order_id) references orders(order_id),
 constraint fk_prod foreign key (product_id) references products(PRODUCT_id));
 
 SELECT * FROM ORDER_ITEMS;
 INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 2, 10),
(2, 1, 2, 1, 30),
(3, 2, 3, 3, 20),
(4, 2, 16, 1, 250),
(5, 3, 5, 2, 15),
(6, 4, 9, 1, 120),
(7, 4, 10, 2, 40),
(8, 5, 7, 3, 30),
(9, 6, 19, 1, 120),
(10, 6, 20, 2, 60),
(11, 7, 6, 2, 20),
(12, 8, 18, 1, 500),
(13, 8, 13, 2, 60),
(14, 9, 15, 2, 25),
(15, 10, 29, 1, 150),
(16, 10, 30, 1, 170),
(17, 11, 18, 1, 500),
(18, 12, 23, 3, 35),
(19, 13, 22, 1, 90),
(20, 14, 12, 2, 125),
(21, 15, 28, 2, 35),
(22, 16, 17, 1, 180),
(23, 17, 2, 3, 30),
(24, 18, 25, 2, 99),
(25, 19, 21, 1, 85),
(26, 20, 14, 3, 70),
(27, 21, 11, 2, 40),
(28, 22, 27, 3, 25),
(29, 23, 26, 2, 40),
(30, 24, 24, 1, 180);

-----------------------------------------------------------------------
