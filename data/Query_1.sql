
SELECT * FROM Production.Product
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.ProductCategory
SELECT * FROM Sales.SalesOrderDetail

SELECT
	COALESCE(pc.Name, 'Saknar kategori') AS CategoryName,
	SUM(sod.LineTotal) AS OrderTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY OrderTotal DESC





