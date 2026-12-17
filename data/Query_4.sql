SELECT * FROM Production.Product
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.ProductCategory
SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader

SELECT
	COALESCE(pc.Name, 'Okänd kategori') AS CategoryName,
	SUM(sod.LineTotal) AS OrderTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2022-05-30' AND soh.OrderDate <= '2022-06-09'
GROUP BY COALESCE(pc.Name, 'Okänd kategori')
ORDER BY OrderTotal DESC
--ORDER BY OrderTotal DESC





