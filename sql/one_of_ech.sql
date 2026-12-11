-- 9.1
SELECT DISTINCT Description
FROM #BigData;

----- solution 

CREATE INDEX IX_BigData_Description
ON #BigData (Description);


SELECT DISTINCT Description
FROM #BigData;


