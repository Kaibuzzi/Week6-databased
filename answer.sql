
/*
=========================================================
WEEK 6 ASSIGNMENT: SQL JOINS AND RELATIONSHIPS
=========================================================

Student Name: [Enter Your Full Name]
Course: Database Management
Database: Classic Models
Assignment: Week 6

Description:
This assignment demonstrates the use of INNER JOIN,
LEFT JOIN, and RIGHT JOIN to retrieve related information
from multiple tables in a MySQL database.

=========================================================
DATABASE SETUP
=========================================================
*/

-- Select the Classic Models database
USE classicmodels;


/*
=========================================================
QUESTION 1: INNER JOIN - EMPLOYEES AND OFFICES
=========================================================

Task:
Retrieve the following employee information:
- firstName
- lastName
- email
- officeCode

Use INNER JOIN to combine employees and offices
using the officeCode column.

*/

SELECT
    employees.firstName,
    employees.lastName,
    employees.email,
    employees.officeCode
FROM employees
INNER JOIN offices
    ON employees.officeCode = offices.officeCode;


/*
=========================================================
QUESTION 2: LEFT JOIN - PRODUCTS AND PRODUCT LINES
=========================================================

Task:
Retrieve the following product information:
- productName
- productVendor
- productLine

Use LEFT JOIN to combine products and productlines
using the productLine column.

*/

SELECT
    products.productName,
    products.productVendor,
    products.productLine
FROM products
LEFT JOIN productlines
    ON products.productLine = productlines.productLine;


/*
=========================================================
QUESTION 3: RIGHT JOIN - CUSTOMERS AND ORDERS
=========================================================

Task:
Retrieve the following order information:
- orderDate
- shippedDate
- status
- customerNumber

Use RIGHT JOIN to combine customers and orders
using the customerNumber column.

Display only the first 10 orders.

*/

SELECT
    orders.orderDate,
    orders.shippedDate,
    orders.status,
    orders.customerNumber
FROM customers
RIGHT JOIN orders
    ON customers.customerNumber = orders.customerNumber
ORDER BY orders.orderNumber ASC
LIMIT 10;


/*
=========================================================
END OF WEEK 6 ASSIGNMENT
=========================================================

SQL CONCEPTS PRACTICED:

1. INNER JOIN
2. LEFT JOIN
3. RIGHT JOIN
4. ON clause
5. Table relationships
6. ORDER BY
7. LIMIT

=========================================================
*/
