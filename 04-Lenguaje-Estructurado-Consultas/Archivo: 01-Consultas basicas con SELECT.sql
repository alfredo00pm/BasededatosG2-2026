/*===================================================
SELECT en SQL Server:
muestra solo las columnas que necesitas
=====================================================*/
CREATE DATABASE comercial_db
GO
USE comercial_db;
GO

SELECT *
FROM productos;
GO

SELECT 
	codigo, 
	nombre, 
	precio
FROM productos;

SELECT 
	precio, 
	nombre, 
	codigo
FROM productos;

SELECT 
	precio, 
	nombre, 
	codigo
FROM productos;

/*===================================================
Alias de columnas y alias de tablas con AS
=====================================================*/

SELECT 
	codigo AS codigo_producto, 
	nombre AS nombre_producto, 
	precio AS precio_prodcuto
FROM productos;


SELECT 
	codigo AS [codigo producto], 
	nombre AS [nombre_producto], 
	precio AS [precio producto]
FROM productos;

SELECT 
	p.codigo AS codigo_producto, 
	p.nombre, 
	p.precio
FROM productos AS p;

SELECT 
	productos.codigo AS codigo_producto, 
	productos.nombre, 
	productos.precio
FROM productos;


/*===================================================
Columnas calculadas y operadores aritméticos en SQL Server
=====================================================*/

SELECT
	precio * existencia AS valor_inventario
FROM productos;
GO

SELECT
	nombre, 
	apellido_paterno, 
	salario, 
	salario + 1000 AS salario_simulado	
FROM empleados;
GO



SELECT
    p.codigo AS [Código], 
	p.nombre AS [producto], 
	p.precio AS [Precio Unitario],
	p.existencia AS [Existencia],
	precio * existencia AS valor_inventario
FROM productos AS p;
GO

SELECT
    p.codigo AS [Código], 
	p.nombre AS [producto], 
	p.precio AS [Precio Unitario],
	p.existencia AS [Existencia],
	p.precio - 10 AS precio_promocional,
	p.precio / 2.0 AS mitad_precio,
	(existencia % 10.0) AS precio,
	precio * existencia AS valor_inventario
FROM productos AS p;
GO

SELECT
	precio * existencia 
FROM productos;
GO

/*===================================================
Eliminar valores repetidos con DISTINCT
=====================================================*/

SELECT DISTINCT
	sexo
FROM clientes;
GO

SELECT DISTINCT 
	descuento AS [Porcentaje de descuento]
FROM detalle_ventas;
GO

SELECT DISTINCT
	id_categoria, 
	id_proveedor
FROM productos;
GO

SELECT DISTINCT
	id_cliente, 
	id_empleado
FROM ventas;
GO


/*===================================================
Limitar filas con TOP y TOP PERCENT
=====================================================*/

--SELECT TOP (cantidad)
--	columna_1, 
--	columna_2
--FROM tabla;

SELECT TOP (5)
	id_producto, 
	codigo, 
	nombre, 
	precio
FROM productos;
GO

-- Solicitar los cinco productos de mayor precio

SELECT TOP (5)
	codigo, 
	nombre, 
	precio
FROM productos
ORDER BY precio DESC;
GO


SELECT TOP (5)
	codigo, 
	nombre, 
	precio, 
	existencia, 
	(precio * existencia) AS valor_inventario
FROM productos
ORDER BY precio DESC;
GO

SELECT TOP (10) PERCENT
	id_producto,
	codigo, 
	nombre
FROM productos;


SELECT TOP (15) PERCENT
    c.id_cliente AS [Cliente],
    c.nombre AS [Nombre],
    c.apellido_paterno AS [Apellido paterno],
    c.correo AS [Correo]
FROM clientes AS c;


