USE northwind;

-- Question 1
Select ProductName, UnitPrice
FROM products
WHERE UnitPrice = (SELECT MAX(UnitPrice)  
						FROM products);

-- Question 2
USE northwind;

SELECT OrderID,ShipName, ShipAddress
FROM orders
WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName = 'Federal Shipping');

-- Question 3
-- Select OrderID
-- FROM orders
-- WHERE OrderID IN (SELECT OrderID FROM `order details` WHERE ProductID = (SELECT ProductID FROM products WHERE ProductName = "Sasquatch Ale"));

-- Corrected Version
SELECT OrderID
FROM `order details`
WHERE ProductID = (SELECT ProductID From products WHERE ProductName = "Sasquatch Ale");

-- Question 4
SELECT FirstName, LastName 
FROM employees
WHERE EmployeeID = (SELECT EmployeeID FROM orders WHERE OrderID = 10266);

-- Question 5
SELECT ContactName
FROM  customers
WHERE CustomerID = (SELECT CustomerID FROM orders WHERE OrderID = 10266);