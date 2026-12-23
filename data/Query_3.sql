SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.SalesTerritory

SELECT
	COALESCE(st.Name, 'Saknar region') AS Territory,
	SUM(sod.LineTotal) AS OrderTotal,
	COUNT(DISTINCT soh.CustomerID) AS NumberOfCustomers
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
INNER JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
GROUP BY COALESCE(st.Name, 'Saknar region')
ORDER BY OrderTotal DESC