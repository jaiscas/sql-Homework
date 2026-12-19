CREATE TABLE ShippingCostRules (
                                   MinFreight DECIMAL(10,2),
                                   MaxFreight DECIMAL(10,2),
                                   ShippingType VARCHAR(20)
);

INSERT INTO ShippingCostRules (MinFreight, MaxFreight, ShippingType)
VALUES
    (0, 50, 'Standard'),
    (51, 100, 'Express'),
    (101, 500, 'Premium');

CREATE TABLE PriceCategory (
                               MinPrice DECIMAL(10,2),
                               MaxPrice DECIMAL(10,2),
                               PriceLevel VARCHAR(20)
);

INSERT INTO PriceCategory (MinPrice, MaxPrice, PriceLevel)
VALUES
    (0, 20, 'Cheap'),
    (21, 50, 'Medium'),
    (51, 200, 'Expensive'),
    (201, 1000, 'Luxury');

---task 1
SELECT
    CONCAT(e.FirstName, ' ', e.LastName) AS employee_name,
    COUNT(o.OrderID) AS total_orders,
    MIN(o.OrderDate) AS first_order_date,
    MAX(o.OrderDate) AS last_order_date,
    DATEDIFF(YEAR, e.HireDate, GETDATE()) AS working_years
FROM HR.Employees AS e
         INNER JOIN Sales.Orders AS o
                    ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName, e.HireDate;

--- task 2
SELECT
    YEAR(o.OrderDate) AS order_year,
    MONTH(o.OrderDate) AS order_month,
    COUNT(DISTINCT o.OrderID) AS total_orders
FROM Sales.Orders AS o
         INNER JOIN Sales.OrderDetails AS od
                    ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY order_year, order_month;

--- task 3
SELECT
    p.ProductName AS productname,
    COUNT(DISTINCT od.OrderID) AS total_orders,
    SUM(od.Quantity) AS total_quantity
FROM Production.Products AS p
         LEFT JOIN Sales.OrderDetails AS od
                   ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;

---task 4
SELECT
    c.City AS city,
    COUNT(DISTINCT c.CustomerID) AS total_customers,
    AVG(CAST(LEN(c.ContactName) AS DECIMAL(10,2))) AS avg_name_length
FROM Sales.Customers AS c
         LEFT JOIN Sales.Orders AS o
                   ON c.CustomerID = o.CustomerID
GROUP BY c.City;

--- task 5
SELECT
    o.OrderID AS orderid,
    UPPER(CONCAT(e.FirstName, ' ', e.LastName)) AS employee_name,
    DATEDIFF(DAY, o.OrderDate, o.ShippedDate) AS shipping_days
FROM HR.Employees AS e
         RIGHT JOIN Sales.Orders AS o
                    ON e.EmployeeID = o.EmployeeID;

--- task 6
SELECT
    c.CompanyName AS companyname,
    o.OrderID AS orderid,
    YEAR(o.OrderDate) AS order_year
FROM Sales.Customers AS c
         FULL OUTER JOIN Sales.Orders AS o
                         ON c.CustomerID = o.CustomerID;

--- task 7
SELECT
    LEFT(c.CompanyName, 3) AS customer_code,
    cat.CategoryName AS categoryname
FROM Sales.Customers AS c
         CROSS JOIN Production.Categories AS cat;

--- task 8
SELECT
    s.CompanyName AS supplier_name,
    p.ProductName AS productname,
    p.UnitPrice AS unitprice,
    ROUND(p.UnitPrice, 0) AS price_rank
FROM Production.Products AS p
         INNER JOIN Production.Suppliers AS s
                    ON p.SupplierID = s.SupplierID;

--- task 9
SELECT
    o.OrderID AS orderid,
    o.Freight AS freight,
    r.ShippingType
FROM Sales.Orders AS o
         INNER JOIN dbo.ShippingCostRules AS r
                    ON o.Freight BETWEEN r.MinFreight AND r.MaxFreight;

--- task 10
SELECT
    c.CategoryName AS categoryname,
    COUNT(DISTINCT p.ProductID) AS total_products,
    SUM(od.Quantity) AS total_quantity,
    SUM(od.Quantity * od.UnitPrice) AS total_revenue
FROM Production.Categories AS c
         LEFT JOIN Production.Products AS p
                   ON c.CategoryID = p.CategoryID
         LEFT JOIN Sales.OrderDetails AS od
                   ON p.ProductID = od.ProductID
GROUP BY c.CategoryID, c.CategoryName;

--- task 11
SELECT
    p.ProductName AS productname,
    p.UnitPrice AS unitprice,
    pc.PriceLevel AS pricelevel
FROM Production.Products AS p
         INNER JOIN dbo.PriceCategory AS pc
                    ON p.UnitPrice BETWEEN pc.MinPrice AND pc.MaxPrice;