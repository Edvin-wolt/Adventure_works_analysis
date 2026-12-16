SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.SalesTerritory

SELECT
	st.Name AS Territory,
	SUM(sod.LineTotal) AS OrderTotal,
	COUNT(DISTINCT soh.CustomerID) AS NumberOfCustomers
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
INNER JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
GROUP BY st.Name
ORDER BY OrderTotal DESC