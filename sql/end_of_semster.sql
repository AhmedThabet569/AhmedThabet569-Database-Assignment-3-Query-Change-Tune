
-- 11.1
UPDATE catalog.Courses
SET PassMark = 65
WHERE DepartmentId =
(
    SELECT Id
    FROM catalog.Departments
    WHERE Code = 'DSAI'
);

-- 11.2
UPDATE delivery.Enrollments
SET LetterGrade =
    CASE
        WHEN FinalScore >= 90 THEN 'A'
        WHEN FinalScore >= 80 THEN 'B'
        WHEN FinalScore >= 70 THEN 'C'
        WHEN FinalScore >= 60 THEN 'D'
        ELSE 'F'
    END
WHERE FinalScore IS NOT NULL
  AND Status = 'Finished';


  -- 11.3
DELETE FROM identity.Roles
WHERE Name = 'Teaching Assistant';

-- 11.4
CREATE TABLE #PaymentStaging
(
    Id INT,
    InvoiceId INT,
    Amount DECIMAL(18,2),
    PaidAtUtc DATETIME2
);

INSERT INTO #PaymentStaging
    (Id, InvoiceId, Amount, PaidAtUtc)
VALUES
    (1, 101, 1500, SYSUTCDATETIME()),
    (2, 102, 2500, SYSUTCDATETIME()),
    (3, 103, 3500, SYSUTCDATETIME());

SELECT * FROM #PaymentStaging;

TRUNCATE TABLE #PaymentStaging;

-- 11.5
DECLARE @sql NVARCHAR(MAX);

SELECT TOP 1 
    @sql = 'DROP TABLE ' + QUOTENAME(SCHEMA_NAME(schema_id)) + '.' + QUOTENAME(name) + ';'
FROM sys.tables
ORDER BY create_date DESC;

-- Preview the command before running (optional)
PRINT @sql;

-- Execute the deletion
EXEC sp_executesql @sql;