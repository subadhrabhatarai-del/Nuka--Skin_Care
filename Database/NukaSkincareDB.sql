/* Run this script in SQL Server Management Studio (SSMS). */
IF DB_ID(N'NukaSkincareDB') IS NULL
    CREATE DATABASE NukaSkincareDB;
GO
USE NukaSkincareDB;
GO

IF OBJECT_ID('dbo.ContactMessages', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.ContactMessages
    (
        MessageId INT IDENTITY(1,1) PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL,
        Subject NVARCHAR(150) NOT NULL,
        Message NVARCHAR(2000) NOT NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_ContactMessages_CreatedAt DEFAULT(GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.Users', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users
    (
        UserId INT IDENTITY(1,1) PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL UNIQUE,
        PasswordHash NVARCHAR(300) NOT NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT(GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.Products', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        ProductId INT IDENTITY(1,1) PRIMARY KEY,
        ProductName NVARCHAR(120) NOT NULL,
        Description NVARCHAR(500) NULL,
        Price DECIMAL(10,2) NOT NULL,
        Category NVARCHAR(50) NOT NULL,
        IsActive BIT NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT(1)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products(ProductName, Description, Price, Category) VALUES
    (N'Gentle Daily Cleanser', N'A simple first step for your daily skincare routine.', 499.00, N'Cleanser'),
    (N'Dewdrop Hydration Serum', N'Lightweight comfort, morning to night.', 699.00, N'Serum'),
    (N'Cloud Soft Moisturiser', N'A cosy finish for your everyday ritual.', 599.00, N'Moisturiser'),
    (N'Petal Soft Toner', N'A light, refreshing pause between steps.', 449.00, N'Toner'),
    (N'Rose Glow Facial Oil', N'A slow, luminous finishing touch.', 799.00, N'Serum'),
    (N'Moonmilk Night Mask', N'Your evening, wrapped in a little comfort.', 649.00, N'Moisturiser');
END
GO

