USE NukaDB;
GO

DECLARE @AdminEmail NVARCHAR(150) = N'subadhrabhatarai@gmail.com';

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
