CREATE TABLE [dbo].[Season] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [SeasonNumber] INT NOT NULL,
    [Name] NVARCHAR (100) NOT NULL,
    [Year] INT NULL,
    CONSTRAINT [PK_Season] PRIMARY KEY CLUSTERED ([Id] ASC)
);
