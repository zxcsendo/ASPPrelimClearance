@echo off
setlocal
set MYSQL="C:\xampp\mysql\bin\mysql.exe"
if not exist %MYSQL% (
  echo mysqldump/mysql not found at C:\xampp\mysql\bin\mysql.exe
  echo Edit this script if MySQL is installed elsewhere.
  exit /b 1
)
echo Restoring asp_website from asp_website_dump.sql ...
%MYSQL% -u root < "%~dp0asp_website_dump.sql"
if errorlevel 1 (
  echo Restore failed.
  exit /b 1
)
echo Done. Database asp_website restored.
endlocal
