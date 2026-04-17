USE Northwind;
GO

-- ===========================================================================
-- A. 08 CONSULTAS UTILIZANDO INNER JOIN
 
-- 1. Reporte de Catálogo: Productos con sus categorías
-- Propósito: Analizar la distribución de productos por familia.
SELECT P.ProductName, C.CategoryName, P.UnitPrice
FROM Products P
INNER JOIN Categories C ON P.CategoryID = C.CategoryID;

-- 2. Registro de Ventas: Pedidos y Clientes asociados
-- Propósito: Identificar qué empresa realizó cada pedido y su fecha.
SELECT O.OrderID, C.CompanyName, O.OrderDate
FROM Orders O
INNER JOIN Customers C ON O.CustomerID = C.CustomerID;

-- 3. Gestión de Logística: Pedidos y Transportistas
-- Propósito: Verificar qué empresa de envíos gestionó cada orden.
SELECT O.OrderID, S.CompanyName AS Transportista, O.ShippedDate
FROM Orders O
INNER JOIN Shippers S ON O.ShipVia = S.ShipperID;

-- 4. Productividad de Ventas: Pedidos por Empleado
-- Propósito: Seguimiento de los vendedores responsables de cada transacción.
SELECT O.OrderID, E.FirstName + ' ' + E.LastName AS Vendedor, O.OrderDate
FROM Orders O
INNER JOIN Employees E ON O.EmployeeID = E.EmployeeID;

-- 5. Control de Abastecimiento: Productos y Proveedores
-- Propósito: Listar el origen de cada producto para contacto con proveedores.
SELECT P.ProductName, S.CompanyName AS Proveedor, S.Phone
FROM Products P
INNER JOIN Suppliers S ON P.SupplierID = S.SupplierID;

-- 6. Detalle Financiero: Ítems por Pedido
-- Propósito: Análisis de facturación detallada por cada artículo vendido.
SELECT OD.OrderID, P.ProductName, OD.Quantity, OD.UnitPrice
FROM [Order Details] OD
INNER JOIN Products P ON OD.ProductID = P.ProductID;

-- 7. Estructura Organizativa: Empleados y Territorios
-- Propósito: Visualizar la asignación geográfica de la fuerza de ventas.
SELECT E.FirstName + ' ' + E.LastName AS Empleado, T.TerritoryDescription
FROM Employees E
INNER JOIN EmployeeTerritories ET ON E.EmployeeID = ET.EmployeeID
INNER JOIN Territories T ON ET.TerritoryID = T.TerritoryID;

-- 8. Geografía de Ventas: Territorios por Región
-- Propósito: Clasificar zonas de venta según regiones administrativas.
SELECT T.TerritoryDescription, R.RegionDescription
FROM Territories T
INNER JOIN Region R ON T.RegionID = R.RegionID;
