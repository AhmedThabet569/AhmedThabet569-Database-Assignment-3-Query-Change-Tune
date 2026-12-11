#task 6 

# Expected Execution Plan --- LMS Collections Query

## Query

``` sql
SELECT TOP (15)
       i.InvoiceNumber,
       sp.StudentNumber,
       i.TotalAmount - i.PaidAmount AS Remaining,
CASE WHEN i.DueAtUtc < DATEADD(DAY, -60, SYSUTCDATETIME()) THEN 'Urgent' ELSE 'Normal' END 
AS Urgency
FROM finance.Invoices AS i
INNER JOIN identity.StudentProfiles AS sp ON sp.Id = i.StudentId
WHERE i.PaidAmount < i.TotalAmount
AND i.DueAtUtc < SYSUTCDATETIME()
ORDER BY Remaining DESC;

```

## Business Requirement

Return top 15 invocies with student number which paid amount not complete and  dueAt is less than and get remaining amount

`INNER JOIN` is used because all rows from `identity.StudentProfiles
 so get student number 
 and order by remaining you calculate then rearrange it as urgent and normal for urgenecy to get total 
## Expected Operators (Before Execution)

  -----------------------------------------------------------------------
  \#                Expected operator Expected role     Why I expect it
  ----------------- ----------------- ----------------- -----------------
  1                 Clustered Index   Read Invoices   The query needs
                    Scan ---          rows              every Invoices,
                    Invoices                         

  2                 Clustered Index   Read StudentProfiles rows  SQL Server needs
                    Scan --- 
                    StudentProfiles                    course rows to
                                                        find matches by
                                                        `studentId`.

  3                 Sort --- Invoices  Sort course rows  A Merge Join may
                                      by `InvoiceNumber` require both
                                                        inputs to be
                                                        ordered by the
                                                        join key. 

  4                inner join        Match invoices     The join
                                       with students      condition will
                                                       return all mateched row 
                                                        into 2 table so get invoice number 
                                                        with student number depend on
                                                        condition and remove null 
                                                        because you using inner join 
  5                 SELECT            Return the final  Sends the
                                      result            invocies with 
                                                        total and number with student 
                                                        number and remning payment as 
                                                        case 
  -----------------------------------------------------------------------

## Acutal Exceution plan 

1- from left clusterd index scan cluster invoices  read 70% of rows  not 100% 
2- from index clusterd  studentprofiles read only 73% depedn on primary key 
3- then inner join results 
4- then sort 
5-then get top of them 
6-then select 



## Actual Results --- Complete After Running

  Measurement                     Actual value
  ------------------------------- --------------
  Logical reads --- Departments   
  Logical reads --- Courses       
  CPU time                        
  Elapsed time                    
  Actual rows returned            
  Warnings / spills               

## Expected vs. Actual

  -----------------------------------------------------------------------
  My expectation    What SQL Server   Was my prediction Explanation
                    actually chose    correct?          
  ----------------- ----------------- ----------------- -----------------
  Clustered Index                                       
  Scan ---                                              
  Departments                                           

  Clustered Index                                       
  Scan --- Courses                                      

  Sort --- Courses                                      

  Merge Join (Left                                      
  Outer Join)                                           

  SELECT                                                
  -----------------------------------------------------------------------
 

## Screenshots to Capture

1.  Query and these expected operators, prepared before execution.
2.  Messages tab showing `STATISTICS IO` and `STATISTICS TIME`.
3.  Full Actual Execution Plan.
4.  Properties for each important operator, especially operators with
    unexpected row counts or warnings.


#Task 10 — The CTO's Question

diff between guid and biint

1- GUID : golabal unique identifier , harder to gueses like bigint id 
disadvantage: 
            1- large index 
            2-large space 
            3-
2-BiGINT : small stograge space , better for perfoernace and indeexes 
disadvantage
            1- Sequential IDs can cause conflicts
            2- not helpful in distributed systems 

