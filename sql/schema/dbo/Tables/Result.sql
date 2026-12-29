CREATE TABLE [dbo].[Result] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionId] INT NOT NULL,
    [PlayerId] INT NOT NULL,
    [Score] DECIMAL (5, 2) NULL,
    [Points] DECIMAL (5, 2) NULL,
    [Position] INT NULL,
    CONSTRAINT [PK_Result] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_Result_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_Result_Player] FOREIGN KEY ([PlayerId]) REFERENCES [dbo].[Player] ([Id])
);
GO

CREATE NONCLUSTERED INDEX [CompetitionAndPlayer]
    ON [dbo].[Result]([CompetitionId] ASC, [PlayerId] ASC)
    INCLUDE([Points]);
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'League points, based on score awarded in this competition.', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Result', @level2type = N'COLUMN', @level2name = N'Points';
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Finishing position in this competition. When two or more players match score, then rank is also equal. (Recommend to sort by Position and PlayerId for consistency)', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Result', @level2type = N'COLUMN', @level2name = N'Position';
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Total of points awarded based on games played in this competition.', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Result', @level2type = N'COLUMN', @level2name = N'Score';
