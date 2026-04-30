USE [U:\VISUALSTUDIO_PROJECTS\WEB460 WEEK1 GENNAT\APP_DATA\BOOKSTORE.MDF]
GO

DECLARE	@return_value Int,
		@id int

EXEC	@return_value = [dbo].[Insert Employee]
		@id = @id OUTPUT,
		@firstName = N'Tom',
		@lastName = N'Prestic',
		@email = N'tom@email.com',
		@phone = N'201-230-6819',
		@securityLevel = N'A',
		@hireDate = '02-23-2023',
		@userName = N'Blither',
		@passWord = N'Sea'

SELECT	@id as N'@id'

SELECT	@return_value as 'Return Value'

GO
