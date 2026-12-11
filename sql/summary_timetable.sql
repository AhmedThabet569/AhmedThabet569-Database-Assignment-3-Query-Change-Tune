-- 4

DECLARE @LatestTermId INT;
DECLARE @NewTermId INT;

-- Step 1: Get the latest term
SELECT TOP 1
    @LatestTermId = Id
FROM delivery.AcademicTerms
ORDER BY StartDate DESC;


-- Step 2: Create Summer 2027
INSERT INTO delivery.AcademicTerms
(
    AcademicYear,
    TermCode,
    Name,
    StartDate,
    EndDate,
    RegistrationStartDate,
    RegistrationEndDate,
    Status
)
SELECT
    2027,
    'SUMMER',
    'Summer 2027',
    '2027-06-15',
    '2027-08-31',
    '2027-05-01',
    '2027-06-10',
    Status
FROM delivery.AcademicTerms
WHERE Id = @LatestTermId;

SET @NewTermId = SCOPE_IDENTITY();


-- Step 3: Copy all sections from latest term
INSERT INTO delivery.Sections
(
    CourseId,
    TermId,
    SectionCode,
    Capacity,
    Location,
    CreatedAtUtc,
    DeliveryMode,
    Status
)
SELECT
    CourseId,
    @NewTermId,
    SectionCode,
    Capacity,
    Location,
    SYSUTCDATETIME(),
    DeliveryMode,
    Status
FROM delivery.Sections
WHERE TermId = @LatestTermId;


-- Step 4: Show the new sections
SELECT *
FROM delivery.Sections
WHERE TermId = @NewTermId;