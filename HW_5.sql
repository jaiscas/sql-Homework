CREATE TABLE Customers (
                           CustomerID INT PRIMARY KEY,
                           FullName VARCHAR(100),
                           Phone VARCHAR(20),
                           Email VARCHAR(100)
);

INSERT INTO Customers (CustomerID, FullName, Phone, Email)
VALUES
    (1, '   ali mammadov   ', '0551234567', 'ali.mammadov@gmail.com'),
    (2, 'LEYLA QASIMLI', '+994551112233', 'leyla.qasimli@yahoo.com'),
    (3, '  rAsIm  kerimov', '994551234567', 'rasim.kerimovmail.com'),
    (4, 'nigar HUSEYNOVA   ', '0557654321', '  nigar.huseynova@mail.ru'),
    (5, '   ELVIN   ABDULLAYEV', '+994507654321', 'elvin.abdullayev@company.az'),
    (6, 'turan', '501234567', 'turan@gmail.com'),
    (7, '   sevda  memmedova  ', '994507778899', NULL),
    (8, 'KAMRAN ISMAYILOV', '0550001122', 'kamran.ismayilov@outlook.com');

CREATE TABLE Cards (
                       CardID INT PRIMARY KEY,
                       CardNumber VARCHAR(25),
                       CustomerName VARCHAR(100)
);

INSERT INTO Cards (CardID, CardNumber, CustomerName)
VALUES
    (1, '5478123456789123', 'Ali Mammadov'),
    (2, '547812345678912', 'Leyla Qasimli'),
    (3, '54781234567891234', 'Rasim Kerimov'),
    (4, '54781234A6789123', 'Nigar Huseynova'),
    (5, '5478-1234-5678-9123', 'Elvin Abdullayev'),
    (6, '5478 1234 5678 9123', 'Sevda Memmedova'),
    (7, NULL, 'Turan Aliyev'),
    (8, 'ABCDEF1234567890', 'Kamran Ismayilov');

--- task 1
SELECT
    CustomerID,
    FullName AS original_name,
    LTRIM(RTRIM(FullName)) AS trimmed_name,
    CONCAT(
            UPPER(LEFT(LOWER(LTRIM(RTRIM(FullName))), 1)),
            SUBSTRING(LOWER(LTRIM(RTRIM(FullName))), 2, 100)
    ) AS cleaned_name
FROM Customers;

--- task 2
SELECT
    CustomerID,
    Phone AS original_phone,
    CASE
        WHEN Phone IS NULL THEN NULL
        WHEN LEFT(Phone, 1) = '+' THEN Phone
        WHEN LEFT(Phone, 1) = '0' THEN '+994' + SUBSTRING(Phone, 2, 20)
        WHEN LEFT(Phone, 3) = '994' THEN '+' + Phone
        ELSE 'Invalid phone'
        END AS normalized_phone
FROM Customers;

--- task 3
SELECT
    CustomerID,
    Email,
    CASE
        WHEN Email IS NOT NULL AND CHARINDEX('@', Email) > 0
            THEN SUBSTRING(
                Email,
                CHARINDEX('@', Email) + 1,
                LEN(Email)
                 )
        ELSE NULL
        END AS email_domain
FROM Customers;

--- task 4
SELECT CustomerID, FullName, Email
FROM Customers
WHERE Email IS NOT NULL
  AND CHARINDEX('@', Email) = 0;

--- task 5
SELECT
    CardID,
    CustomerName,
    CardNumber,
    CASE
        WHEN CardNumber IS NULL THEN NULL
        ELSE REPLICATE('*', LEN(CardNumber) - 4) + RIGHT(CardNumber, 4)
        END AS masked_card_number,
    CASE
        WHEN CardNumber IS NULL OR LEN(CardNumber) <> 16 THEN 'Invalid length'
        ELSE 'Valid length'
        END AS length_status,
    CASE
        WHEN CardNumber IS NULL THEN 'Missing card number'
        WHEN PATINDEX('%[^0-9]%', CardNumber) = 0 THEN 'Digits only'
        ELSE 'Contains non-digit characters'
        END AS digit_status
FROM Cards;