-- 12.1
CREATE TABLE dbo.CoursePassMarkHistory
(
    CourseId INT,
    OldPassMark DECIMAL(5,2),
    NewPassMark DECIMAL(5,2),
    ChangedAt DATETIME2,
    ChangedBy NVARCHAR(128)
);

UPDATE catalog.Courses
SET PassMark = 65
OUTPUT
    deleted.Id,
    deleted.PassMark,
    inserted.PassMark,
    SYSUTCDATETIME(),
    SUSER_SNAME()
INTO dbo.CoursePassMarkHistory
(
    CourseId,
    OldPassMark,
    NewPassMark,
    ChangedAt,
    ChangedBy
)
WHERE DepartmentId = 1;


-- 12.2
DELETE FROM content.Announcements
OUTPUT
    deleted.*
INTO archive.Announcements
WHERE ExpiresAtUtc < DATEADD(MONTH, -6, SYSUTCDATETIME());