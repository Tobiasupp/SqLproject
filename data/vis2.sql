USE AdventureWorks2025

SELECT
    pc.Name AS Produktkategori,
    SUM(sod.OrderQty * sod.UnitPrice) AS TotalFörsäljning

FROM Production.ProductCategory pc

INNER JOIN Production.ProductSubcategory psc  ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
INNER JOIN Sales.SalesOrderDetail sod ON p.ProductID = sod.ProductID

GROUP BY pc.Name
ORDER BY TotalFörsäljning DESC