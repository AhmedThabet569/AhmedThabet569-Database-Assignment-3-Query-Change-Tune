
-- 8
DECLARE @BigData TABLE
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Category INT,
    Description VARCHAR(400)
);

INSERT INTO @BigData (Category, Description)
SELECT
    n % 100,
    REPLICATE(CHAR(65 + (n % 26)), 300)
FROM
(
    SELECT TOP (300000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
) AS Numbers;

SELECT COUNT(*) AS TotalRows
FROM @BigData;


-- Update statistics using all rows
UPDATE STATISTICS #BigData WITH FULLSCAN;

-- Create an index that provides the required ordering
CREATE INDEX IX_BigData_Description
ON #BigData (Description)
INCLUDE (Category);

SELECT
    Id,
    Category,
    Description
FROM #BigData
ORDER BY Description DESC
OPTION (RECOMPILE);
