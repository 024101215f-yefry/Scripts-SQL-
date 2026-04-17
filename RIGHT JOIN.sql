USE Northwind;
GO
-- C. 01 CONSULTA UTILIZANDO RIGHT JOIN 
-- 10. Auditoría de Inventario: Productos sin movimiento
-- Propósito: Detectar productos existentes que no aparecen en ningún detalle de orden.
SELECT OD.OrderID, P.ProductName
FROM [Order Details] OD
RIGHT JOIN Products P ON OD.ProductID = P.ProductID
WHERE OD.OrderID IS NULL;
