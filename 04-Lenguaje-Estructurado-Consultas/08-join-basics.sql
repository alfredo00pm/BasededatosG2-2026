/* INNER JOIN 
¿ QUE ES UN JOIN?
PERMITEN COMBINAR FILAS DE DOS O MÁS TABLAS BASÁNDONOS EN UNA CONDICIÓN RELACIONAL ENTRE ELLAS.
     */


 USE NORTHWND

SELECT
ProductID AS [numero_producto],
ProductName[nombre_producto],
UnitPrice[precio],
UnitsInStock[existencia],
(p.UnitPrice * p.UnitsInStock) AS [valor_inventario],
c.CategoryID AS [numero_categoria],
c.CategoryName AS [nombre_categoria],
s.CompanyName AS [nombre_proveedor]
FROM Products AS p
INNER JOIN
Categories AS c
ON c.CategoryID = p.CategoryID
INNER JOIN Suppliers AS s
ON s.SupplierID=p.SupplierID
WHERE p.UnitsInStock <> 0
AND 
c.CategoryName IN ('Seafood', 'Confections','Beverages')
AND 
p.ProductName LIKE 'C%'
ORDER BY [valor_inventario] ASC;


SELECT 
o.OrderID AS [numero_order],
o.OrderDate AS [fecha_orden],
UPPER(FORMAT(o.OrderDate, 'MMMM', 'es-ES')) AS [mer_orden],
UPPER(FORMAT(o.OrderDate, 'dddd', 'es-ES')) AS [dia_orden],
o.CustomerID AS [numero_cliente],
UPPER(c.CompanyName)AS [nomnre_cliente]
FROM Orders AS o
INNER JOIN
Customers AS c  
ON c.CustomerID = o.customerID;






SELECT 
 o.OrderID AS [numero_orden],
 o.OrderDate AS [fecha_orden],
 UPPER (format(o.OrderDate, 'MMM', 'es-ES')) AS [mes_orden],
 UPPER (format(o.OrderDate, 'dddd', 'es-ES')) AS [dia_orden],
 DATEPART(YEAR, o.OrderDate) AS [año_orden],
 CONCAT(e.FirstName,'',e.LastName) AS [nombre_completo]
 FROM Orders AS o
 INNER JOIN Employees AS e
 ON e.EmployeeID = o.EmployeeID;