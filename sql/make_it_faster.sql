SET STATISTICS IO ON;
SELECT Id, Email
FROM [identity].Users 
--WHERE YEAR(CreatedAtUtc) = 2026 AND MONTH(CreatedAtUtc) = 3;
WHERE   CreatedAtUtc BETWEEN '01-03-2026' AND '01-04-2026'
--WHERE YEAR(CreatedAtUtc) = 2026 AND MONTH(CreatedAtUtc) = 3;

------task 7.2 
 

SELECT Id, InvoiceId, Amount
FROM finance.Payments 
WHERE DATEDIFF(DAY, PaidAtUtc,SYSUTCDATETIME()) <= 30;
------task 7.3
SET STATISTICS IO ON;
---new 
SELECT Id, FirstName, LastName FROM
[identity].Users 
WHERE LastName LIKE N'Abd%';
---old 
SELECT Id, FirstName, LastName FROM [identity].Users  WHERE LEFT(LastName, 3) = N'Abd';

----------- task 7.4
SET STATISTICS IO ON;
---new  
SELECT * FROM operations.AuditLogs WHERE Id = 50001+1;
---old 
SELECT * FROM operations.AuditLogs WHERE Id + 1 = 50001;

----------- task 7.5
SET STATISTICS IO ON;
---new  
SELECT Id, TotalAmount, PaidAmount FROM finance.Invoices WHERE CAST(InvoiceNumber AS VARCHAR(100))   = N'LAB-INV-2026-000001';
 ---old 
SELECT Id, TotalAmount, PaidAmount FROM finance.Invoices WHERE InvoiceNumber      = N'LAB-INV-2026-000001';

----------- task 7.6
SET STATISTICS IO ON;
---new  
  ---old 
DECLARE @Email NVARCHAR(320) = N'...'; 
SELECT Id, FirstName, LastName FROM [identity].Users WHERE UPPER(Email) = UPPER(@Email);


-- search screen: NULL when the box is empty 
SET STATISTICS IO ON;
  ---old 
DECLARE @LastName NVARCHAR(100) = N'Hassan'; SELECT Id, FirstName, Email FROM [identity].Users
WHERE (@LastName IS NULL OR LastName = @LastName);

