CREATE SEQUENCE dbo.InvoiceNumberSequence
AS BIGINT
START WITH 1
INCREMENT BY 1;

ALTER TABLE finance.Invoices
ADD CONSTRAINT DF_Invoices_InvoiceNumber
DEFAULT
(
    CONCAT(
        'LAB-INV-',
        YEAR(SYSUTCDATETIME()),
        '-',
        FORMAT(
            NEXT VALUE FOR dbo.InvoiceNumberSequence,
            '000000'
        )
    )
)
FOR InvoiceNumber;
INSERT INTO finance.Invoices
(
    StudentId,
    TermId,
    CurrencyCode,
    IssuedAtUtc,
    DueAtUtc,
    TotalAmount,
    PaidAmount,
    CreatedAtUtc,
    Status
)
OUTPUT
    INSERTED.Id,
    INSERTED.InvoiceNumber,
    INSERTED.StudentId,
    INSERTED.TotalAmount,
    INSERTED.PaidAmount,
    INSERTED.DueAtUtc
VALUES
(
    5,
    2,
    'EGP',
    SYSUTCDATETIME(),
    DATEADD(DAY, 30, SYSUTCDATETIME()),
    4500.00,
    0.00,
    SYSUTCDATETIME(),
    6
);