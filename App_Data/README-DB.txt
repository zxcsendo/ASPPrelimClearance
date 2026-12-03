ASP Website MySQL dump
======================

File: asp_website_dump.sql
Database name: asp_website

Restore on another PC (XAMPP MySQL):

1. Start Apache + MySQL in XAMPP.
2. Open a terminal and run:

   C:\xampp\mysql\bin\mysql.exe -u root < App_Data\asp_website_dump.sql

   Or from phpMyAdmin: Import -> choose App_Data/asp_website_dump.sql -> Go.

3. Confirm Web.config connection string points to:
   Server=localhost;Port=3306;Database=asp_website;Uid=root;Pwd=;CharSet=utf8mb4

4. Pull this repo fully so Content/shoes and Uploads/menu images exist
   (menu rows reference those paths).

5. Or double-click App_Data\restore-db.bat after XAMPP MySQL is running.
