CREATE TABLE [dbo].[Player] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [Name] NVARCHAR (100) NOT NULL,
    [IfpaId] INT NULL,
    [EmailAddress] NVARCHAR (100) NULL,
    CONSTRAINT [PK_Player] PRIMARY KEY CLUSTERED ([Id] ASC)
);
