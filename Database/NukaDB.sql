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
