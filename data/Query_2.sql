SELECT * FROM Sales.SalesOrderDetail

SELECT * FROM Sales.SalesOrderHeader

SELECT
	YEAR(soh.OrderDate) AS Year,
	MONTH(soh.OrderDate) AS Month,
	SUM(sod.LineTotal) AS OrderTotal
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
GROUP BY YEAR(soh.OrderDate), MONTH(soh.OrderDate)
ORDER BY YEAR(soh.OrderDate), MONTH(soh.OrderDate) ASC

