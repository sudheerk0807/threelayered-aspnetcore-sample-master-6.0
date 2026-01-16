USE [Webshop]
GO

PRINT '--- Verify Tables ---'
SELECT CASE WHEN COUNT(*) = 2 THEN 'Tables exist' ELSE 'Tables MISSING' END AS TableStatus
FROM sys.objects 
WHERE object_id IN (OBJECT_ID(N'[dbo].[Customer]'), OBJECT_ID(N'[dbo].[CustomerSite]')) 
AND type in (N'U')
GO

PRINT '--- Verify Permissions ---'
SELECT dp.name AS DatabaseRole, mp.name AS DatabaseUser
FROM sys.database_role_members drm
JOIN sys.database_principals dp ON drm.role_principal_id = dp.principal_id
JOIN sys.database_principals mp ON drm.member_principal_id = mp.principal_id
WHERE mp.name = 'LP-BLR-SDS\CLOPS_Sudheer'
GO

PRINT '--- Verify Data Access ---'
SELECT TOP 5 * FROM [dbo].[Customer]
GO
