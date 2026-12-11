-- 13
MERGE website.CourseCatalog AS Target
USING
(
    SELECT
        Id,
        Code,
        Title,
        CreditHours,
        IsActive
    FROM catalog.Courses
) AS Source
ON Target.CourseId = Source.Id

WHEN MATCHED
     AND
     (
         Target.CourseCode <> Source.Code
         OR Target.Title <> Source.Title
         OR Target.CreditHours <> Source.CreditHours
         OR Target.IsVisible <> Source.IsActive
     )
THEN
    UPDATE SET
        Target.CourseCode = Source.Code,
        Target.Title = Source.Title,
        Target.CreditHours = Source.CreditHours,
        Target.IsVisible = Source.IsActive


OUTPUT
    $action AS ActionType,
    inserted.CourseId,
    inserted.CourseCode;