SELECT * FROM Production.Product
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.ProductCategory
SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader

SELECT
	COALESCE(SUM(sod.LineTotal), 0) AS SalesTotal
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2022-05-01' AND soh.OrderDate < '2022-06-01'

SELECT
	COALESCE(SUM(sod.LineTotal), 0) AS SalesTotal
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2024-11-01' AND soh.OrderDate < '2024-12-01'


SELECT
	COALESCE(SUM(sod.LineTotal), 0) AS SalesTotal
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2022-04-01' AND soh.OrderDate < '2022-05-01'


SELECT
	COALESCE(pc.Name, 'Saknad kategori') AS CategoryName,
	SUM(sod.LineTotal) AS OrderTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2022-05-01' AND soh.OrderDate < '2022-06-01'
GROUP BY COALESCE(pc.Name, 'Saknad kategori')
ORDER BY OrderTotal DESC






