CREATE PROCEDURE [dbo].[AddSection]
	@SectionId INT,
	@SectionName VARCHAR(50)
AS
BEGIN
	IF (TRIM(@SectionName) = '')
	BEGIN
		RAISERROR('No Empty', 16, 1);
		RETURN;
	END

	INSERT INTO [Section] ([Id], [SectionName])
		VALUES (@SectionId, @SectionName)
END
