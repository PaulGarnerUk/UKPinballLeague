CREATE TABLE [dbo].[CompetitionPlayer] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionId] INT NOT NULL,
    [PlayerId] INT NOT NULL,
    [ExcludeFromResults] BIT CONSTRAINT [DF_CompetitionPlayer_ExcludeFromResults] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_CompetitionPlayer] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_CompetitionPlayer_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_CompetitionPlayer_Player] FOREIGN KEY ([PlayerId]) REFERENCES [dbo].[Player] ([Id])
);
