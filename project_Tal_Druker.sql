/*
  Project: SQL Analytical Queries ( Sales_Tal_Druker)
  Description: Set of analytical and maintenance queries with professional English comments.
*/

-- ============================================================================
-- Q1: Retrieve the top 5 best-selling products along with their total sales revenue
-- ============================================================================
-- Explanation: Joins SalesOrderDetail and Product tables, groups by product name, 
-- counts the sales instances, and sums the total line amount ordered by popularity.
SELECT TOP (5) 
    p.name,
    COUNT(*) AS countProductSales,
    SUM(s.LineTotal) AS TotalPrice
FROM SalesOrderDetail s 
INNER JOIN Product p ON s.ProductID = p.ProductID
GROUP BY p.name
ORDER BY 2 DESC;

-----------

-- ============================================================================
-- Q2: Calculate the average unit price for products in 'Bikes' and 'Components' categories
-- ============================================================================
-- Explanation: Multi-table join across Product, SalesOrderDetail, ProductSubcategory, 
-- and ProductCategory, filtering for specific categories using the IN operator.
SELECT  
    pc.name AS Item,
    AVG(s.UnitPrice) AS avgPrice
FROM Product p 
INNER JOIN SalesOrderDetail s ON p.ProductID = s.ProductID 
INNER JOIN ProductSubcategory ps ON p.ProductSubcategoryID = ps.ProductSubcategoryID 
INNER JOIN ProductCategory pc ON pc.ProductCategoryID = ps.ProductCategoryID
WHERE pc.name IN ('Bikes', 'Components')
GROUP BY pc.name;

-----------

-- ============================================================================
-- Q3: Get total ordered quantities for products, excluding 'Clothing' and 'Components'
-- ============================================================================
-- Explanation: Similar product hierarchy join, using the NOT IN operator to exclude 
-- specific categories while summing the total order quantity.
SELECT   
    p.name AS Item,
    SUM(s.OrderQty) AS TotalOrderQty
FROM Product p 
INNER JOIN SalesOrderDetail s ON p.ProductID = s.ProductID 
INNER JOIN ProductSubcategory ps ON p.ProductSubcategoryID = ps.ProductSubcategoryID 
INNER JOIN ProductCategory pc ON pc.ProductCategoryID = ps.ProductCategoryID
WHERE pc.name NOT IN ('Clothing', 'Components')
GROUP BY p.name;

-----------

-- ============================================================================
-- Q4: Identify the top 3 sales territories with the highest total sales (TotalDue)
-- ============================================================================
-- Explanation: Joins SalesTerritory and SalesOrderHeader to calculate total revenue generated 
-- per territory, sorting in descending order to fetch the top 3 performers.
SELECT TOP (3) 
    st.Name AS Territory,
    SUM(so.TotalDue) AS TotalDue
FROM SalesTerritory st 
INNER JOIN SalesOrderHeader so ON st.TerritoryID = so.TerritoryID
GROUP BY st.Name
ORDER BY 2 DESC;

-----------

-- ============================================================================
-- Q5: List all customers who have never placed an order
-- ============================================================================
-- Explanation: Uses a LEFT JOIN between Customer/Person and SalesOrderHeader, 
-- filtering for rows where the SalesOrderID is NULL to isolate inactive customers.
SELECT  
    c.CustomerID, 
    c.AccountNumber,
    p.FirstName + ' ' + p.LastName AS FullName
FROM Customer c 
INNER JOIN person p ON c.PersonID = p.BusinessEntityID
LEFT JOIN SalesOrderHeader s ON s.CustomerID = c.CustomerID 
WHERE s.SalesOrderID IS NULL;

-----------

-- ============================================================================
-- Q6: Delete sales territories that are not associated with any sales person
-- ============================================================================
-- Explanation: Uses a subquery with a LEFT JOIN to find territories lacking a matching 
-- BusinessEntityID in the SalesPerson table, then deletes them.
DELETE FROM SalesTerritory
WHERE TerritoryID IN (
    SELECT st.TerritoryID
    FROM SalesTerritory st 
    LEFT JOIN SalesPerson sp ON st.TerritoryID = sp.TerritoryID
    WHERE sp.BusinessEntityID IS NULL
);

-----------

-- ============================================================================
-- Q7: Re-insert missing territory records from the original AdventureWorks database
-- ============================================================================
-- Explanation: An INSERT INTO ... SELECT query that pulls missing records from the source 
-- AdventureWorks2019 database for territory IDs that do not currently exist locally.
INSERT INTO SalesTerritory (
    TerritoryID, [Name], [CountryRegionCode], [Group], 
    [SalesYTD], [SalesLastYear], [CostYTD], [CostLastYear], [rowguid], [ModifiedDate]
)
SELECT 
    TerritoryID, [Name], [CountryRegionCode], [Group], 
    [SalesYTD], [SalesLastYear], [CostYTD], [CostLastYear], [rowguid], [ModifiedDate]
FROM AdventureWorks2019.Sales.SalesTerritory
WHERE SalesTerritory.TerritoryID NOT IN (
    SELECT st.TerritoryID 
    FROM SalesTerritory st
);

-----------

-- ============================================================================
-- Q8: Find customers who have placed more than 20 orders
-- ============================================================================
-- Explanation: Aggregates orders per customer using an INNER JOIN across Customer, Person, 
-- and SalesOrderHeader, filtering results using a HAVING clause for counts greater than 20.
SELECT  
    p.FirstName + ' ' + p.LastName AS 'Customer name',
    COUNT(s.SalesOrderID) AS TotalOrders
FROM Customer c 
INNER JOIN SalesOrderHeader s ON c.CustomerID = s.CustomerID
INNER JOIN Person p ON p.BusinessEntityID = c.PersonID
GROUP BY p.FirstName, p.LastName
HAVING COUNT(s.SalesOrderID) > 20;

-----------

-- ============================================================================
-- Q9: Count departments grouped by GroupName for groups having more than 2 departments
-- ============================================================================
-- Explanation: Groups the Department table by GroupName and filters out groups 
-- with 2 or fewer departments using the HAVING clause.
SELECT 
    GroupName,
    COUNT(GroupName) AS countGroupName
FROM Department 
GROUP BY GroupName
HAVING COUNT(GroupName) > 2;

------------------

-- ============================================================================
-- Q10: Retrieve employees hired after 2010 working in 'Quality Assurance' or 'Manufacturing'
-- ============================================================================
-- Explanation: Multi-table join linking Employee, EmployeeDepartmentHistory, Shift, Department, 
-- and Person tables, filtering by hire date year and specific department group names.
SELECT 
    p.FirstName + ' ' + p.LastName AS fullName, 
    d.Name,
    s.Name
FROM Employee e 
INNER JOIN EmployeeDepartmentHistory ed ON e.BusinessEntityID = ed.BusinessEntityID
INNER JOIN Shift s ON s.ShiftID = ed.ShiftID 
INNER JOIN Department d ON d.DepartmentID = ed.DepartmentID
INNER JOIN Person p ON p.BusinessEntityID = e.BusinessEntityID
WHERE YEAR(e.HireDate) > 2010 
  AND d.GroupName IN ('Quality Assurance', 'Manufacturing');