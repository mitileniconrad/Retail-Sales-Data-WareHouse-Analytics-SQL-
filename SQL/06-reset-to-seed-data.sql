Use Data_Warehouse

DELETE FROM Sale_Items WHERE Sale_ID > 10;
DELETE FROM Sales      WHERE Sale_ID > 10;
DELETE FROM Products   WHERE Product_ID > 10;
DELETE FROM Customer   WHERE Customer_ID > 8;
DELETE FROM Employees  WHERE Employee_ID > 6;
DELETE FROM Branches   WHERE Branch_ID > 3;

--This quey will clean the data and conduct a quick check to ensure data in clean and minimal (reset to orignial schema after seed)



SELECT (SELECT COUNT(*) FROM Branches)   AS Branches,
       (SELECT COUNT(*) FROM Employees)  AS Employees,
       (SELECT COUNT(*) FROM Products)   AS Products,
       (SELECT COUNT(*) FROM Customer)   AS Customers,
       (SELECT COUNT(*) FROM Sales)      AS Sales,
       (SELECT COUNT(*) FROM Sale_Items) AS Sale_Items;


