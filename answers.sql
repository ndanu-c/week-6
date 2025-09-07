-- Question one INNER JOIN
USE salesdb;
SELECT e.firstName, e.lastName, e.email, e.officeCode AS employeeOfficeCode
FROM employees AS e
INNER JOIN offices AS o
  ON e.officeCode = o.officeCode;

-- Question 2 LEFT JOIN
USE salesdb;
SELECT p.productName, p.productVendor, p.productLine AS productLine
FROM products AS p
LEFT JOIN productLines AS pl
	ON p.productLine = pl.productLine;

-- Question 3 RIGHT JOIN
USE salesdb;
SELECT 
    o.orderDate, 
    o.shippedDate, 
    o.status, 
    o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate 
LIMIT 10;
