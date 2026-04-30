
CREATE PROCEDURE [dbo].[Insert Employee]
	@id int output,
	@firstName VARCHAR (50),
	@lastName VARCHAR (50),
	@email VARCHAR (50),
	@phone VARCHAR (50),
	@securityLevel VARCHAR(1),
	@hireDate SMALLDATETIME,
	@userName VARCHAR(50),
	@passWord VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;
	INSERT INTO [dbo].[Employee] ([firstName], [lastName], [email], [phone], [securityLevel], [hireDate], [userName], [password]) 
			VALUES (@firstName, @lastName, @email, @phone, @securityLevel, @hireDate, @userName, @passWord)
	SET @id=SCOPE_IDENTITY()
	RETURN @id
END