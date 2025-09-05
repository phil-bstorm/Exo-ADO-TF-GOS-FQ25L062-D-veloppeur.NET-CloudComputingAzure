CREATE PROCEDURE [dbo].[AddStudent]
	@FirstName VARCHAR(50),
	@LastName VARChAR(50),
	@SectionId INT,
	@BirthDate DATETIME2,
	@YearResult INT,
	@Active BIT = 1,

	@StudentId INT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	INSERT INTO [Student] ([FirstName], [LastName], [SectionId], [YearResult], [BirthDate], [Active])
		VALUES (@FirstName, @LastName, @SectionId, @YearResult, @BirthDate, @Active);

	SET @StudentId = SCOPE_IDENTITY();
END
