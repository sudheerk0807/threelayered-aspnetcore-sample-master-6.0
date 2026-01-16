USE [Webshop]
GO

DECLARE @User nvarchar(50) = 'LP-BLR-SDS\CLOPS_Sudheer'

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = @User)
BEGIN
    CREATE USER [LP-BLR-SDS\CLOPS_Sudheer] FOR LOGIN [LP-BLR-SDS\CLOPS_Sudheer]
END

ALTER ROLE [db_owner] ADD MEMBER [LP-BLR-SDS\CLOPS_Sudheer]
GO
