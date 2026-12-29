CREATE TABLE [dbo].[ApiKey] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [EmailAddress] NVARCHAR (100) NOT NULL,
    [ApikeyHash] BINARY (32) NOT NULL,
    [EmailConfirmed] BIT NOT NULL,
    [FirstUsed] DATETIME NULL,
    [LastUsed] DATETIME NULL,
    CONSTRAINT [PK_ApiKey] PRIMARY KEY CLUSTERED ([Id] ASC)
);
