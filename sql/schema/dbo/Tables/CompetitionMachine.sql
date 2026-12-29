CREATE TABLE [dbo].[CompetitionMachine] (
    [Id] INT IDENTITY (1, 1) NOT NULL,
    [CompetitionId] INT NOT NULL,
    [MachineId] INT NOT NULL,
    [Notes] NVARCHAR (500) NULL,
    CONSTRAINT [PK_CompetitionMachine] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_CompetitionMachine_Competition] FOREIGN KEY ([CompetitionId]) REFERENCES [dbo].[Competition] ([Id]),
    CONSTRAINT [FK_CompetitionMachine_Machine] FOREIGN KEY ([MachineId]) REFERENCES [dbo].[Machine] ([Id])
);
GO

EXECUTE sp_addextendedproperty @name = N'MS_Description', @value = N'Allows director to enter notes, such as ''play extra balls''.', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'CompetitionMachine', @level2type = N'COLUMN', @level2name = N'Notes';
