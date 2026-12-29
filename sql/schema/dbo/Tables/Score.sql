CREATE TABLE [dbo].[Score] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionId] INT NULL,
    [PlayerId] INT NOT NULL,
    [MachineId] INT NOT NULL,
    [Score] BIGINT NULL,
    CONSTRAINT [PK_Score] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_Score_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_Score_Machine] FOREIGN KEY ([MachineId]) REFERENCES [dbo].[Machine] ([Id]),
    CONSTRAINT [FK_Score_Player] FOREIGN KEY ([PlayerId]) REFERENCES [dbo].[Player] ([Id])
);
GO

CREATE NONCLUSTERED INDEX ['CompetitionId']
    ON [dbo].[Score]([CompetitionId] ASC)
    INCLUDE([PlayerId], [MachineId], [Score]);
GO

CREATE NONCLUSTERED INDEX [MachineAndPlayerScores]
    ON [dbo].[Score]([PlayerId] ASC, [MachineId] ASC)
    INCLUDE([Score]);
GO

CREATE NONCLUSTERED INDEX [MachineScoresAndPlayers]
    ON [dbo].[Score]([MachineId] ASC, [Score] DESC)
    INCLUDE([PlayerId], [CompetitionId]);
GO

CREATE NONCLUSTERED INDEX [MachineScores]
    ON [dbo].[Score]([MachineId] ASC)
    INCLUDE([Score], [CompetitionId]);
