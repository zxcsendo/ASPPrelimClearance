-- PRELIM ASP CLEARANCE - SQL Server (SSMS / SQLEXPRESS)
-- Run in SSMS against .\SQLEXPRESS if needed.

IF DB_ID(N'PrelimAspClearance') IS NULL
BEGIN
    CREATE DATABASE PrelimAspClearance;
END
GO

USE PrelimAspClearance;
GO

IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        Username NVARCHAR(50) NOT NULL PRIMARY KEY,
        PasswordHash NVARCHAR(128) NOT NULL,
        SecurityAnswerHash NVARCHAR(128) NOT NULL,
        FullName NVARCHAR(100) NULL,
        Age NVARCHAR(10) NULL,
        Gender NVARCHAR(20) NULL,
        CourseSection NVARCHAR(50) NULL,
        Address NVARCHAR(250) NULL,
        StudentNo NVARCHAR(50) NULL,
        ContactNo NVARCHAR(50) NULL,
        PhotoPath NVARCHAR(260) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.MenuItems', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.MenuItems (
        Id NVARCHAR(32) NOT NULL PRIMARY KEY,
        Name NVARCHAR(100) NOT NULL,
        Category NVARCHAR(50) NOT NULL,
        Price DECIMAL(10,2) NOT NULL,
        ImagePath NVARCHAR(260) NULL,
        Available BIT NOT NULL CONSTRAINT DF_Menu_Available DEFAULT(1),
        Stock INT NOT NULL CONSTRAINT DF_Menu_Stock DEFAULT(0),
        Sold INT NOT NULL CONSTRAINT DF_Menu_Sold DEFAULT(0)
    );
END
GO

IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Username NVARCHAR(50) NOT NULL,
        OrderType NVARCHAR(30) NOT NULL,
        PaymentMethod NVARCHAR(30) NOT NULL,
        Total DECIMAL(10,2) NOT NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Orders_CreatedAt DEFAULT(GETDATE())
    );
END
GO

IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderItems (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        OrderId INT NOT NULL,
        MenuItemId NVARCHAR(32) NULL,
        ItemName NVARCHAR(100) NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,
        Qty INT NOT NULL,
        CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES dbo.Orders(Id)
    );
END
GO

IF OBJECT_ID(N'dbo.CalcHistory', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.CalcHistory (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Username NVARCHAR(50) NOT NULL,
        Expression NVARCHAR(200) NOT NULL,
        ResultValue NVARCHAR(100) NOT NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Calc_CreatedAt DEFAULT(GETDATE())
    );
END
GO
