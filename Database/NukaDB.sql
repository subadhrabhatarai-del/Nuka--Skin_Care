CREATE DATABASE NukaDB;
GO
USE NukaDB;
GO
CREATE TABLE Users(
  UserId INT IDENTITY(1,1) PRIMARY KEY,
  FullName NVARCHAR(100) NOT NULL,
  Email NVARCHAR(150) NOT NULL UNIQUE,
  Phone NVARCHAR(20) NULL,
  SkinType NVARCHAR(30) NULL,
  PasswordHash NVARCHAR(200) NOT NULL,
  Salt NVARCHAR(100) NOT NULL,
  CreatedOn DATETIME NOT NULL DEFAULT GETDATE()
);
CREATE TABLE ContactMessages(
  MessageId INT IDENTITY(1,1) PRIMARY KEY,
  FullName NVARCHAR(100), Email NVARCHAR(150),
  Subject NVARCHAR(150), Message NVARCHAR(1000),
  SentOn DATETIME NOT NULL DEFAULT GETDATE()
);
CREATE TABLE Products(
  ProductId INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(100), Category NVARCHAR(50),
  Description NVARCHAR(200), Price DECIMAL(10,2), Image NVARCHAR(100)
);
INSERT INTO Products(Name,Category,Description,Price,Image) VALUES
('Nuka Red Ritual Set','Skincare Set','Cleanser, serum, mist and cream in one signature red collection.',2499,'n1.jpg'),
('Nuka Noble Essence Perfume','Perfume','A rich, warm fragrance with notes of rose, amber and wood.',1799,'n2.jpg'),
('Nuka Essence Gel Mask','Face Mask','Moisturizing gel cream mask for soft, plump, glowing skin.',799,'n3.jpg'),
('Nuka Botanical Leaf Extract','Wellness','Mullein leaf drops with astragalus and thyme, 30 ml.',1199,'n4.jpg'),
('Nuka Glow Boost Serum','Serum','10% Vitamin C with hyaluronic acid to brighten, firm and revive.',999,'n5.jpg'),
('Nuka Noir Rouge Perfume','Perfume','Bold crystal-cut bottle with deep red florals and musk.',1999,'n6.jpg'),
('Nuka Velvet Red Lipstick','Lipstick','Rich matte-satin colour in an iconic classic red shade.',599,'n7.jpg'),
('Nuka AHA 30% + BHA 2% Peel','Treatment','10-minute exfoliating facial peel for smoother, clearer skin.',899,'n8.jpg');

CREATE TABLE Consultations(
  ConsultId INT IDENTITY(1,1) PRIMARY KEY,
  FullName NVARCHAR(100), Contact NVARCHAR(150),
  Doctor NVARCHAR(100), Concern NVARCHAR(100), Message NVARCHAR(800),
  SentOn DATETIME NOT NULL DEFAULT GETDATE()
);

GO
USE NukaDB;
GO

DECLARE @AdminEmail NVARCHAR(150) = N'CHANGE_ME@example.com';

IF COL_LENGTH(N'dbo.Users', N'Role') IS NULL
    ALTER TABLE dbo.Users ADD Role NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Users_Role DEFAULT (N'Customer') WITH VALUES;

IF COL_LENGTH(N'dbo.Users', N'FailedLogins') IS NULL
    ALTER TABLE dbo.Users ADD FailedLogins INT NOT NULL
        CONSTRAINT DF_Users_FailedLogins DEFAULT (0) WITH VALUES;

IF COL_LENGTH(N'dbo.Users', N'LockoutUntil') IS NULL
    ALTER TABLE dbo.Users ADD LockoutUntil DATETIME NULL;

IF COL_LENGTH(N'dbo.Products', N'IsActive') IS NULL
    ALTER TABLE dbo.Products ADD IsActive BIT NOT NULL
        CONSTRAINT DF_Products_IsActive DEFAULT (1) WITH VALUES;

IF OBJECT_ID(N'dbo.CartItems', N'U') IS NULL
    EXEC(N'
        CREATE TABLE dbo.CartItems
        (
            UserId INT NOT NULL,
            ProductId INT NOT NULL,
            Quantity INT NOT NULL,
            CONSTRAINT PK_CartItems PRIMARY KEY (UserId, ProductId),
            CONSTRAINT FK_CartItems_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
            CONSTRAINT FK_CartItems_Products FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId)
        );');

IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
    EXEC(N'
        CREATE TABLE dbo.Orders
        (
            OrderId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Orders PRIMARY KEY,
            UserId INT NOT NULL,
            OrderDate DATETIME NOT NULL CONSTRAINT DF_Orders_OrderDate DEFAULT (GETDATE()),
            Status NVARCHAR(20) NOT NULL CONSTRAINT DF_Orders_Status DEFAULT (N''Pending''),
            Total DECIMAL(10,2) NOT NULL,
            FullName NVARCHAR(100) NOT NULL,
            Phone NVARCHAR(20) NOT NULL,
            Address NVARCHAR(300) NOT NULL,
            City NVARCHAR(80) NOT NULL,
            Pincode NVARCHAR(10) NOT NULL,
            PaymentMethod NVARCHAR(20) NOT NULL CONSTRAINT DF_Orders_PaymentMethod DEFAULT (N''COD''),
            CONSTRAINT FK_Orders_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId)
        );');

IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NULL
    EXEC(N'
        CREATE TABLE dbo.OrderItems
        (
            OrderItemId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_OrderItems PRIMARY KEY,
            OrderId INT NOT NULL,
            ProductId INT NOT NULL,
            ProductName NVARCHAR(150) NOT NULL,
            UnitPrice DECIMAL(10,2) NOT NULL,
            Quantity INT NOT NULL,
            CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES dbo.Orders(OrderId)
        );');

IF OBJECT_ID(N'dbo.Newsletter', N'U') IS NULL
    EXEC(N'
        CREATE TABLE dbo.Newsletter
        (
            NewsletterId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Newsletter PRIMARY KEY,
            Email NVARCHAR(150) NOT NULL CONSTRAINT UQ_Newsletter_Email UNIQUE,
            SubscribedOn DATETIME NOT NULL CONSTRAINT DF_Newsletter_SubscribedOn DEFAULT (GETDATE())
        );');

EXEC sys.sp_executesql
    N'UPDATE dbo.Users SET Role = N''Admin'' WHERE Email = @Email;',
    N'@Email NVARCHAR(150)',
    @Email = @AdminEmail;
