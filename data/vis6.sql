USE AdventureWorks2025

SELECT 
    T.Name AS Region,
    SUM(S.TotalDue) AS TotalSales,
    COUNT(DISTINCT S.CustomerID) AS UniqueCustomers
FROM Sales.SalesTerritory T
JOIN Sales.SalesOrderHeader S ON T.TerritoryID = S.TerritoryID
GROUP BY T.Name
ORDER BY TotalSales DESC