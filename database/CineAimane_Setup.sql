/*
Transferable setup script for CineAimane.
1) Optionally change database name below.
2) Execute this script in SQL Server Management Studio.
3) It is idempotent for migrations and safe to re-run.
*/

IF DB_ID(N'CineAimane_Dev') IS NULL
BEGIN
    CREATE DATABASE [CineAimane_Dev];
END
GO

USE [CineAimane_Dev];
GO

IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221125165031_CineAimaneMigration')
BEGIN
    CREATE TABLE [Admins] (
        [Id] int NOT NULL IDENTITY,
        [Username] nvarchar(max) NOT NULL,
        [Password] nvarchar(15) NOT NULL,
        CONSTRAINT [PK_Admins] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221125165031_CineAimaneMigration')
BEGIN
    CREATE TABLE [Movies] (
        [Id] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [ReleaseDate] datetime2 NOT NULL,
        [Genres] nvarchar(max) NOT NULL,
        [Duration] nvarchar(max) NOT NULL,
        [Rating] int NOT NULL,
        [Director] nvarchar(max) NOT NULL,
        [Cast] nvarchar(max) NOT NULL,
        [Poster] nvarchar(max) NOT NULL,
        [Backdrop] nvarchar(max) NOT NULL,
        [Trailer] nvarchar(max) NOT NULL,
        [Overview] nvarchar(max) NOT NULL,
        [StartDate] datetime2 NOT NULL,
        [EndDate] datetime2 NOT NULL,
        CONSTRAINT [PK_Movies] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221125165031_CineAimaneMigration')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221125165031_CineAimaneMigration', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221204193951_CineAimaneMigration2')
BEGIN
    ALTER TABLE [Movies] ADD [Showtimes] nvarchar(max) NOT NULL DEFAULT N'';
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221204193951_CineAimaneMigration2')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221204193951_CineAimaneMigration2', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    DROP TABLE [Admins];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] nvarchar(450) NOT NULL,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] nvarchar(450) NOT NULL,
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(128) NOT NULL,
        [ProviderKey] nvarchar(128) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] nvarchar(450) NOT NULL,
        [RoleId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] nvarchar(450) NOT NULL,
        [LoginProvider] nvarchar(128) NOT NULL,
        [Name] nvarchar(128) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''e7ff2923-415c-431e-a2df-4171c8a4b239'', 0, N''89e392b7-61fe-4b3c-8ef9-8b9c05a4924e'', N''aimanecouissi@cineaimane.com'', CAST(1 AS bit), CAST(0 AS bit), NULL, N''AIMANECOUISSI@CINEAIMANE.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEMm6tSceuHhJcvrpCealv3wmB/UyauyBDnRLwltPHMpwZIp4ErPVJUSpq5A43sSEXA=='', NULL, CAST(0 AS bit), N''8dea6f1d-ec92-4fe2-b3db-6a1c5607aa2e'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210181221_CineAimaneMigration3')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221210181221_CineAimaneMigration3', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210232818_CineAimaneMigration4')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''e7ff2923-415c-431e-a2df-4171c8a4b239'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210232818_CineAimaneMigration4')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''87813b75-c5d0-4e19-946d-2a47eb5d6af1'', 0, N''054b7e52-0c8c-4cf4-85dd-80c03041e326'', N''aimanecouissi@cineaimane.com'', CAST(1 AS bit), CAST(0 AS bit), NULL, N''AIMANECOUISSI@CINEAIMANE.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAED7D9zqCmlujwbQw1jlb3aesw6MPKsgoZ8MbDvyjMBeIIvouIFygrA5s3vo2HQTvzQ=='', NULL, CAST(0 AS bit), N''66bf4d80-4d1e-44a7-9328-207f9ffa47fd'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221210232818_CineAimaneMigration4')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221210232818_CineAimaneMigration4', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221214160744_CineAimaneMigration5')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''87813b75-c5d0-4e19-946d-2a47eb5d6af1'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221214160744_CineAimaneMigration5')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''74f2e3ea-68d8-48f9-b9a3-5df5683fed98'', 0, N''6a4247c3-75de-493a-9a43-b96daa4a757f'', N''aimanecouissi@cineaimane.com'', CAST(1 AS bit), CAST(0 AS bit), NULL, N''AIMANECOUISSI@CINEAIMANE.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEC+I53MQDHextJ5R61gfIVVMr+1tYRdGfH98UyKaI3dpmsAFPE6yvXl7zozE9+XuYA=='', NULL, CAST(0 AS bit), N''a8dd519c-e980-4c93-8f16-7a98757b2fc1'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221214160744_CineAimaneMigration5')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221214160744_CineAimaneMigration5', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221215205621_CineAimaneMigration6')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''74f2e3ea-68d8-48f9-b9a3-5df5683fed98'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221215205621_CineAimaneMigration6')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''6d14a302-1128-42a4-976a-40ee85045c75'', 0, N''ad4e2481-8b75-427d-9505-9832feb96e1b'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEHuS49jnIgx+mWtb6tSltKPgObQ7CESdhnzY2cDnJqMgMtTnIi2KoHTTSTia7aDHrg=='', NULL, CAST(0 AS bit), N''b683c24e-5e04-4958-ad53-4b764332e0eb'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20221215205621_CineAimaneMigration6')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20221215205621_CineAimaneMigration6', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''6d14a302-1128-42a4-976a-40ee85045c75'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    DECLARE @var0 sysname;
    SELECT @var0 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Movies]') AND [c].[name] = N'Showtimes');
    IF @var0 IS NOT NULL EXEC(N'ALTER TABLE [Movies] DROP CONSTRAINT [' + @var0 + '];');
    ALTER TABLE [Movies] DROP COLUMN [Showtimes];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    CREATE TABLE [Showtime] (
        [Id] int NOT NULL IDENTITY,
        [Time] nvarchar(max) NOT NULL,
        [MovieId] int NOT NULL,
        CONSTRAINT [PK_Showtime] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Showtime_Movies_MovieId] FOREIGN KEY ([MovieId]) REFERENCES [Movies] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''f3885486-973a-419e-ab9e-29ca07d87b5a'', 0, N''499c85e4-b0a8-4cc1-9317-65d327e8fd76'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEG+Jzrt1p5dvd2ac01TrnInLqM3X6eGBMsLVHZ4mNNHa7HkKH5pBiARiCXBqOQWx4A=='', NULL, CAST(0 AS bit), N''c3f8114c-417b-4b08-a7b3-d69566a2395b'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    CREATE INDEX [IX_Showtime_MovieId] ON [Showtime] ([MovieId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111190645_CineAimaneMigration7')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230111190645_CineAimaneMigration7', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    ALTER TABLE [Showtime] DROP CONSTRAINT [FK_Showtime_Movies_MovieId];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    ALTER TABLE [Showtime] DROP CONSTRAINT [PK_Showtime];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''f3885486-973a-419e-ab9e-29ca07d87b5a'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    EXEC sp_rename N'[Showtime]', N'Showtimes';
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    EXEC sp_rename N'[Showtimes].[IX_Showtime_MovieId]', N'IX_Showtimes_MovieId', N'INDEX';
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    ALTER TABLE [Showtimes] ADD CONSTRAINT [PK_Showtimes] PRIMARY KEY ([Id]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''2b85d471-35bb-47f3-a793-bc8e95f70f31'', 0, N''5575d7f5-d3ab-4773-a056-11b35548a88f'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEGZOwqJ2g8um9lflFcRmMQ80xuXVRxp7enDbLgCQ2FqOtrcD0fj124ssKm3kOJAJrw=='', NULL, CAST(0 AS bit), N''5cf4cb8a-3aac-4f93-94ad-c08728ca0787'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    ALTER TABLE [Showtimes] ADD CONSTRAINT [FK_Showtimes_Movies_MovieId] FOREIGN KEY ([MovieId]) REFERENCES [Movies] ([Id]) ON DELETE CASCADE;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230111193230_CineAimaneMigration8')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230111193230_CineAimaneMigration8', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230113135434_CineAimaneMigration9')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''2b85d471-35bb-47f3-a793-bc8e95f70f31'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230113135434_CineAimaneMigration9')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''5a438b9d-4643-4254-be5e-6d90c6f3f0c7'', N''990fab35-f149-4c81-9037-28262e1f07ba'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230113135434_CineAimaneMigration9')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''01e06dd5-0e1d-414c-89b7-56450d0df8b6'', 0, N''f497eda4-2c52-4b4d-9c98-01f70241c85f'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEDQeXhosTsFtDwZodNFvEDK/yEfzWmp7nlwaOPqZ2++JOK6wRo4jCSSNBretMBmrLA=='', NULL, CAST(0 AS bit), N''7acce675-47c0-4abe-becd-fefb870f354d'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230113135434_CineAimaneMigration9')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''5a438b9d-4643-4254-be5e-6d90c6f3f0c7'', N''01e06dd5-0e1d-414c-89b7-56450d0df8b6'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230113135434_CineAimaneMigration9')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230113135434_CineAimaneMigration9', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''5a438b9d-4643-4254-be5e-6d90c6f3f0c7'' AND [UserId] = N''01e06dd5-0e1d-414c-89b7-56450d0df8b6'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''5a438b9d-4643-4254-be5e-6d90c6f3f0c7'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''01e06dd5-0e1d-414c-89b7-56450d0df8b6'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    DECLARE @var1 sysname;
    SELECT @var1 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUserTokens]') AND [c].[name] = N'Name');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUserTokens] DROP CONSTRAINT [' + @var1 + '];');
    ALTER TABLE [AspNetUserTokens] ALTER COLUMN [Name] nvarchar(450) NOT NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    DECLARE @var2 sysname;
    SELECT @var2 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUserTokens]') AND [c].[name] = N'LoginProvider');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUserTokens] DROP CONSTRAINT [' + @var2 + '];');
    ALTER TABLE [AspNetUserTokens] ALTER COLUMN [LoginProvider] nvarchar(450) NOT NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    DECLARE @var3 sysname;
    SELECT @var3 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUserLogins]') AND [c].[name] = N'ProviderKey');
    IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUserLogins] DROP CONSTRAINT [' + @var3 + '];');
    ALTER TABLE [AspNetUserLogins] ALTER COLUMN [ProviderKey] nvarchar(450) NOT NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    DECLARE @var4 sysname;
    SELECT @var4 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUserLogins]') AND [c].[name] = N'LoginProvider');
    IF @var4 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUserLogins] DROP CONSTRAINT [' + @var4 + '];');
    ALTER TABLE [AspNetUserLogins] ALTER COLUMN [LoginProvider] nvarchar(450) NOT NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    CREATE TABLE [Showdates] (
        [Id] int NOT NULL IDENTITY,
        [Date] datetime2 NOT NULL,
        [Reserved] int NOT NULL,
        [ShowtimeId] int NOT NULL,
        CONSTRAINT [PK_Showdates] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Showdates_Showtimes_ShowtimeId] FOREIGN KEY ([ShowtimeId]) REFERENCES [Showtimes] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''6bb00a43-a4e5-4245-830b-1ffe68d02354'', N''be980a42-200b-44c3-8d8f-3056d4cc78c2'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''a86dd582-ec26-40c4-bec4-8954d3396bc0'', 0, N''491a71b4-a317-4ff4-a2be-a2c165a1a07b'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEJNO8aCX24w4lh7odI+H4aQqsjhP6iHGzajYs9xWEYIdUAEGDmZl9MyqzkKsY8ktaw=='', NULL, CAST(0 AS bit), N''16896eeb-2517-403b-9369-e32815c911f3'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''6bb00a43-a4e5-4245-830b-1ffe68d02354'', N''a86dd582-ec26-40c4-bec4-8954d3396bc0'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    CREATE INDEX [IX_Showdates_ShowtimeId] ON [Showdates] ([ShowtimeId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115130539_CineAimaneMigration10')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230115130539_CineAimaneMigration10', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''6bb00a43-a4e5-4245-830b-1ffe68d02354'' AND [UserId] = N''a86dd582-ec26-40c4-bec4-8954d3396bc0'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''6bb00a43-a4e5-4245-830b-1ffe68d02354'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''a86dd582-ec26-40c4-bec4-8954d3396bc0'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    ALTER TABLE [Showtimes] ADD [IsDeleted] bit NOT NULL DEFAULT CAST(0 AS bit);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''f7b48542-3b55-4876-b400-02f53a3ea90b'', N''a44f69a0-473c-4ba8-a959-a9173bb77155'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''7b3b2784-1880-46ba-8203-ad9ca9ab35a0'', 0, N''b32acd93-7ea9-438e-8bb3-bacec0b0ef51'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEPbQquNyRDfwju8ddNEg3k2Rc0CqvJGA6bLJkW/W/cwu3vM6U4raOTUPrsplPJpppQ=='', NULL, CAST(0 AS bit), N''605d39dd-cb48-4eb0-b281-c9a5002d10d7'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''f7b48542-3b55-4876-b400-02f53a3ea90b'', N''7b3b2784-1880-46ba-8203-ad9ca9ab35a0'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230115224513_CineAimaneMigration11')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230115224513_CineAimaneMigration11', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''f7b48542-3b55-4876-b400-02f53a3ea90b'' AND [UserId] = N''7b3b2784-1880-46ba-8203-ad9ca9ab35a0'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''f7b48542-3b55-4876-b400-02f53a3ea90b'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''7b3b2784-1880-46ba-8203-ad9ca9ab35a0'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    CREATE TABLE [Reservation] (
        [Id] int NOT NULL IDENTITY,
        [FirstName] nvarchar(max) NOT NULL,
        [LastName] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        [ShowdateId] int NOT NULL,
        CONSTRAINT [PK_Reservation] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Reservation_Showdates_ShowdateId] FOREIGN KEY ([ShowdateId]) REFERENCES [Showdates] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''512e82fd-91bf-4872-8bba-0d23f3ef7195'', N''1850336b-9436-42d2-9d6a-8a15690e5c3b'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''c934ee4e-589a-489f-b5de-4334b7e04df4'', 0, N''d72d1912-a4f0-4b1f-9f90-7c19ba71e617'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEPJ4zPGIWY63hCLOOrWIHLHaWSuZCo6JLVUou+s1C/XhxyqalsMfr7WEcnzqBBljqg=='', NULL, CAST(0 AS bit), N''72d62ced-1de2-41a6-9640-d2419f52f063'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''512e82fd-91bf-4872-8bba-0d23f3ef7195'', N''c934ee4e-589a-489f-b5de-4334b7e04df4'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    CREATE INDEX [IX_Reservation_ShowdateId] ON [Reservation] ([ShowdateId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225711_CineAimaneMigration12')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230117225711_CineAimaneMigration12', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    ALTER TABLE [Reservation] DROP CONSTRAINT [FK_Reservation_Showdates_ShowdateId];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    ALTER TABLE [Reservation] DROP CONSTRAINT [PK_Reservation];
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''512e82fd-91bf-4872-8bba-0d23f3ef7195'' AND [UserId] = N''c934ee4e-589a-489f-b5de-4334b7e04df4'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''512e82fd-91bf-4872-8bba-0d23f3ef7195'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''c934ee4e-589a-489f-b5de-4334b7e04df4'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    EXEC sp_rename N'[Reservation]', N'Reservations';
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    EXEC sp_rename N'[Reservations].[IX_Reservation_ShowdateId]', N'IX_Reservations_ShowdateId', N'INDEX';
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    ALTER TABLE [Reservations] ADD CONSTRAINT [PK_Reservations] PRIMARY KEY ([Id]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''643cb860-2704-42f8-a57a-dd30ee68e880'', N''14ccd28a-dd02-431d-9538-831d219f535b'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''6e88d65e-b4d2-46cb-9428-3d22ee10346e'', 0, N''04339988-62dc-40b7-b756-6bc18fc2d61a'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEG5BlL9rZBsOOp3UTpZID7buieDXDOu7/9fOQmf2J6f9nNHM03xbOlbjkCuZIrJ0uQ=='', NULL, CAST(0 AS bit), N''2caf3ecf-3f64-4985-ac5f-60fc0aa45ff1'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''643cb860-2704-42f8-a57a-dd30ee68e880'', N''6e88d65e-b4d2-46cb-9428-3d22ee10346e'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    ALTER TABLE [Reservations] ADD CONSTRAINT [FK_Reservations_Showdates_ShowdateId] FOREIGN KEY ([ShowdateId]) REFERENCES [Showdates] ([Id]) ON DELETE CASCADE;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230117225847_CineAimaneMigration13')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230117225847_CineAimaneMigration13', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''643cb860-2704-42f8-a57a-dd30ee68e880'' AND [UserId] = N''6e88d65e-b4d2-46cb-9428-3d22ee10346e'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''643cb860-2704-42f8-a57a-dd30ee68e880'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''6e88d65e-b4d2-46cb-9428-3d22ee10346e'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    DECLARE @var5 sysname;
    SELECT @var5 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Reservations]') AND [c].[name] = N'Email');
    IF @var5 IS NOT NULL EXEC(N'ALTER TABLE [Reservations] DROP CONSTRAINT [' + @var5 + '];');
    ALTER TABLE [Reservations] ALTER COLUMN [Email] nvarchar(max) NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''ecee7176-9f65-468a-a0e0-544543ccf605'', N''f6f16544-b679-48ed-8513-d3d960d9507c'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''1beea0be-b9a4-4f10-aeb1-8df3cafa6627'', 0, N''f3e57121-53cc-43fb-b4de-196b93964b2a'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEAKYkGvyrL3xSojbKCgWLskQ18U7vwfdqN87/0iouMCodG1uYPkIyG7ZtNFg337Q0g=='', NULL, CAST(0 AS bit), N''14d7aecd-4bca-4688-b2e4-991cee48c967'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''ecee7176-9f65-468a-a0e0-544543ccf605'', N''1beea0be-b9a4-4f10-aeb1-8df3cafa6627'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20230118212322_CineAimaneMigration14')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20230118212322_CineAimaneMigration14', N'6.0.11');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    EXEC(N'DELETE FROM [AspNetUserRoles]
    WHERE [RoleId] = N''ecee7176-9f65-468a-a0e0-544543ccf605'' AND [UserId] = N''1beea0be-b9a4-4f10-aeb1-8df3cafa6627'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    EXEC(N'DELETE FROM [AspNetRoles]
    WHERE [Id] = N''ecee7176-9f65-468a-a0e0-544543ccf605'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    EXEC(N'DELETE FROM [AspNetUsers]
    WHERE [Id] = N''1beea0be-b9a4-4f10-aeb1-8df3cafa6627'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    ALTER TABLE [Showtimes] ADD [ScreenId] int NULL;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    ALTER TABLE [Reservations] ADD [TotalPrice] decimal(18,2) NOT NULL DEFAULT 0.0;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE TABLE [Screens] (
        [Id] int NOT NULL IDENTITY,
        [Name] nvarchar(max) NOT NULL,
        [TotalSeats] int NOT NULL,
        CONSTRAINT [PK_Screens] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE TABLE [Seats] (
        [Id] int NOT NULL IDENTITY,
        [ScreenId] int NOT NULL,
        [Row] nvarchar(max) NOT NULL,
        [Number] int NOT NULL,
        [SeatType] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Seats] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Seats_Screens_ScreenId] FOREIGN KEY ([ScreenId]) REFERENCES [Screens] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE TABLE [ReservationSeats] (
        [Id] int NOT NULL IDENTITY,
        [ReservationId] int NOT NULL,
        [SeatId] int NOT NULL,
        CONSTRAINT [PK_ReservationSeats] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_ReservationSeats_Reservations_ReservationId] FOREIGN KEY ([ReservationId]) REFERENCES [Reservations] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_ReservationSeats_Seats_SeatId] FOREIGN KEY ([SeatId]) REFERENCES [Seats] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] ON;
    EXEC(N'INSERT INTO [AspNetRoles] ([Id], [ConcurrencyStamp], [Name], [NormalizedName])
    VALUES (N''ea542459-4928-418f-a9da-6af7965ec291'', N''8115f633-49bc-408c-9a30-4de0ad7ea673'', N''Admin'', N''ADMIN'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'ConcurrencyStamp', N'Name', N'NormalizedName') AND [object_id] = OBJECT_ID(N'[AspNetRoles]'))
        SET IDENTITY_INSERT [AspNetRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] ON;
    EXEC(N'INSERT INTO [AspNetUsers] ([Id], [AccessFailedCount], [ConcurrencyStamp], [Email], [EmailConfirmed], [LockoutEnabled], [LockoutEnd], [NormalizedEmail], [NormalizedUserName], [PasswordHash], [PhoneNumber], [PhoneNumberConfirmed], [SecurityStamp], [TwoFactorEnabled], [UserName])
    VALUES (N''56daae56-dac9-4f5a-bc95-1df5e2f95493'', 0, N''438740a0-d158-4baa-a778-19e039d84eb1'', N''aimanecouissi@gmail.com'', CAST(1 AS bit), CAST(1 AS bit), NULL, N''AIMANECOUISSI@GMAIL.COM'', N''AIMANECOUISSI'', N''AQAAAAEAACcQAAAAEEDRgt61kPW9FoV1/HvV4smMs5ozKNaRfMfgkFVQ5TTAnBFe5jxubAqNPUKp0774PA=='', NULL, CAST(0 AS bit), N''01ae24db-221e-4c32-be2e-92c453d7d2ff'', CAST(0 AS bit), N''aimanecouissi'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AccessFailedCount', N'ConcurrencyStamp', N'Email', N'EmailConfirmed', N'LockoutEnabled', N'LockoutEnd', N'NormalizedEmail', N'NormalizedUserName', N'PasswordHash', N'PhoneNumber', N'PhoneNumberConfirmed', N'SecurityStamp', N'TwoFactorEnabled', N'UserName') AND [object_id] = OBJECT_ID(N'[AspNetUsers]'))
        SET IDENTITY_INSERT [AspNetUsers] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] ON;
    EXEC(N'INSERT INTO [AspNetUserRoles] ([RoleId], [UserId])
    VALUES (N''ea542459-4928-418f-a9da-6af7965ec291'', N''56daae56-dac9-4f5a-bc95-1df5e2f95493'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'RoleId', N'UserId') AND [object_id] = OBJECT_ID(N'[AspNetUserRoles]'))
        SET IDENTITY_INSERT [AspNetUserRoles] OFF;
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE INDEX [IX_Showtimes_ScreenId] ON [Showtimes] ([ScreenId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE INDEX [IX_ReservationSeats_ReservationId] ON [ReservationSeats] ([ReservationId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE INDEX [IX_ReservationSeats_SeatId] ON [ReservationSeats] ([SeatId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    CREATE INDEX [IX_Seats_ScreenId] ON [Seats] ([ScreenId]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    ALTER TABLE [Showtimes] ADD CONSTRAINT [FK_Showtimes_Screens_ScreenId] FOREIGN KEY ([ScreenId]) REFERENCES [Screens] ([Id]);
END;
GO

IF NOT EXISTS(SELECT * FROM [__EFMigrationsHistory] WHERE [MigrationId] = N'20260417171139_AddSeatManagementSchemas')
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260417171139_AddSeatManagementSchemas', N'6.0.11');
END;
GO

COMMIT;
GO


/* STARTER_MOVIES_SEED_BLOCK */
/* Optional starter movie data from legacy CineAimane.sql */
IF OBJECT_ID(N'[dbo].[Movies]') IS NOT NULL
   AND NOT EXISTS (SELECT 1 FROM [dbo].[Movies])
BEGIN
    PRINT N'Seeding starter movies...';
    SET IDENTITY_INSERT [dbo].[Movies] ON 
    
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (11, N'Iron Man', CAST(N'2008-04-30T00:00:00.0000000' AS DateTime2), N'Action, Science Fiction, Adventure', N'2h 6m', 2, N'Jon Favreau', N'Robert Downey Jr., Terrence Howard, Jeff Bridges', N'https://www.themoviedb.org/t/p/original/wceJWXt0neJ0biXKOajMoAz2vaY.jpg', N'https://www.themoviedb.org/t/p/original/cyecB7godJ6kNHGONFjUyVN9OX5.jpg', N'https://youtu.be/8ugaeA-nMTc', N'After being held captive in an Afghan cave, billionaire engineer Tony Stark creates a unique weaponized suit of armor to fight evil.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (12, N'The Incredible Hulk', CAST(N'2005-06-12T00:00:00.0000000' AS DateTime2), N'Science Fiction, Action, Adventure', N'1h 54m', 2, N'Louis Leterrier', N'Edward Norton, Liv Tyler, Tim Roth', N'https://www.themoviedb.org/t/p/original/gKzYx79y0AQTL4UAk1cBQJ3nvrm.jpg', N'https://www.themoviedb.org/t/p/original/xfBnQ4mgf1jYZsscJGJjr6ce0Ar.jpg', N'https://youtu.be/Pog1CbcVBJk', N'Scientist Bruce Banner scours the planet for an antidote to the unbridled force of rage within him: the Hulk. But when the military masterminds who dream of exploiting his powers force him back to civilization, he finds himself coming face to face with a new, deadly foe.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (13, N'Iron Man 2', CAST(N'2010-05-07T00:00:00.0000000' AS DateTime2), N'Adventure, Action, Science Fiction', N'2h 4m', 2, N'Jon Favreau', N'Robert Downey Jr., Gwyneth Paltrow, Don Cheadle', N'https://www.themoviedb.org/t/p/original/1NHEyFPxKnsLdMuDVPy6AI7GRmE.jpg', N'https://www.themoviedb.org/t/p/original/ligbcahWtCDuGbt2AfRswoUbDMP.jpg', N'https://youtu.be/BoohRoVA9WQ', N'With the world now aware of his dual life as the armored superhero Iron Man, billionaire inventor Tony Stark faces pressure from the government, the press and the public to share his technology with the military. Unwilling to let go of his invention, Stark, with Pepper Potts and James ''Rhodey'' Rhodes at his side, must forge new alliances – and confront powerful enemies.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (14, N'Thor', CAST(N'2011-05-06T00:00:00.0000000' AS DateTime2), N'Adventure, Fantasy, Action', N'1h 55m', 2, N'Kenneth Branagh', N'Chris Hemsworth, Natalie Portman, Tom Hiddleston', N'https://www.themoviedb.org/t/p/original/jWnbuXuzMIl3FDIs0qY9ZdDPxCl.jpg', N'https://www.themoviedb.org/t/p/original/1wOu8rdvPxU1ObHi20VcRhfNpbo.jpg', N'https://youtu.be/uHBnrJowBZE', N'Against his father Odin''s will, The Mighty Thor - a powerful but arrogant warrior god - recklessly reignites an ancient war. Thor is cast down to Earth and forced to live among humans as punishment. Once here, Thor learns what it takes to be a true hero when the most dangerous villain of his world sends the darkest forces of Asgard to invade Earth.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (15, N'Captain America: The First Avenger', CAST(N'2011-07-22T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 4m', 2, N'Joe Johnston', N'Chris Evans, Tommy Lee Jones, Hugo Weaving', N'https://www.themoviedb.org/t/p/original/vSNxAJTlD0r02V9sPYpOjqDZXUK.jpg', N'https://www.themoviedb.org/t/p/original/wpI4He62QfRK4F7njzqi0162pKC.jpg', N'https://youtu.be/JerVrbLldXw', N'During World War II, Steve Rogers is a sickly man from Brooklyn who''s transformed into super-soldier Captain America to aid in the war effort. Rogers must stop the Red Skull – Adolf Hitler''s ruthless head of weaponry, and the leader of an organization that intends to use a mysterious device of untold powers for world domination.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (16, N'The Avengers', CAST(N'2012-05-04T00:00:00.0000000' AS DateTime2), N'Science Fiction, Action, Adventure', N'2h 23m', 2, N'Joss Whedon', N'Robert Downey Jr., Chris Evans, Mark Ruffalo', N'https://www.themoviedb.org/t/p/original/qMxAmzGQO722q0UlssCOPhrXmvX.jpg', N'https://www.themoviedb.org/t/p/original/nNmJRkg8wWnRmzQDe2FwKbPIsJV.jpg', N'https://youtu.be/eOrNdBpGMv8', N'When an unexpected enemy emerges and threatens global safety and security, Nick Fury, director of the international peacekeeping agency known as S.H.I.E.L.D., finds himself in need of a team to pull the world back from the brink of disaster. Spanning the globe, a daring recruitment effort begins!', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (17, N'Iron Man 3', CAST(N'2013-05-03T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 10m', 2, N'Shane Black', N'Robert Downey Jr., Gwyneth Paltrow, Don Cheadle', N'https://www.themoviedb.org/t/p/original/mt6ppX4nzTMU0e7lpixawyVK500.jpg', N'https://www.themoviedb.org/t/p/original/aFTYFqrWp4RS46Twm87l5e0ItYb.jpg', N'https://youtu.be/YLorLVa95Xo', N'When Tony Stark''s world is torn apart by a formidable terrorist called the Mandarin, he starts an odyssey of rebuilding and retribution.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (18, N'Thor: The Dark World', CAST(N'2013-11-08T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Fantasy', N'1h 52m', 2, N' Characters  Alan Taylor', N'Chris Hemsworth, Natalie Portman, Tom Hiddleston', N'https://www.themoviedb.org/t/p/original/wp6OxE4poJ4G7c0U2ZIXasTSMR7.jpg', N'https://www.themoviedb.org/t/p/original/w5T8OK5rkkE8rXadSZHyZWqfNSX.jpg', N'https://youtu.be/npvJ9FTgZbM', N'Thor fights to restore order across the cosmos… but an ancient race led by the vengeful Malekith returns to plunge the universe back into darkness. Faced with an enemy that even Odin and Asgard cannot withstand, Thor must embark on his most perilous and personal journey yet, one that will reunite him with Jane Foster and force him to sacrifice everything to save us all.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (19, N'Captain America: The Winter Soldier', CAST(N'2014-04-04T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 16m', 2, N'Anthony Russo', N'Chris Evans, Scarlett Johansson, Sebastian Stan', N'https://www.themoviedb.org/t/p/original/tVFRpFw3xTedgPGqxW0AOI8Qhh0.jpg', N'https://www.themoviedb.org/t/p/original/3Pvqqr3kZGUI2EvsJwXUV7CyoBL.jpg', N'https://youtu.be/tbayiPxkUMM', N'After the cataclysmic events in New York with The Avengers, Steve Rogers, aka Captain America is living quietly in Washington, D.C. and trying to adjust to the modern world. But when a S.H.I.E.L.D. colleague comes under attack, Steve becomes embroiled in a web of intrigue that threatens to put the world at risk. Joining forces with the Black Widow, Captain America struggles to expose the ever-widening conspiracy while fighting off professional assassins sent to silence him at every turn. When the full scope of the villainous plot is revealed, Captain America and the Black Widow enlist the help of a new ally, the Falcon. However, they soon find themselves up against an unexpected and formidable enemy—the Winter Soldier.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (20, N'Guardians of the Galaxy', CAST(N'2014-08-01T00:00:00.0000000' AS DateTime2), N'Action, Science Fiction, Adventure', N'2h 1m', 2, N'James Gunn', N'Chris Pratt, Zoe Saldaña, Dave Bautista', N'https://www.themoviedb.org/t/p/original/r7vmZjiyZw9rpJMQJdXpjgiCOk9.jpg', N'https://funart.pro/uploads/posts/2019-10/1571948484_strazhi-galaktiki-10.jpg', N'https://youtu.be/b7yOuhI1dzU', N'Light years from Earth, 26 years after being abducted, Peter Quill finds himself the prime target of a manhunt after discovering an orb wanted by Ronan the Accuser.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (21, N'Avengers: Age of Ultron', CAST(N'2015-05-01T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 21m', 2, N'Joss Whedon', N'Robert Downey Jr., Chris Hemsworth, Mark Ruffalo', N'https://www.themoviedb.org/t/p/original/5JzVWJvjOe9Y9YOrg8iOsLJDNne.jpg', N'https://www.themoviedb.org/t/p/original/xJBRwqzja4XiSu8vTdYs9tjh1DJ.jpg', N'https://youtu.be/tmeOjFno6Do', N'When Tony Stark tries to jumpstart a dormant peacekeeping program, things go awry and Earth’s Mightiest Heroes are put to the ultimate test as the fate of the planet hangs in the balance. As the villainous Ultron emerges, it is up to The Avengers to stop him from enacting his terrible plans, and soon uneasy alliances and unexpected action pave the way for an epic and unique global adventure.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (22, N'Ant-Man', CAST(N'2015-07-17T00:00:00.0000000' AS DateTime2), N'Science Fiction, Action, Adventure', N'1h 57m', 2, N'Peyton Reed', N'Paul Rudd, Michael Douglas, Evangeline Lilly', N'https://www.themoviedb.org/t/p/original/rQRnQfUl3kfp78nCWq8Ks04vnq1.jpg', N'https://www.themoviedb.org/t/p/original/a7sAqMKv5tkAdMzFfIhPqIBmQ9g.jpg', N'https://youtu.be/cx3joJnXydc', N'Armed with the astonishing ability to shrink in scale but increase in strength, master thief Scott Lang must embrace his inner-hero and help his mentor, Doctor Hank Pym, protect the secret behind his spectacular Ant-Man suit from a new generation of towering threats. Against seemingly insurmountable obstacles, Pym and Lang must plan and pull off a heist that will save the world.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (23, N'Captain America: Civil War', CAST(N'2016-05-06T00:00:00.0000000' AS DateTime2), N'Adventure, Action, Science Fiction', N'2h 27m', 2, N'Joe Russo', N'Chris Evans, Robert Downey Jr., Scarlett Johansson', N'https://www.themoviedb.org/t/p/original/rAGiXaUfPzY7CDEyNKUofk3Kw2e.jpg', N'https://www.themoviedb.org/t/p/original/wdwcOBMkt3zmPQuEMxB3FUtMio2.jpg', N'https://youtu.be/43NWzay3W4s', N'Following the events of Age of Ultron, the collective governments of the world pass an act designed to regulate all superhuman activity. This polarizes opinion amongst the Avengers, causing two factions to side with Iron Man or Captain America, which causes an epic battle between former allies.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (24, N'Doctor Strange', CAST(N'2016-11-04T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Fantasy', N'1h 55m', 2, N'Scott Derrickson', N'Benedict Cumberbatch, Chiwetel Ejiofor, Rachel McAdams', N'https://www.themoviedb.org/t/p/original/xf8PbyQcR5ucXErmZNzdKR0s8ya.jpg', N'https://www.themoviedb.org/t/p/original/aL53oMdZKZRJRH8txH07DLuleF9.jpg', N'https://youtu.be/Lt-U_t2pUHI', N'After his career is destroyed, a brilliant but arrogant surgeon gets a new lease on life when a sorcerer takes him under her wing and trains him to defend the world against evil.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (25, N'Guardians of the Galaxy Vol. 2', CAST(N'2017-05-05T00:00:00.0000000' AS DateTime2), N'Adventure, Action, Science Fiction', N'2h 17m', 2, N'James Gunn', N'Chris Pratt, Zoe Saldaña, Dave Bautista', N'https://www.themoviedb.org/t/p/original/kxtZpFfR0RMModlRHTFIuEPEH2O.jpg', N'https://www.themoviedb.org/t/p/original/n84i4VfF8sJ55w5el2aX8L9d8st.jpg', N'https://youtu.be/wUn05hdkhjM', N'The Guardians must fight to keep their newfound family together as they unravel the mysteries of Peter Quill''s true parentage.', CAST(N'2021-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2021-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (26, N'Spider-Man: Homecoming', CAST(N'2017-07-07T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction, Drama', N'2h 13m', 2, N'Jon Watts', N'Tom Holland, Michael Keaton, Robert Downey Jr.', N'https://www.themoviedb.org/t/p/original/wFNNv1ZHglNdXJLYiEgpLY5sa9S.jpg', N'https://www.themoviedb.org/t/p/original/pTdoNxD95HwpI1qluIjsqwzSEoh.jpg', N'https://youtu.be/DiTECkLZ8HM', N'Following the events of Captain America: Civil War, Peter Parker, with the help of his mentor Tony Stark, tries to balance his life as an ordinary high school student in Queens, New York City, with fighting crime as his superhero alter ego Spider-Man as a new threat, the Vulture, emerges.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (27, N'Thor: Ragnarok', CAST(N'2017-11-03T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Fantasy, Science Fiction, Comedy', N'2h 11m', 2, N'Taika Waititi', N'Chris Hemsworth, Tom Hiddleston, Cate Blanchett', N'https://www.themoviedb.org/t/p/original/rzRwTcFvttcN1ZpX2xv4j3tSdJu.jpg', N'https://www.themoviedb.org/t/p/original/kaIfm5ryEOwYg8mLbq8HkPuM1Fo.jpg', N'https://youtu.be/ue80QwXMRHg', N'Thor is imprisoned on the other side of the universe and finds himself in a race against time to get back to Asgard to stop Ragnarok, the destruction of his home-world and the end of Asgardian civilization, at the hands of a powerful new threat, the ruthless Hela.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (28, N'Black Panther', CAST(N'2018-02-16T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 15m', 2, N'Ryan Coogler', N'Chadwick Boseman, Michael B. Jordan, Lupita Nyong''o', N'https://www.themoviedb.org/t/p/original/uxzzxijgPIY7slzFvMotPv8wjKA.jpg', N'https://www.themoviedb.org/t/p/original/gipIJygqJhEcsNDbcU6Uih68xiK.jpg', N'https://youtu.be/xjDjIWPwcPU', N'King T''Challa returns home to the reclusive, technologically advanced African nation of Wakanda to serve as his country''s new leader. However, T''Challa soon finds that he is challenged for the throne by factions within his own country as well as without. Using powers reserved to Wakandan kings, T''Challa assumes the Black Panther mantle to join with ex-girlfriend Nakia, the queen-mother, his princess-kid sister, members of the Dora Milaje (the Wakandan ''special forces'') and an American secret agent, to prevent Wakanda from being dragged into a world war.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (29, N'Avengers: Infinity War', CAST(N'2018-04-27T00:00:00.0000000' AS DateTime2), N'Adventure, Action, Science Fiction', N'2h 29m', 2, N'Anthony Russo', N'Robert Downey Jr., Chris Hemsworth, Mark Ruffalo', N'https://www.themoviedb.org/t/p/original/7WsyChQLEftFiDOVTGkv3hFpyyt.jpg', N'https://www.themoviedb.org/t/p/original/cmm3gBwIc61uPW0cqy5rdAZR7xZ.jpg', N'https://youtu.be/6ZfuNTqbHE8', N'As the Avengers and their allies have continued to protect the world from threats too large for any one hero to handle, a new danger has emerged from the cosmic shadows: Thanos. A despot of intergalactic infamy, his goal is to collect all six Infinity Stones, artifacts of unimaginable power, and use them to inflict his twisted will on all of reality. Everything the Avengers have fought for has led up to this moment - the fate of Earth and existence itself has never been more uncertain.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (30, N'Ant-Man and the Wasp', CAST(N'2018-07-06T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'1h 59m', 2, N'Peyton Reed', N'Paul Rudd, Evangeline Lilly, Michael Peña', N'https://www.themoviedb.org/t/p/original/u0E2R4THg0mO7zJBdj2R5cfEcpD.jpg', N'https://www.themoviedb.org/t/p/original/eYibLonB9igi4dVFQbe7mezEqF6.jpg', N'https://youtu.be/8_rTIAOohas', N'Just when his time under house arrest is about to end, Scott Lang once again puts his freedom at risk to help Hope van Dyne and Dr. Hank Pym dive into the quantum realm and try to accomplish, against time and any chance of success, a very dangerous rescue mission.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (31, N'Captain Marvel', CAST(N'2019-03-08T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 4m', 2, N'Anna Boden', N'Brie Larson, Samuel L. Jackson, Ben Mendelsohn', N'https://www.themoviedb.org/t/p/original/aYDRwraSc8SXgot5jabtspJTWZB.jpg', N'https://www.themoviedb.org/t/p/original/qAzYK4YPSWDc7aa4R43LcwRIAyb.jpg', N'https://youtu.be/GX33bIOA5aA', N'The story follows Carol Danvers as she becomes one of the universe’s most powerful heroes when Earth is caught in the middle of a galactic war between two alien races. Set in the 1990s, Captain Marvel is an all-new adventure from a previously unseen period in the history of the Marvel Cinematic Universe.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (32, N'Avengers: Endgame', CAST(N'2019-04-26T00:00:00.0000000' AS DateTime2), N'Adventure, Science Fiction, Action', N'3h 1m', 2, N'Anthony Russo, Joe Russo', N'Robert Downey Jr., Chris Evans, Mark Ruffalo', N'https://image.tmdb.org/t/p/original/or06FN3Dka5tukK1e9sl16pB3iy.jpg', N'https://www.themoviedb.org/t/p/original/b7U9sE96HOsd8oV1BQeWhja2EXs.jpg', N'https://youtu.be/TcMBFSGVi1c', N'After the devastating events of Avengers: Infinity War, the universe is in ruins due to the efforts of the Mad Titan, Thanos. With the help of remaining allies, the Avengers must assemble once more in order to undo Thanos'' actions and restore order to the universe once and for all, no matter what consequences may be in store.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (33, N'Spider-Man: Far from Home', CAST(N'2019-07-02T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 9m', 2, N'Jon Watts', N'Tom Holland, Samuel L. Jackson, Jake Gyllenhaal', N'https://image.tmdb.org/t/p/original/4q2NNj4S5dG2RLF9CpXsej7yXl.jpg', N'https://www.themoviedb.org/t/p/original/dihW2yTsvQlust7mSuAqJDtqW7k.jpg', N'https://youtu.be/V38cLTYYXNw', N'Peter Parker and his friends go on a summer trip to Europe. However, they will hardly be able to rest - Peter will have to agree to help Nick Fury uncover the mystery of creatures that cause natural disasters and destruction throughout the continent.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (34, N'Black Widow', CAST(N'2021-07-09T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 14m', 2, N'Cate Shortland', N'Scarlett Johansson, Florence Pughn, Rachel Weisz', N'https://www.themoviedb.org/t/p/original/ytnhzdwtj0YfC5NVWrrPRGSGZb7.jpg', N'https://www.themoviedb.org/t/p/original/dq18nCTTLpy9PmtzZI6Y2yAgdw5.jpg', N'https://youtu.be/Fp9pNPdNwjI', N'Natasha Romanoff, also known as Black Widow, confronts the darker parts of her ledger when a dangerous conspiracy with ties to her past arises. Pursued by a force that will stop at nothing to bring her down, Natasha must deal with her history as a spy and the broken relationships left in her wake long before she became an Avenger.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (35, N'Shang-Chi and the Legend of the Ten Rings', CAST(N'2021-09-03T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Fantasy', N'2h 12m', 2, N'Destin Daniel Cretton', N'Simu Liu, Tony Leung Chiu-wain, Awkwafina', N'https://www.themoviedb.org/t/p/original/1BIoJGKbXjdFDAqUEiA2VHqkK1Z.jpg', N'https://www.themoviedb.org/t/p/original/AowJEIBvroHBLho3ZvteiKFpGOH.jpg', N'https://youtu.be/8YjFbMbfXaQ', N'Shang-Chi must confront the past he thought he left behind when he is drawn into the web of the mysterious Ten Rings organization.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (36, N'Eternals', CAST(N'2021-11-05T00:00:00.0000000' AS DateTime2), N'Science Fiction, Action, Adventure', N'2h 36m', 2, N'Chloé Zhao', N'Gemma Chan, Richard Madden, Angelina Jolie', N'https://www.themoviedb.org/t/p/original/bcCBq9N1EMo3daNIjWJ8kYvrQm6.jpg', N'https://www.themoviedb.org/t/p/original/oaLl6puFpgisUF3bXT5h0g29d07.jpg', N'https://youtu.be/x_me3xsvDgk', N'The Eternals are a team of ancient aliens who have been living on Earth in secret for thousands of years. When an unexpected tragedy forces them out of the shadows, they are forced to reunite against mankind’s most ancient enemy, the Deviants.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (37, N'Spider-Man: No Way Home', CAST(N'2021-12-17T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 28m', 2, N'Jon Watts', N'Tom Holland, Zendaya, Benedict Cumberbatch', N'https://www.themoviedb.org/t/p/original/uJYYizSuA9Y3DCs0qS4qWvHfZg4.jpg', N'https://image.tmdb.org/t/p/original/tyQo080tijexyUHBvWPwQt26bZa.jpg', N'https://youtu.be/WgU7P6o-GkM', N'Peter Parker is unmasked and no longer able to separate his normal life from the high-stakes of being a super-hero. When he asks for help from Doctor Strange the stakes become even more dangerous, forcing him to discover what it truly means to be Spider-Man.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (38, N'Doctor Strange in the Multiverse of Madness', CAST(N'2022-05-06T00:00:00.0000000' AS DateTime2), N'Fantasy, Action, Adventure', N'2h 6m', 2, N'Sam Raimi', N'Benedict Cumberbatch, Elizabeth Olsen, Chiwetel Ejiofor', N'https://www.themoviedb.org/t/p/original/fwBl3J2aEXru6mrr9Xg8O99Iz2K.jpg', N'https://www.themoviedb.org/t/p/original/k9v0ZJ54TP0nCbVBZqsC0Q8B9kH.jpg', N'https://youtu.be/Rf8LAYJSOL8', N'Doctor Strange, with the help of mystical allies both old and new, traverses the mind-bending and dangerous alternate realities of the Multiverse to confront a mysterious new adversary.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (39, N'Thor: Love and Thunder', CAST(N'2022-07-08T00:00:00.0000000' AS DateTime2), N'Fantasy, Action, Comedy', N'1h 59m', 2, N'Taika Waititi', N'Chris Hemsworth, Natalie Portman, Christian Bale', N'https://www.themoviedb.org/t/p/original/iC8wuQdWTZRS5LM18q6hMZll2TB.jpg', N'https://www.themoviedb.org/t/p/original/qBKEVzAcqkFFBdxNBQFocdZhIlY.jpg', N'https://youtu.be/Go8nTmfrQd8', N'After his retirement is interrupted by Gorr the God Butcher, a galactic killer who seeks the extinction of the gods, Thor Odinson enlists the help of King Valkyrie, Korg, and ex-girlfriend Jane Foster, who now wields Mjolnir as the Mighty Thor. Together they embark upon a harrowing cosmic adventure to uncover the mystery of the God Butcher’s vengeance and stop him before it’s too late.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (40, N'Black Panther: Wakanda Forever', CAST(N'2022-11-11T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'2h 42m', 2, N'Ryan Coogler', N'Letitia Wright, Lupita Nyong''o, Danai Gurira', N'https://www.themoviedb.org/t/p/original/sv1xJUazXeYqALzczSZ3O6nkH75.jpg', N'https://www.themoviedb.org/t/p/original/yPCuzQNNiA6e8lIMFyh2DhYr4Mi.jpg', N'https://youtu.be/_Z3QKkl1WyM', N'Queen Ramonda, Shuri, M’Baku, Okoye and the Dora Milaje fight to protect their nation from intervening world powers in the wake of King T’Challa’s death. As the Wakandans strive to embrace their next chapter, the heroes must band together with the help of War Dog Nakia and Everett Ross and forge a new path for the kingdom of Wakanda.', CAST(N'2022-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2023-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (41, N'Ant-Man and the Wasp: Quantumania', CAST(N'2023-02-17T00:00:00.0000000' AS DateTime2), N'Adventure, Science Fiction, Comedy', N'2h 5m', 2, N'Peyton Reed', N'Paul Rudd, Evangeline Lilly, Jonathan Majors', N'https://www.themoviedb.org/t/p/original/jh9hBDP9y7Ll3bG0Yhl66HSgN6e.jpg', N'https://www.themoviedb.org/t/p/original/bTqmsKOr9cSdYptFhbFEOmP3qCm.jpg', N'https://youtu.be/ZlNFpri-Y40', N'Superhero duo Scott Lang and Hope Van Dyne, together with Hope''s parents Hank Pym and Janet Van Dyne, find themselves exploring the Quantum Realm, interacting with strange new creatures, and embarking on an adventure that will push them beyond the limits of what they thought was possible.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (42, N'Guardians of the Galaxy Vol. 3', CAST(N'2023-05-05T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'0h 0m', 2, N'James Gunn', N'Chris Pratt, Zoe Saldaña, Dave Bautista', N'https://www.themoviedb.org/t/p/original/ok4JTPFXGvj81wXK4pHvifCgI9x.jpg', N'https://www.themoviedb.org/t/p/original/7TUp4uKIaX9c2TAZLPwjty5A0EP.jpg', N'https://youtu.be/u3V5KDHRQvk', N'Peter Quill, still reeling from the loss of Gamora, must rally his team around him to defend the universe along with protecting one of their own. A mission that, if not completed successfully, could quite possibly lead to the end of the Guardians as we know them.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (43, N'The Marvels', CAST(N'2023-07-28T00:00:00.0000000' AS DateTime2), N'Action, Adventure, Science Fiction', N'0h 0m', 2, N'Nia DaCosta', N'Brie Larson, Teyonah Parris, Iman Vellani', N'https://www.themoviedb.org/t/p/original/bnz17wOkp9O0c9JADOncEx0Q1sJ.jpg', N'https://www.themoviedb.org/t/p/original/3AbHZcRdon7TmpqracuQqgJxOGE.jpg', N'https://youtu.be/os2C0TdDphc', N'Carol Danvers, Monica Rambeau, and Kamala Khan trade places with each other every time they use their powers and must team up to fix their problem.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (44, N'Captain America: New World Order', CAST(N'2024-05-03T00:00:00.0000000' AS DateTime2), N'Action, Adventure', N'0h 0m', 2, N'Julius Onah', N'Anthony Mackie, Tim Blake Nelson, Shira Haas', N'https://www.themoviedb.org/t/p/original/3DgdfIoJsGnEvSSvUs5hOAYbZlL.jpg', N'https://www.themoviedb.org/t/p/original/qYvpc3qLb0LpGOBS7JOq5RxYt0x.jpg', N'https://youtu.be/os2C0TdDphc', N'A sequel to Marvel Studios'' The Falcon and the Winter Soldier and follows Sam Wilson as the new Captain America.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (45, N'Thunderbolts', CAST(N'2024-07-26T00:00:00.0000000' AS DateTime2), N'Action, Adventure', N'0h 0m', 2, N'Jake Schreier', N'Florence Pugh, Sebastian Stan, David Harbour', N'https://www.themoviedb.org/t/p/original/dHhniU1vz1C0j27AFdcsPmq6xu.jpg', N'https://4kwallpapers.com/images/wallpapers/marvels-thunderbolts-2024-movies-marvel-cinematic-universe-5120x2880-8457.png', N'https://youtu.be/os2C0TdDphc', N'A world without Avengers doesn''t mean there''s not a group of superheroes. There is a group and they''re called the Thunderbolts.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (46, N'Blade', CAST(N'2024-09-06T00:00:00.0000000' AS DateTime2), N'Action, Fantasy', N'0h 0m', 2, N'Yann Demange', N'Mahershala Ali, Delroy Lindo, Aaron Pierre', N'https://www.themoviedb.org/t/p/original/fKqA4rgVJwrM7Gb3tQ9TGHnu8Tr.jpg', N'https://www.themoviedb.org/t/p/w500_and_h282_face/hFtJz4TvoiJJcw2ZOMdhK22aU9P.jpg', N'https://youtu.be/os2C0TdDphc', N'Unknown', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (47, N'Deadpool 3', CAST(N'2024-11-08T00:00:00.0000000' AS DateTime2), N'Action, Comedy', N'0h 0m', 3, N'Shawn Levy', N'Ryan Reynolds, Hugh Jackman', N'https://www.themoviedb.org/t/p/original/4gdqWCVvidYR0pOHuVOqFundbUG.jpg', N'https://www.themoviedb.org/t/p/original/afjPUUrROugt2dbtDS5US5FV7V6.jpg', N'https://youtu.be/os2C0TdDphc', N'The third installment in the Deadpool franchise.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (48, N'Fantastic Four', CAST(N'2025-02-14T00:00:00.0000000' AS DateTime2), N'Science Fiction, Action, Fantasy', N'0h 0m', 2, N'Matt Shakman', N'Unknown', N'https://www.themoviedb.org/t/p/original/jatnqRPnxjg2Q6cFsAjmrBNhx9.jpg', N'https://www.themoviedb.org/t/p/original/qlwBv4v6EoeN2JxGWziT2kSyoVe.jpg', N'https://youtu.be/os2C0TdDphc', N'Set in the Marvel Cinematic Universe (MCU) and based on the Marvel Comics characters of the same name.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (49, N'Avengers: The Kang Dynasty', CAST(N'2025-05-02T00:00:00.0000000' AS DateTime2), N'Action, Science Fiction', N'0h 0m', 2, N'Destin Daniel Cretton', N'Jonathan Majors', N'https://www.themoviedb.org/t/p/original/utZTb3VBrH0zR77BcISU67pHuAx.jpg', N'https://www.themoviedb.org/t/p/original/uR952NrgispGuyqIdUbkR24vE0u.jpg', N'https://youtu.be/os2C0TdDphc', N'An upcoming Phase 6 Marvel Cinematic Universe film and part of The Multiverse Saga. Will involve the Marvel Villain Kang.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    INSERT [dbo].[Movies] ([Id], [Title], [ReleaseDate], [Genres], [Duration], [Rating], [Director], [Cast], [Poster], [Backdrop], [Trailer], [Overview], [StartDate], [EndDate]) VALUES (50, N'Avengers: Secret Wars', CAST(N'2026-05-01T00:00:00.0000000' AS DateTime2), N'Action, Science Fiction', N'0h 0m', 2, N'Unknown', N'Unknown', N'https://www.themoviedb.org/t/p/original/8chwENebfUEJzZ7sMUA0nOgiCKk.jpg', N'https://www.themoviedb.org/t/p/original/jqFC2WjYF07hx2X7cs0XmY9jBX6.jpg', N'https://youtu.be/os2C0TdDphc', N'An upcoming Phase 6 Marvel Cinematic Universe film that will conclude the Multiverse Saga.', CAST(N'2024-01-01T00:00:00.0000000' AS DateTime2), CAST(N'2024-12-31T00:00:00.0000000' AS DateTime2))
    SET IDENTITY_INSERT [dbo].[Movies] OFF
END
GO
