USE AdventureWorks2025

SELECT
    YEAR(OrderDate) AS År,
    MONTH(OrderDate) AS Månad,
    DATENAME(MONTH, OrderDate) AS Månadsnamn,
    SUM(TotalDue) AS TotalFörsäljning
FROM Sales.SalesOrderHeader
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)
ORDER BY
    År,
    Månad