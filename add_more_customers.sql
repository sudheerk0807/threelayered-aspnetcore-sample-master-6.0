USE [Webshop]
GO

-- Add more customers to the database
INSERT INTO [dbo].[Customer] ([Name], [Email], [Login], [Password], [BankAccount]) 
VALUES 
    ('Michael Johnson', 'michael@example.com', 'michael', 'password', '1234567890'),
    ('Sarah Williams', 'sarah@example.com', 'sarah', 'password', '0987654321'),
    ('Robert Brown', 'robert@example.com', 'robert', 'password', '1122334455'),
    ('Emily Davis', 'emily@example.com', 'emily', 'password', '5544332211'),
    ('David Miller', 'david@example.com', 'david', 'password', '9876543210');

-- Add customer sites for the new customers
DECLARE @CustomerID INT;

-- Get Michael Johnson's ID
SELECT @CustomerID = ID FROM [dbo].[Customer] WHERE [Email] = 'michael@example.com'
INSERT INTO [dbo].[CustomerSite] ([Street], [City], [ZipCode], [Tel], [CustomerID])
VALUES ('123 Main St', 'New York', '1001', '555-0001', @CustomerID);

-- Get Sarah Williams' ID
SELECT @CustomerID = ID FROM [dbo].[Customer] WHERE [Email] = 'sarah@example.com'
INSERT INTO [dbo].[CustomerSite] ([Street], [City], [ZipCode], [Tel], [CustomerID])
VALUES ('456 Oak Ave', 'Los Angeles', '9001', '555-0002', @CustomerID);

-- Get Robert Brown's ID
SELECT @CustomerID = ID FROM [dbo].[Customer] WHERE [Email] = 'robert@example.com'
INSERT INTO [dbo].[CustomerSite] ([Street], [City], [ZipCode], [Tel], [CustomerID])
VALUES ('789 Pine Rd', 'Chicago', '6001', '555-0003', @CustomerID);

-- Get Emily Davis' ID
SELECT @CustomerID = ID FROM [dbo].[Customer] WHERE [Email] = 'emily@example.com'
INSERT INTO [dbo].[CustomerSite] ([Street], [City], [ZipCode], [Tel], [CustomerID])
VALUES ('321 Elm St', 'Houston', '7001', '555-0004', @CustomerID);

-- Get David Miller's ID
SELECT @CustomerID = ID FROM [dbo].[Customer] WHERE [Email] = 'david@example.com'
INSERT INTO [dbo].[CustomerSite] ([Street], [City], [ZipCode], [Tel], [CustomerID])
VALUES ('654 Maple Dr', 'Phoenix', '8501', '555-0005', @CustomerID);

-- Update MainCustomerSiteID for new customers
UPDATE c SET c.MainCustomerSiteID = cs.ID
FROM [dbo].[Customer] c
JOIN [dbo].[CustomerSite] cs ON c.ID = cs.CustomerID
WHERE c.Email IN ('michael@example.com', 'sarah@example.com', 'robert@example.com', 'emily@example.com', 'david@example.com');

PRINT 'Successfully added 5 new customers with their sites!';
GO

-- Verify the data
SELECT '--- Total Customers ---' AS Status;
SELECT COUNT(*) AS TotalCustomers FROM [dbo].[Customer];
GO

SELECT '--- All Customers ---' AS Status;
SELECT ID, [Name], [Email], [BankAccount] FROM [dbo].[Customer];
GO

SELECT '--- Customer Sites ---' AS Status;
SELECT cs.ID, cs.Street, cs.City, cs.ZipCode, cs.Tel, c.[Name]
FROM [dbo].[CustomerSite] cs
JOIN [dbo].[Customer] c ON cs.CustomerID = c.ID;
GO
