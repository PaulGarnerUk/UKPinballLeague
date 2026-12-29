CREATE TABLE [dbo].[LeagueMeet] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [SeasonId] INT NOT NULL,
    [RegionId] INT NOT NULL,
    [CompetitionId] INT NOT NULL,
    [MeetNumber] INT NOT NULL,
    [Status] TINYINT NULL,
    [Date] DATETIME NULL,
    [PracticeStart] DATETIME NULL,
    [PracticeEnd] DATETIME NULL,
    [CompetitionStart] DATETIME NULL,
    [CompetitionEnd] DATETIME NULL,
    [Location] NVARCHAR (50) NULL,
    [Address] NVARCHAR (500) NULL,
    [Host] NVARCHAR (100) NULL,
    [PublicVenue] BIT NULL,
    [LegacyIdentifier] VARCHAR (11) NULL,
    [Latitude] DECIMAL (8, 6) NULL,
    [Longitude] DECIMAL (9, 6) NULL,
    CONSTRAINT [PK_Meet] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_LeagueMeet_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_Meet_Region] FOREIGN KEY ([RegionId]) REFERENCES [dbo].[Region] ([Id]),
    CONSTRAINT [FK_Meet_Season] FOREIGN KEY ([SeasonId]) REFERENCES [dbo].[Season] ([Id])
);
GO

CREATE UNIQUE NONCLUSTERED INDEX [UniqueCompetitionId]
    ON [dbo].[LeagueMeet]([CompetitionId] ASC)
    INCLUDE([RegionId], [SeasonId], [MeetNumber]);
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Set true if this is a public venue, or false if it is a private address.  (Public venue could show full address/directions. Private venue should say ''contact x for address details'')', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'LeagueMeet', @level2type = N'COLUMN', @level2name = N'PublicVenue';
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'0=ToBeScheduled, 1=Planned, 2=InProgress, 3=Complete, 4=Cancelled, 5=Rescheduled', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'LeagueMeet', @level2type = N'COLUMN', @level2name = N'Status';
