SELECT checkNumber, paymentDate, amount
FROM payments;


SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;



SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;


SELECT *
FROM offices;


SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;

SELECT paymentDate, SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

SELECT customerName, country, AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY customerName, country;

SELECT productCode, quantityOrdered, 
       (quantityOrdered * priceEach) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered, priceEach;

SELECT checkNumber, MAX(amount) AS highest_amount
FROM payments
GROUP BY checkNumber;
