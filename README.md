# UKPinballLeague

This is a public repository of the UK Pinball League site, originally created and maintained by Nick Hill until 2021 where the maintenance was passed on to a new group of enthusiasts!

## Development Environment Setup

The site runs on PHP 8.5 using PHP's built-in web server, so no separate web server (Apache, XAMPP etc.) is needed. These instructions assume Windows x64 and PowerShell.

### 1. Install PHP and the SQL Server ODBC driver

```powershell
winget install PHP.PHP.8.5
winget install Microsoft.msodbcsql.18
```

Use the thread safe PHP package (`PHP.PHP.8.5`, not `PHP.PHP.NTS.8.5`) as the SQL Server extension below is the thread safe build. winget adds PHP to the PATH, so open a new terminal afterwards and check with `php -v`.

To find the PHP install folder (needed for the steps below):

```powershell
$php = Split-Path (Get-Command php).Source
$php
```

### 2. Install the SQL Server extension for PHP

The SQL Server extension (sqlsrv) isn't included with PHP. Version 5.13.0 or later is required for PHP 8.5. Download the PHP 8.5 thread safe x64 build from [PECL](https://pecl.php.net/package/sqlsrv) and copy `php_sqlsrv.dll` into PHP's `ext` folder:

```powershell
Invoke-WebRequest "https://downloads.php.net/~windows/pecl/releases/sqlsrv/5.13.0/php_sqlsrv-5.13.0-8.5-ts-vs17-x64.zip" -OutFile "$env:TEMP\sqlsrv.zip"
Expand-Archive "$env:TEMP\sqlsrv.zip" "$env:TEMP\sqlsrv" -Force
Copy-Item "$env:TEMP\sqlsrv\php_sqlsrv.dll" "$php\ext\"
```

The PDO driver (pdo_sqlsrv) is not needed as the site doesn't use PDO.

### 3. Create php.ini

PHP installs without a php.ini, so copy the development template:

```powershell
Copy-Item "$php\php.ini-development" "$php\php.ini"
```

Then edit `php.ini` and uncomment/add the following lines (the extension lines are in the Dynamic Extensions section):

```ini
extension_dir = "ext"
extension=mbstring
extension=mysqli
extension=openssl
extension=sqlsrv
```

`mysqli` is only needed for some legacy pages using the MySQL database. Check the extensions load with:

```powershell
php -m
```

Note that upgrading PHP with winget may replace the install folder, in which case repeat steps 2 and 3.

### 4. Set environment variables

The following environment variables are required to run the php site locally (and examples show setting these with Powershell). It is assumed the developer is running the site on a local instance of SQL Server, and so should be able to configure the host/username/password.

```powershell
New-Item Env:/currentseason -Value "15" # Current season number
New-Item Env:/mssqlservername -Value "dbhost.database.windows.net" # sql server database host name
New-Item Env:/mssqldb -Value "dbname" # sql db name
New-Item Env:/mssqluser -Value "readonlylogin" # username for sql db
New-Item Env:/mssqlpassword -Value "sqlpassword" # password for sql db
```

The following are temporarily required for some legacy pages which use the old/denormalised database scheme, hosted in MySQL

```powershell
New-Item Env:/sqlhost -Value "legacydbhost.mysql.database.azure.com" # legacy mysql db host name
New-Item Env:/dbname -Value "legacydbname" # legacy mysql db name
New-Item Env:/sqluser -Value "legacyuser" # username for legacy mysql db
New-Item Env:/sqlpassword -Value "legacypassword" # password for legacy mysql db
```

### 5. Run the site

From the root folder of the repository:

```powershell
php -S 127.0.0.1:9876
```

Then browse to http://127.0.0.1:9876

### Database info

Microsoft SQL Server is used in production. [Sql Server Express](https://www.microsoft.com/en-gb/sql-server/sql-server-downloads) is suitable for local (and free) hosting in a development environment.
The SQL database is backed up infrequently and stored to the repository in bacpac format. Please DO NOT submit database changes (either schema or data) to the repository.

Database schema is documented [here](docs/sql-schema.md)

At the time of writing, maintenance on the database is performed manually. Example queries can be seen [here](docs/sql-queries.md)
