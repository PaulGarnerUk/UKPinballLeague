CREATE TABLE [dbo].[Region] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [Name] NVARCHAR (100) NOT NULL,
    [Synonym] NVARCHAR (10) NOT NULL,
    [Director] NVARCHAR (100) NULL,
    [DirectorEmail] NVARCHAR (100) NULL,
    [SortOrder] INT CONSTRAINT [DF_Region_SortOrder] DEFAULT ((99)) NOT NULL,
    CONSTRAINT [PK_Region] PRIMARY KEY CLUSTERED ([Id] ASC)
);
