SELECT SUM(LineTotal) AS TotalSales FROM Sales.SalesOrderDetail


SELECT
    MIN(soh.OrderDate) AS first_order_date,
    MAX(soh.OrderDate) AS last_order_date
FROM Sales.SalesOrderHeader soh;


SELECT
    COUNT(*) AS NumberOfOrderRows,
    COUNT(DISTINCT soh.CustomerID) AS NumberOfCustomers
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
INNER JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = :region