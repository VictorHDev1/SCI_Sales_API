-------------------------------------------------------------
-- AUDIT TABLE AND TRIGGERS SCRIPT
-- Technical Test - Product Management System
-- Author: Victor
-- Description:
-- This script creates an audit table and triggers to track
-- INSERT, UPDATE, and DELETE operations performed on the
-- Products table.
--
-- The audit mechanism stores:
-- - Product information affected by the operation
-- - Type of DML operation (INSERT, UPDATE, DELETE)
-- - Date of the change
-- - Application executing the operation
-- - Database user responsible for the change
-------------------------------------------------------------

-------------------------------------------------------------
-- 1. TABLE: Products_Audit
-- Description:
-- Stores historical records of modifications made to
-- the Products table for auditing and traceability.
-------------------------------------------------------------
USE SCI_Sales_DB
GO
CREATE TABLE Products_Audit
(
    -- Unique identifier for each audit record
    AuditId INT IDENTITY(1,1) PRIMARY KEY,

    -- Identifier of the affected product
    ProductId INT,

    -- Product information at the time of the operation
    Name NVARCHAR(200),
    Description NVARCHAR(500),
    Price DECIMAL(18,2),

    -- Type of database operation performed
    DMLAction VARCHAR(10),      -- INSERT / UPDATE / DELETE

    -- Date and time when the change occurred
    ChangeDate DATETIME,

    -- Application that executed the operation
    AppName VARCHAR(200),

    -- Database user responsible for the change
    DbUser VARCHAR(200)
)
GO

-------------------------------------------------------------
-- 2. TRIGGER: TR_Products_Insert
-- Description:
-- Captures INSERT operations on the Products table
-- and records the new data into the audit table.
--
-- SQL Server automatically provides the "inserted"
-- pseudo-table containing the newly inserted rows.
-------------------------------------------------------------
CREATE TRIGGER TR_Products_Insert
ON Products
AFTER INSERT
AS
BEGIN

    INSERT INTO Products_Audit
    (
        ProductId,
        Name,
        Description,
        Price,
        DMLAction,
        ChangeDate,
        AppName,
        DbUser
    )
    SELECT
        i.Id,
        i.Name,
        i.Description,
        i.Price,
        'INSERT',
        GETDATE(),      -- Date of the operation
        APP_NAME(),     -- Application executing the command
        SUSER_SNAME()   -- SQL Server login/user
    FROM inserted i

END
GO

-------------------------------------------------------------
-- 3. TRIGGER: TR_Products_Update
-- Description:
-- Captures UPDATE operations on the Products table
-- and stores the updated values into the audit table.
--
-- The "inserted" table contains the new values after
-- the update operation.
-------------------------------------------------------------
CREATE TRIGGER TR_Products_Update
ON Products
AFTER UPDATE
AS
BEGIN

    INSERT INTO Products_Audit
    (
        ProductId,
        Name,
        Description,
        Price,
        DMLAction,
        ChangeDate,
        AppName,
        DbUser
    )
    SELECT
        i.Id,
        i.Name,
        i.Description,
        i.Price,
        'UPDATE',
        GETDATE(),
        APP_NAME(),
        SUSER_SNAME()
    FROM inserted i

END
GO

-------------------------------------------------------------
-- 4. TRIGGER: TR_Products_Delete
-- Description:
-- Captures DELETE operations on the Products table
-- and records the removed data in the audit table.
--
-- The "deleted" pseudo-table contains the records
-- removed from the Products table.
-------------------------------------------------------------
CREATE TRIGGER TR_Products_Delete
ON Products
AFTER DELETE
AS
BEGIN

    INSERT INTO Products_Audit
    (
        ProductId,
        Name,
        Description,
        Price,
        DMLAction,
        ChangeDate,
        AppName,
        DbUser
    )
    SELECT
        d.Id,
        d.Name,
        d.Description,
        d.Price,
        'DELETE',
        GETDATE(),
        APP_NAME(),
        SUSER_SNAME()
    FROM deleted d

END
GO