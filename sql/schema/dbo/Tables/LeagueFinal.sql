CREATE TABLE [dbo].[LeagueFinal] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionId] INT NOT NULL,
    [Description] NVARCHAR (100) NOT NULL,
    [SeasonId] INT NOT NULL,
    [Round] NVARCHAR (20) NULL,
    [RegionId] INT NULL,
    CONSTRAINT [PK_LeagueFinals] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_LeagueFinals_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_LeagueFinals_Season] FOREIGN KEY ([SeasonId]) REFERENCES [dbo].[Season] ([Id])
);
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Mnemonic used to perform sorting, eg ''A1'', ''A2'' .. ''B1'', B2'' etc', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'LeagueFinal', @level2type = N'COLUMN', @level2name = N'Round';
