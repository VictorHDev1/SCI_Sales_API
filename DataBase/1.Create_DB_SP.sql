-- =============================================
-- Author: Victor
-- Test: Senior Full Stack Developer (.NET)
-- Database: SCI_Sales_DB
-- Description: Product CRUD using Stored Procedures
-- =============================================
-------------------------------------------------------------
-- 1. CREATE DATABASE
-- Creates the database used by the application
-------------------------------------------------------------
CREATE  DATABASE SCI_Sales_DB
GO

-------------------------------------------------------------
-- 2. SELECT DATABASE
-- Switch context to the newly created database
-------------------------------------------------------------
USE SCI_Sales_DB
GO

-------------------------------------------------------------
-- 3. TABLE: Products
-- Stores product information managed by the application
--
-- Columns:
-- Id           : Primary key, auto increment
-- Name         : Product name
-- Description  : Product description
-- Price        : Product price
-- CreatedDate  : Date when the product was created
-------------------------------------------------------------
CREATE TABLE Products
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    Description NVARCHAR(500) NULL,
    Price DECIMAL(18,2) NOT NULL,
    CreatedDate DATETIME NOT NULL DEFAULT GETDATE()
)
GO

-------------------------------------------------------------
-- 4. STORED PROCEDURE: sp_CreateProduct
-- Description:
-- Inserts a new product into the Products table
-- and returns the generated Id
-------------------------------------------------------------
CREATE PROCEDURE sp_CreateProduct
(
    @Name NVARCHAR(200),
    @Description NVARCHAR(500),
    @Price DECIMAL(18,2)
)
AS
BEGIN

    INSERT INTO Products (Name, Description, Price)
    VALUES (@Name, @Description, @Price)

    -- Returns the Id of the inserted product
    SELECT SCOPE_IDENTITY()

END
GO

-------------------------------------------------------------
-- 5. STORED PROCEDURE: sp_GetProductById
-- Description:
-- Retrieves a single product by its Id
-------------------------------------------------------------
CREATE PROCEDURE sp_GetProductById
(
    @Id INT
)
AS
BEGIN

    SELECT *
    FROM Products
    WHERE Id = @Id

END
GO

-------------------------------------------------------------
-- 6. STORED PROCEDURE: sp_GetProducts
-- Description:
-- Returns all products ordered by creation date
-- (most recent first)
-------------------------------------------------------------
CREATE PROCEDURE sp_GetProducts
AS
BEGIN

    SELECT *
    FROM Products
    ORDER BY CreatedDate DESC

END
GO

-------------------------------------------------------------
-- 7. STORED PROCEDURE: sp_UpdateProduct
-- Description:
-- Updates product information
-- The modification date is updated automatically
-------------------------------------------------------------
CREATE PROCEDURE sp_UpdateProduct
(
    @Id INT,
    @Name NVARCHAR(200),
    @Description NVARCHAR(500),
    @Price DECIMAL(18,2)
)
AS
BEGIN

    UPDATE Products
    SET Name = @Name,
        Description = @Description,
        Price = @Price,
        CreatedDate = GETDATE() -- Update modification timestamp
    WHERE Id = @Id

END
GO

-------------------------------------------------------------
-- 8. STORED PROCEDURE: sp_DeleteProduct
-- Description:
-- Deletes a product from the Products table
-------------------------------------------------------------
CREATE PROCEDURE sp_DeleteProduct
(
    @Id INT
)
AS
BEGIN

    DELETE FROM Products
    WHERE Id = @Id

END
GO