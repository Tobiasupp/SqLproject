USE AdventureWorks2025

SELECT TOP 10
    P.Name AS ProductName,
    SUM(S.LineTotal) AS TotalSales
FROM Production.Product p
INNER JOIN Sales.SalesOrderDetail s ON p.ProductID = s.ProductID
GROUP BY P.Name
ORDER BY TotalSales DESC