CREATE TABLE [dbo].[Competition] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionType] INT NOT NULL,
    [Name] NVARCHAR (250) NULL,
    CONSTRAINT [PK_Competition] PRIMARY KEY CLUSTERED ([Id] ASC)
);
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'0=LeagueMeet,1=LeagueFinal', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'Competition', @level2type = N'COLUMN', @level2name = N'CompetitionType';
