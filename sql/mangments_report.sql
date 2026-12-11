--- task 5.1
SELECT 
	Code AS Course_Code,
	Title AS Course_Title,
	CreditHours AS Course_Hours	
FROM academic.Courses
ORDER BY CreditHours DESC, Title ASC;

--task 5.2

SELECT TOP 5 *
FROM  [identity].StudentProfiles
ORDER BY NEWID();

--task 5.3

 
 
SELECT Email, LEN(Email) AS email_count, DATALENGTH(Email)  AS email_total_count
 FROM [identity].Users
  WHERE   DATALENGTH(Email) <>  LEN(Email);

-- task 5.4 
SELECT  UPPER(Email) 
FROM [identity].Users;


--- task 5.5 

SELECT Email 
FROM [identity].Users 
WHERE Email IS NULL
   OR Email NOT LIKE '_%@_%.%';         
   
---task 5.6

SELECT SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email)) AS domain
FROM [identity].Users 


--task 5.7 

SELECT * FROM [identity].Users  
ORDER BY LastLoginAtUtc ASC;

--TASK 5.8 
SELECT * FROM finance.Invoices
  WHERE IssuedAtUtc >=  '2026-10-01 00:00:00'  AND  IssuedAtUtc < '2026-10-31 00:00:00';
--task 5.9  
 SELECT *  
 FROM finance.Invoices

 	WHERE CAST((IssuedAtUtc AT TIME ZONE 'UTC') AT TIME ZONE 'Egypt Standard Time' AS TIME) 
      BETWEEN '00:00:00' AND '05:00:00';
--- task 5.10

SELECT * FROM attendance.AttendanceSessions
WHERE DATENAME(weekday, SessionDate) = 'Friday'
  AND SessionDate >= (SELECT MIN(SessionDate) FROM attendance.AttendanceSessions)
  ORDER BY SessionDate;

  --- task 5.10
SELECT FirstName,LastName,PhoneNumber,Email
FROM [identity].users
  WHERE [PhoneNumber] LIKE '01[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]';
-----task 5.11CONCAT('***', SUBSTRING(PhoneNumber, 4, LEN(PhoneNumber) - 5), '**') AS PhoneNumber ,  FirstName,Email
-------01012345678
--SELECT top 1  CONCAT('***', SUBSTRING(PhoneNumber, 4, LEN(PhoneNumber) - 5), '**') AS PhoneNumber ,  FirstName,Email
--FROM [identity].users
SELECT top 1
CONCAT(
        SUBSTRING(PhoneNumber, 1, 3), 
        REPLICATE('*', LEN(PhoneNumber) - 5), 
        SUBSTRING(PhoneNumber, LEN(PhoneNumber) - 1, 2)
    )
    FROM [identity].users

--- task 5.13

SELECT    InvoiceNumber,RIGHT([InvoiceNumber], CHARINDEX('-', REVERSE([InvoiceNumber])) - 1)  AS last_part
FROM [LmsTrainingLab].[finance].[Invoices]
WHERE InvoiceNumber LIKE '%-%'; 

---TASK 5.14

  SELECT CASE 
            WHEN  [EstimatedMinutes] IS NULL THEN N'NOT SET'  
            ELSE    CAST([EstimatedMinutes] / 60 AS VARCHAR(10)) + 'H ' +   CAST([EstimatedMinutes] % 60 AS VARCHAR(2)) + 'M' 
        END AS after_last_dash
    FROM [LmsTrainingLab].[content].[Lessons]
--- task 5.15 
  select * 
  from communication.Announcements
  where Body like '%[0-9][%]%';

 ------------- task 5.16
 SELECT TOP (5) WITH TIES *
FROM [LmsTrainingLab].[finance].[Invoices]
ORDER BY [InvoiceNumber] DESC;
---------------------- task 5.17
SELECT TOP 10 PERCENT 
    [InvoiceId],
    [Amount]
FROM  [LmsTrainingLab].[finance].[Payments]
WHERE amount IS NOT NULL
ORDER BY [Amount] DESC;

------------------- TASK 5.18 

-------------------task 5.19

 select InvoiceNumber,TotalAmount,PaidAmount,CONCAT( CAST(COALESCE((PaidAmount * 100.0) / NULLIF(TotalAmount, 0), 0) AS DECIMAL(10, 2)),  '%') AS percentage_paid  
  from finance.Invoices
  where PaidAmount < TotalAmount and PaidAmount is not null
  order by percentage_paid desc;
-------------------task 5.20 
  SELECT Id,CourseId,SectionCode
  FROM [LmsTrainingLab].[delivery].[Sections]
  WHERE Location <> N'Hall A' OR Location IS NOT NULL

  -------------task 

SELECT Id, CONCAT(FirstName,LastName) AS FullName , email
FROM [identity].Users 
ORDER BY CreatedAtUtc DESC, Id DESC OFFSET 40 ROWS          -- How many rows to skip: (PageNumber - 1) * PageSize
FETCH NEXT 20 ROWS ONLY; -- PageSize (number of rows per page)
-------------------task 5.21
 DECLARE @LASTSEENID bigint =  12057951;
 SELECT TOP (50) Id, OccurredAtUtc, ActorUserId, ActionCode, EntitySchema, EntityName, EntityKey
FROM   operations.AuditLogs
WHERE Id < @LASTSEENID
ORDER BY Id DESC;

-------------------task 5.22 
SELECT TOP 10 *
  FROM [LmsTrainingLab].[finance].[Invoices]
  ORDER BY [CreatedAtUtc] DESC; 

----------------- task 5.23

 SELECT DISTINCT TOP 10 
  [ModuleId],
    UPPER(TRIM([ContentHtml])) AS clean_title,
    LEN(TRIM([ContentHtml])) AS title_length,
      CASE 
        WHEN [EstimatedMinutes] <= 15 THEN 'Quiq'
        WHEN [EstimatedMinutes] > 45 THEN 'standard' 
        ELSE 'long'
    END AS duaration 
      FROM [LmsTrainingLab].[content].[Lessons]

------------------ task 5.24
SELECT TOP 12 
      FORMAT(DueAtUtc, 'yyyy-MM')  AS DueMonth,
      CurrencyCode,
      CASE WHEN PaidAmount <= 0 THEN 'Not paid' ELSE 'Partially paid' END AS PaymentStatus,
      COUNT(*) AS InvoiceCount,
      SUM([TotalAmount] - [PaidAmount])   AS AmountOwed
       
FROM   finance.Invoices
WHERE  PaidAmount < TotalAmount AND DueAtUtc < SYSDATETIME()
GROUP BY  FORMAT(DueAtUtc, 'yyyy-MM') ,CurrencyCode, CASE WHEN PaidAmount <= 0 THEN 'Not paid' ELSE 'Partially paid' END 

ORDER BY FORMAT(DueAtUtc, 'yyyy-MM') DESC;


