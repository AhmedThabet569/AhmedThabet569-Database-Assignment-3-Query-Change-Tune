insert into academic.Departments (Code
     ,Name
     ,Description
     ,IsActive
     ,CreatedAtUtc
     ,IsDeleted) values ('DSAI',N'Data Science & Artificial Intelligence',N'Data Science & Artificial Intelligence',1,SYSUTCDATETIME(),0);

Its first course: Introduction to Data Analysis (DSAI-101), 3 credit hours, students pass with 60.

INSERT INTO academic.Courses
(
   Code,
   Title,
   Description,
   CreditHours,
   PassingScore,
   IsActive,
   CreatedAtUtc,
   Price,
   DepartmentId
)
SELECT
   'DSAI-101',
   N'Introduction to Data Analysis',
   N'Introduction to Data Analysis',
   3,
   60,
   1,
   SYSDATETIME(),
   1250.00,
   D.Id
FROM academic.Departments D
WHERE D.Code = 'DSAI';

The Summer 2027 term: classes from 15 June to 31 August 2027, registration from 1 May to 10 June 2027.
INSERT INTO delivery.AcademicTerms 
      ( AcademicYear
     ,TermCode
     ,Name
     ,StartDate
     ,EndDate
     ,RegistrationStartDate
     ,RegistrationEndDate,
     Status)
     VALUES ('2027','Summer',N'Summer 2027','2027-07-15','2027-08-01','2027-05-01','2027-05-10',2);

 

      INSERT INTO communication.Announcements
(
   SectionId,
   Title,
   Body,
   PublishedAtUtc,
   ExpiresAtUtc,
   CreatedByUserId,
   CreatedAtUtc,
   UpdatedAtUtc,
   Status
)
VALUES(
   NULL,
   N'the  Summer 2027 registration opens on 1 May.',
   N'Introduction to Data Analysis',
   SYSUTCDATETIME(),
   NULL,
   1,
   SYSUTCDATETIME(),
    SYSUTCDATETIME(),
   2);

 

  INSERT INTO [identity].ROLES (Code,Name,Description,IsSystem,IsDeleted) VALUES('Teaching_Assistant','Teaching Assistant',N'teach course content',1,0);