USE [U:\VISUALSTUDIO_PROJECTS\WEB460 WEEK1 GENNAT\APP_DATA\BOOKSTORE.MDF]
GO

DECLARE	@return_value Int

EXEC	@return_value = [dbo].[VerifyUser]
		@userName = N'Blither',
		@password = N'Sky'

SELECT	@return_value as 'Return Value'

GO
