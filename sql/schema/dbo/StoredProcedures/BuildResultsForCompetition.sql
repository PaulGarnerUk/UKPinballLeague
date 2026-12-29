CREATE PROCEDURE BuildResultsForCompetition
    @CompetitionId INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @ExcludeNonLeaguePlayers BIT = 1 -- set to 1 to exclude non-league players from results (or 0 to include)

	-- Delete any existing results before recreating
	DELETE FROM Result WHERE CompetitionId = @CompetitionId

	-- Conditionally build a table variable containing excluded player ids
	DECLARE @ExcludedPlayerIds TABLE (PlayerId INT)
	IF (@ExcludeNonLeaguePlayers = 1) BEGIN
		INSERT INTO @ExcludedPlayerIds (PlayerId) 
		SELECT PlayerId 
		FROM CompetitionPlayer
		WHERE CompetitionPlayer.CompetitionId = @CompetitionId
		AND CompetitionPlayer.ExcludeFromResults = 1
		END

	-- Calculate number of players at meet
	DECLARE @TotalPlayers INT
	SET @TotalPlayers = (SELECT COUNT(DISTINCT(PlayerId))
		FROM Score 
		WHERE CompetitionId = @CompetitionId
		AND PlayerId NOT IN (SELECT PlayerId FROM @ExcludedPlayerIds));

	WITH MeetScores AS
	(
		SELECT
		Score.PlayerId AS 'PlayerId',
		Score.MachineId AS 'MachineId',
		Score.Score,
		RANK() OVER (PARTITION BY Score.MachineId ORDER BY Score.Score DESC) AS 'Position',
		(COUNT(*) OVER (PARTITION BY Score.MachineId)) - (RANK() OVER (PARTITION BY Score.MachineId ORDER BY Score.Score DESC)) + 1  AS 'Points'
		FROM Score
		WHERE CompetitionId = @CompetitionId
		AND Score.PlayerId NOT IN (SELECT PlayerId FROM @ExcludedPlayerIds)
	),
	BonusPoints AS
	(
		SELECT
		TopScore.PlayerId,
		1 AS BonusPoint
		FROM MeetScores AS TopScore
		INNER JOIN MeetScores AS SecondScore ON SecondScore.MachineId = TopScore.MachineId AND SecondScore.Position = 2
		WHERE TopScore.Position = 1
		AND (TopScore.Score >= (SecondScore.Score * 2))
	),
	TotalPoints AS
	(
		SELECT
		MeetScores.PlayerId,
		SUM(MeetScores.Points)
		+ (SELECT COALESCE(SUM(BonusPoints.BonusPoint),0) FROM BonusPoints WHERE BonusPoints.PlayerId = MeetScores.PlayerId)
		  AS TotalPoints
		FROM MeetScores
		GROUP BY MeetScores.PlayerId
	),
	RankedResults AS
	(
		SELECT
		PlayerId AS 'PlayerId',
		TotalPoints.TotalPoints AS 'Score',
		RANK() OVER (ORDER BY (TotalPoints.TotalPoints) DESC) AS 'Position',
		CASE WHEN (((ROW_NUMBER() OVER (ORDER BY (TotalPoints.TotalPoints) ASC))-@TotalPlayers)+20) < 0 THEN 0 
		  ELSE (((ROW_NUMBER() OVER (ORDER BY (TotalPoints.TotalPoints) ASC))-@TotalPlayers)+20) 
		  END as 'Points'
		FROM TotalPoints
	)

	-- Insert results into the database
	INSERT INTO Result (CompetitionId, PlayerId, Score, Position, Points) 
	SELECT
		@CompetitionId, PlayerId, Score, Position, 
		CASE
			-- When two (or more) players have the same position, then sum the points and divide by the number of players
			WHEN (SELECT COUNT(*) FROM RankedResults WHERE Position = r.Position) > 1 THEN (
				SELECT CAST(SUM(RankedResults.Points) AS float) FROM RankedResults WHERE Position = r.Position ) / (SELECT COUNT(*) FROM RankedResults WHERE Position = r.Position
			) ELSE (
				r.Points
			)
		END 
	FROM RankedResults r


END;
