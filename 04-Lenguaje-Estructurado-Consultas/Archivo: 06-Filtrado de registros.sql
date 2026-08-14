/*==================================

Tema: FILTRADO DE REGISTROS CON WHERE 

Archivo: 06-Filtrado de registros.sql

Descripcion: En este tema se filtraran registrosmediante la clausula where


===================================*/
--seleccionar columbnnas y filtrar filas

SELECT 
 codigo_producto,
 nombre_producto,
 pecio
 FROM productos
 WHERE precio >400;
 GO

-- mostrar el producto donde el precio es exactamente el mismo

SELECT 
 codigo_producto,
 nombre_producto,
 pecio
 FROM productos
 WHERE precio >400;
 GO