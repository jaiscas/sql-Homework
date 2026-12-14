use BikeStores
GO

CREATE TABLE Customers(
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    RegistrationDate DATE,
    LastLoginDate DATE
);

INSERT INTO Customers (CustomerID, FullName, RegistrationDate, LastLoginDate) VALUES

(1, 'Ali Mammadov', '2024-01-15', '2025-02-20'),
(2, 'Leyla Qasimli', '2024-06-01', '2024-11-01'),
(3, 'Rasim Kerimov', '2025-01-20', '2025-02-23'),
(4, 'Nigar Huseynova', '2024-12-05', '2024-12-25'),
(5, 'Elvin Abdullayev', '2025-02-10', '2025-02-27'),
(6, 'Sevda Memmedova', '2024-09-15', '2024-12-20'),
(7, 'Turan Aliyev', '2025-02-01', '2025-02-21');

---Query 1.1
SELECT
    FullName,
    RegistrationDate,
    DATEDIFF(DAY,RegistrationDate,GETDATE()) AS  days_passed
FROM Customers

---Query 1.2
SELECT
    FullName,
    LastLoginDate
FROM Customers
WHERE DATEDIFF(DAY, LastLoginDate, GETDATE()) > 90;
---Query 1.3
SELECT
    FullName,
    LastLoginDate
FROM Customers
WHERE DATEDIFF(DAY,LastLoginDate,GETDATE()) >=7;
---Query 1.4
SELECT
    FullName,
    RegistrationDate,
    DATEPART(QUARTER, RegistrationDate) AS registration_quarter
FROM Customers;

---Query 2.1

CREATE TABLE Employees(
    EmployeeID INT PRIMARY KEY ,
    FullName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO Employees(EmployeeID, FullName, Department, Salary) VALUES

    (1, 'Ali Mammadov', 'IT', 5000),
    (2, 'Leyla Qasimli', 'IT', 7000),
    (3, 'Rasim Kerimov', 'HR', 4000),
    (4, 'Nigar Huseynova', 'HR', 4500),
    (5, 'Elvin Abdullayev', 'IT', 7000),
    (6, 'Sevda Memmedova', 'Finance', 6000),
    (7, 'Turan Aliyev', 'Finance', 6000),
    (8, 'Kamran Ismayilov', 'Finance', 5500),
    (9, 'Aysel Mehdiyeva', 'HR', 4500),
    (10, 'Orxan Huseynli', 'IT', 5000);

SELECT
    FullName,
    Department,
    Salary,
    ROW_NUMBER() OVER(ORDER BY Salary DESC) AS row_number
FROM Employees;
---Query 2.2
SELECT
    FullName,
    Department,
    Salary,
    RANK() OVER(ORDER BY Salary DESC) AS salary_rank
FROM Employees;

---Query 2.3
SELECT
    FullName,
    Department,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS salary_dense_rank
FROM Employees;

---QUery 2.4
SELECT
    FullName,
    Department,
    Salary,
    RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
        ) AS department_salary_rank
FROM Employees;

---Query 2.5
SELECT
    FullName,
    Department,
    Salary
FROM (
         SELECT
             FullName,
             Department,
             Salary,
             RANK() OVER (
                 PARTITION BY Department
                 ORDER BY Salary DESC
                 ) AS department_salary_rank
         FROM Employees
     ) AS ranked_employees
WHERE department_salary_rank = 1;



---Query 3.1

CREATE TABLE Sales(
    SaleID INT PRIMARY KEY,
    SalesPerson VARCHAR(100),
    SaleDate DATE,
    Amount DECIMAL(10,2),
    Region VARCHAR(50)
);

INSERT INTO Sales (SaleID, SalesPerson, SaleDate, Amount, Region) VALUES
(1, 'Ali Mammadov', '2025-01-05', 1500, 'Baku'),
(2, 'Leyla Qasimli', '2025-01-12', 2000, 'Baku'),
(3, 'Rasim Kerimov', '2025-02-03', 3000, 'Ganja'),
(4, 'Nigar Huseynova', '2025-02-15', 2500, 'Baku'),
(5, 'Elvin Abdullayev', '2025-03-01', 4000, 'Ganja'),
(6, 'Sevda Memmedova', '2025-03-18', 3500, 'Baku'),
(7, 'Turan Aliyev', '2025-04-05', 5000, 'Baku'),
(8, 'Kamran Ismayilov', '2025-04-22', 4500, 'Ganja'),
(9, 'Aysel Mehdiyeva', '2024-12-25', 3000, 'Baku'),
(10, 'Orxan Huseynli', '2025-02-28', 1500, 'Ganja');

SELECT
    *
FROM Sales
WHERE YEAR(SaleDate) = 2025;

---3.2

SELECT
    MONTH(SaleDate) AS month_number,
    DATENAME(MONTH, SaleDate) AS month_name,
    SUM(Amount) AS total_sales
FROM Sales
WHERE YEAR(SaleDate) = 2025
GROUP BY
    MONTH(SaleDate),
    DATENAME(MONTH, SaleDate)
ORDER BY month_number;

---Query 3.3

SELECT
    MONTH(SaleDate) AS month_number,
    DATENAME(MONTH, SaleDate) AS month_name,
    SUM(Amount) AS total_sales,
    RANK() OVER (ORDER BY SUM(Amount) DESC) AS sales_rank
FROM Sales
WHERE YEAR(SaleDate) = 2025
GROUP BY
    MONTH(SaleDate),
    DATENAME(MONTH, SaleDate);

---Query 3.4
SELECT TOP(1) WITH TIES
    MONTH(SaleDate) AS monthNumber,
    DATENAME(MONTH,SaleDate) AS MonthName,
    SUM(Amount) AS totalSales
FROM Sales
    WHERE  YEAR(SaleDate) = 2025
    GROUP BY
        MONTH(SaleDate),
        DATENAME(MONTH ,SaleDate)
ORDER BY totalSales DESC ;




