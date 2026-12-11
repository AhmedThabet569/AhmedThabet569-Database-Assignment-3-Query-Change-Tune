--- first query to get invoe 
select * from finance.Invoices as fs 
 
where PaidAmount < TotalAmount and DueAtUtc < GETDATE();


select InvoiceNumber,StudentId,TotalAmount,PaidAmount , (TotalAmount -  PaidAmount) AS total_Paid  from finance.Invoices 
where PaidAmount < TotalAmount and DueAtUtc < GETDATE();


select InvoiceNumber,StudentId,TotalAmount,PaidAmount , (TotalAmount -  PaidAmount) AS total_Paid,DATEDIFF(day, IssuedAtUtc, DueAtUtc) AS days_left  from finance.Invoices 
where PaidAmount < TotalAmount and DueAtUtc < GETDATE();

select InvoiceNumber,StudentId,TotalAmount,PaidAmount , (TotalAmount -  PaidAmount) AS remining_paid,DATEDIFF(day, DueAtUtc, GETDATE()) AS days_left ,
    CASE 
        WHEN DATEDIFF(day, DueAtUtc, GETDATE())  >= 60 OR (TotalAmount -  PaidAmount)  >=  10000  THEN 'urgent'
        WHEN DATEDIFF(day, DueAtUtc,  GETDATE())  >= 30   THEN 'Medium'
        ELSE 'Low'
    END  AS Chase_Invocie
from finance.Invoices  
where PaidAmount < TotalAmount and   DueAtUtc < GETDATE()
order by   
       CASE 
            WHEN DATEDIFF(day, DueAtUtc, GETDATE())  >= 60 OR (TotalAmount -  PaidAmount)  >=  10000 THEN 1
            WHEN DATEDIFF(day, DueAtUtc, GETDATE()) >= 30    THEN 2
            ELSE 3
        END asc,(TotalAmount -  PaidAmount)  desc;
