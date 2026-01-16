USE [Webshop]
GO

-- Create Customer table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Customer]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Customer](
    [ID] [int] IDENTITY(1,1) NOT NULL,
    [Name] [nvarchar](50) NULL,
    [BankAccount] [varchar](50) NULL,
    [Login] [nvarchar](50) NULL,
    [Password] [nvarchar](50) NULL,
    [Email] [varchar](50) NULL,
    [MainCustomerSiteID] [int] NULL,
 CONSTRAINT [PK_Customer] PRIMARY KEY CLUSTERED 
(
    [ID] ASC
)
)
END
GO

-- Create CustomerSite table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CustomerSite]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[CustomerSite](
    [ID] [int] IDENTITY(1,1) NOT NULL,
    [ZipCode] [varchar](4) NULL,
    [City] [nvarchar](50) NULL,
    [Street] [nvarchar](50) NULL,
    [Tel] [varchar](15) NULL,
    [Fax] [varchar](15) NULL,
    [CustomerID] [int] NULL,
 CONSTRAINT [PK_CustomerSite] PRIMARY KEY CLUSTERED 
(
    [ID] ASC
)
)
END
GO

-- Add Foreign Keys
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Customer_CustomerSite_MainCustomerSiteID]'))
ALTER TABLE [dbo].[Customer]  WITH CHECK ADD  CONSTRAINT [FK_Customer_CustomerSite_MainCustomerSiteID] FOREIGN KEY([MainCustomerSiteID])
REFERENCES [dbo].[CustomerSite] ([ID])
GO

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_CustomerSite_Customer_CustomerID]'))
ALTER TABLE [dbo].[CustomerSite]  WITH CHECK ADD  CONSTRAINT [FK_CustomerSite_Customer_CustomerID] FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([ID])
GO

-- Seed Data (Optional)
IF NOT EXISTS (SELECT * FROM [dbo].[Customer])
BEGIN
    INSERT INTO [dbo].[Customer] ([Name], [Email], [Login], [Password]) VALUES ('John Doe', 'john@example.com', 'john', 'password');
    INSERT INTO [dbo].[Customer] ([Name], [Email], [Login], [Password]) VALUES ('Jane Smith', 'jane@example.com', 'jane', 'password');
END
GO
