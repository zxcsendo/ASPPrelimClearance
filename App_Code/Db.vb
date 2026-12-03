Imports System.Configuration
Imports System.IO
Imports System.Web
Imports MySql.Data.MySqlClient

Public NotInheritable Class Db
    Private Sub New()
    End Sub

    Public Shared ReadOnly Property ConnectionString As String
        Get
            Dim cs = ConfigurationManager.ConnectionStrings("PrelimDb")
            If cs Is Nothing OrElse String.IsNullOrEmpty(cs.ConnectionString) Then
                Return "Server=localhost;Port=3306;Database=asp_website;Uid=root;Pwd=;CharSet=utf8mb4"
            End If
            Return cs.ConnectionString
        End Get
    End Property

    Public Shared Function Open() As MySqlConnection
        Dim conn As New MySqlConnection(ConnectionString)
        conn.Open()
        Return conn
    End Function

    Public Shared Sub EnsureReady()
        EnsureDatabase()
        EnsureTables()
        Try
            If HttpContext.Current IsNot Nothing Then
                Dim uploads As String = HttpContext.Current.Server.MapPath("~/Uploads")
                If Not Directory.Exists(uploads) Then Directory.CreateDirectory(uploads)
                Dim menuUploads As String = HttpContext.Current.Server.MapPath("~/Uploads/menu")
                If Not Directory.Exists(menuUploads) Then Directory.CreateDirectory(menuUploads)
            End If
        Catch
        End Try
    End Sub

    Private Shared Sub EnsureDatabase()
        Dim builder As New MySqlConnectionStringBuilder(ConnectionString)
        Dim dbName As String = builder.Database
        If String.IsNullOrEmpty(dbName) Then dbName = "asp_website"
        builder.Database = ""
        Using conn As New MySqlConnection(builder.ConnectionString)
            conn.Open()
            Using cmd As New MySqlCommand(
                "CREATE DATABASE IF NOT EXISTS `" & dbName.Replace("`", "``") & "` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci", conn)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Private Shared Sub EnsureTables()
        Dim sql As String =
            "CREATE TABLE IF NOT EXISTS users (" &
            "user_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY," &
            "username VARCHAR(255) NULL," &
            "password VARCHAR(255) NULL," &
            "display_name VARCHAR(255) NULL," &
            "user_type INT NULL," &
            "security_answer VARCHAR(255) NULL," &
            "full_name VARCHAR(100) NULL," &
            "age VARCHAR(10) NULL," &
            "gender VARCHAR(20) NULL," &
            "course_section VARCHAR(50) NULL," &
            "address VARCHAR(250) NULL," &
            "student_no VARCHAR(50) NULL," &
            "contact_no VARCHAR(50) NULL," &
            "photo_path VARCHAR(260) NULL" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;" &
            "CREATE TABLE IF NOT EXISTS MenuItems (" &
            "Id VARCHAR(32) NOT NULL PRIMARY KEY," &
            "Name VARCHAR(100) NOT NULL," &
            "Category VARCHAR(50) NOT NULL," &
            "Price DECIMAL(10,2) NOT NULL," &
            "ImagePath VARCHAR(260) NULL," &
            "Available TINYINT(1) NOT NULL DEFAULT 1," &
            "Stock INT NOT NULL DEFAULT 0," &
            "Sold INT NOT NULL DEFAULT 0" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;" &
            "CREATE TABLE IF NOT EXISTS Orders (" &
            "Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY," &
            "Username VARCHAR(50) NOT NULL," &
            "OrderType VARCHAR(30) NOT NULL," &
            "PaymentMethod VARCHAR(30) NOT NULL," &
            "Total DECIMAL(10,2) NOT NULL," &
            "CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;" &
            "CREATE TABLE IF NOT EXISTS OrderItems (" &
            "Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY," &
            "OrderId INT NOT NULL," &
            "MenuItemId VARCHAR(32) NULL," &
            "ItemName VARCHAR(100) NOT NULL," &
            "UnitPrice DECIMAL(10,2) NOT NULL," &
            "Qty INT NOT NULL," &
            "CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES Orders(Id)" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;" &
            "CREATE TABLE IF NOT EXISTS CalcHistory (" &
            "Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY," &
            "Username VARCHAR(50) NOT NULL," &
            "Expression VARCHAR(200) NOT NULL," &
            "ResultValue VARCHAR(100) NOT NULL," &
            "CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;" &
            "CREATE TABLE IF NOT EXISTS ToolCategories (" &
            "Name VARCHAR(80) NOT NULL PRIMARY KEY" &
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;"

        Using conn = Open()
            Using cmd As New MySqlCommand(sql, conn)
                cmd.ExecuteNonQuery()
            End Using
            EnsureUserExtraColumns(conn)
            EnsureMenuExtraColumns(conn)
        End Using
    End Sub

    Private Shared Sub EnsureMenuExtraColumns(conn As MySqlConnection)
        EnsureColumn(conn, "MenuItems", "Style", "VARCHAR(60) NULL")
        EnsureColumn(conn, "MenuItems", "Sizes", "VARCHAR(500) NULL")
    End Sub

    Private Shared Sub EnsureUserExtraColumns(conn As MySqlConnection)
        EnsureColumn(conn, "users", "email", "VARCHAR(120) NULL")
        EnsureColumn(conn, "users", "birthday", "VARCHAR(40) NULL")
        EnsureColumn(conn, "users", "nationality", "VARCHAR(80) NULL")
        EnsureColumn(conn, "users", "year_level", "VARCHAR(40) NULL")
        EnsureColumn(conn, "users", "guardian_name", "VARCHAR(120) NULL")
        EnsureColumn(conn, "users", "first_name", "VARCHAR(80) NULL")
        EnsureColumn(conn, "users", "middle_name", "VARCHAR(80) NULL")
        EnsureColumn(conn, "users", "last_name", "VARCHAR(80) NULL")
    End Sub

    Private Shared Sub EnsureColumn(conn As MySqlConnection, tableName As String, columnName As String, definition As String)
        Using check As New MySqlCommand(
            "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME=@t AND COLUMN_NAME=@c", conn)
            check.Parameters.AddWithValue("@t", tableName)
            check.Parameters.AddWithValue("@c", columnName)
            Dim count = Convert.ToInt32(check.ExecuteScalar())
            If count > 0 Then Return
        End Using
        Using alter As New MySqlCommand("ALTER TABLE `" & tableName & "` ADD COLUMN `" & columnName & "` " & definition, conn)
            alter.ExecuteNonQuery()
        End Using
    End Sub
End Class
