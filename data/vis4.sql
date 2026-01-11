USE AdventureWorks2025

SELECT
    YEAR(OrderDate) AS År,
    SUM(TotalDue) AS TotalFörsäljning,
    COUNT(SalesOrderID) AS AntalOrdrar
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY År