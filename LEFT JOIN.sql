USE Northwind;
GO
-- B. 01 CONSULTA UTILIZANDO LEFT JOIN 
-- Enfoque: Identificar registros sin correspondencia en la tabla derecha 
-- ===========================================================================

-- 9. Análisis de Cartera Inactiva: Clientes sin pedidos
-- Propósito: Identificar clientes registrados que nunca han generado una compra.
SELECT C.CompanyName, O.OrderID
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;
