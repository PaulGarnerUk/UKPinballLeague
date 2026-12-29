CREATE TABLE [dbo].[LeagueRegionalFinal] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [SeasonId] INT NOT NULL,
    [RegionId] INT NOT NULL,
    [CompetitionId] INT NOT NULL,
    [Round] NVARCHAR (20) NULL,
    [Status] TINYINT NULL,
    [Date] DATETIME NULL,
    [PracticeStart] DATETIME NULL,
    [CompetitionStart] DATETIME NULL,
    [Location] NVARCHAR (50) NULL,
    [Address] NVARCHAR (500) NULL,
    [Host] NVARCHAR (100) NULL,
    [PublicVenue] BIT NULL,
    CONSTRAINT [PK_LeagueRegionalFinal] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_LeagueRegionalFinal_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_LeagueRegionalFinal_Region] FOREIGN KEY ([RegionId]) REFERENCES [dbo].[Region] ([Id]),
    CONSTRAINT [FK_LeagueRegionalFinal_Season] FOREIGN KEY ([SeasonId]) REFERENCES [dbo].[Season] ([Id])
);
