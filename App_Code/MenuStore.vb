Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web
Imports MySql.Data.MySqlClient

Public Class MenuItem
    Public Property Id As String
    Public Property Name As String
    Public Property Category As String
    Public Property Price As Decimal
    Public Property ImagePath As String
    Public Property Available As Boolean
    Public Property Sold As Integer
    Public Property Stock As Integer

    Public ReadOnly Property ArgKey As String
        Get
            Return Id
        End Get
    End Property

    Public ReadOnly Property CanOrder As Boolean
        Get
            Return Available AndAlso Stock > 0
        End Get
    End Property

    Public ReadOnly Property StatusText As String
        Get
            If Not Available OrElse Stock <= 0 Then Return "Out of stock"
            Return "Available"
        End Get
    End Property

    Public ReadOnly Property StockText As String
        Get
            Return Stock.ToString() & " in stock"
        End Get
    End Property

    Public ReadOnly Property PriceText As String
        Get
            Return "P" & Price.ToString("0.00")
        End Get
    End Property

    Public ReadOnly Property HasImage As Boolean
        Get
            Return Not String.IsNullOrEmpty(ImagePath)
        End Get
    End Property
End Class

Public NotInheritable Class MenuStore
    Private Sub New()
    End Sub

    Public Shared Sub EnsureSeed()
        Db.EnsureReady()
        Try
            If HttpContext.Current IsNot Nothing Then
                Dim uploads As String = HttpContext.Current.Server.MapPath("~/Uploads/menu")
                If Not Directory.Exists(uploads) Then Directory.CreateDirectory(uploads)
            End If
        Catch
        End Try
        MigrateToMainOther()
        If CountItems() > 0 Then Return
        SeedRoster()
    End Sub

    Public Shared Function KnownCategories() As String()
        Return New String() {"Main Tools", "Other Tools"}
    End Function

    Private Shared Function IsMainTool(name As String) As Boolean
        Dim n As String = If(name, "").Trim()
        Return {"Felipe", "Turner", "Pat", "Dusty", "Squeeze", "Stretch", "Rusty", "Flicker"}.
            Any(Function(x) String.Equals(x, n, StringComparison.OrdinalIgnoreCase))
    End Function

    Private Shared Function GroupFor(name As String) As String
        If IsMainTool(name) Then Return "Main Tools"
        Return "Other Tools"
    End Function

    Private Shared Sub SeedRoster()
        Add(Make("Felipe", "Main Tools", 85, 40, 12, ToolImg("felipe")))
        Add(Make("Turner", "Main Tools", 85, 38, 10, ToolImg("turner")))
        Add(Make("Pat", "Main Tools", 120, 35, 14, ToolImg("pat")))
        Add(Make("Dusty", "Main Tools", 150, 28, 9, ToolImg("dusty")))
        Add(Make("Squeeze", "Main Tools", 95, 32, 11, ToolImg("squeeze")))
        Add(Make("Stretch", "Main Tools", 75, 40, 16, ToolImg("stretch")))
        Add(Make("Rusty", "Main Tools", 110, 30, 13, ToolImg("rusty")))
        Add(Make("Flicker", "Main Tools", 90, 26, 8, ToolImg("flicker")))
        Add(Make("Spinner", "Other Tools", 70, 34, 7, ToolImg("spinner")))
        Add(Make("Pinzas", "Other Tools", 80, 30, 6, ToolImg("pinzas")))
        Add(Make("Beamer", "Other Tools", 95, 24, 5, ToolImg("beamer")))
        Add(Make("Lefty", "Other Tools", 88, 28, 9, ToolImg("lefty")))
        Add(Make("Lily", "Other Tools", 78, 30, 8, ToolImg("lily")))
        Add(Make("Junior", "Other Tools", 65, 36, 10, ToolImg("junior")))
        Add(Make("Zip", "Other Tools", 72, 32, 7, ToolImg("zip")))
        Add(Make("Sneeze", "Other Tools", 68, 28, 6, ToolImg("sneeze")))
        Add(Make("Totts", "Other Tools", 76, 25, 4, ToolImg("totts")))
        Add(Make("Roland", "Other Tools", 99, 22, 6, ToolImg("roland")))
        Add(Make("Jack", "Other Tools", 105, 20, 5, ToolImg("jack")))
    End Sub

    Private Shared Function ToolImg(fileStem As String) As String
        Return "~/Content/tools/" & fileStem & ".png"
    End Function

    Private Shared Sub MigrateToMainOther()
        Using conn = Db.Open()
            ' Drop old coffee / bad seed rows
            Using delTicks As New MySqlCommand("DELETE FROM MenuItems WHERE Name='Ticks'", conn)
                delTicks.ExecuteNonQuery()
            End Using

            Dim needs As Boolean = False
            Using cmd As New MySqlCommand(
                "SELECT COUNT(*) FROM MenuItems WHERE Category NOT IN ('Main Tools','Other Tools')", conn)
                If Convert.ToInt32(cmd.ExecuteScalar()) > 0 Then needs = True
            End Using
            If Not needs Then Return

            Dim updates As New List(Of KeyValuePair(Of String, String))
            Using cmd As New MySqlCommand("SELECT Id, Name FROM MenuItems", conn)
                Using r = cmd.ExecuteReader()
                    While r.Read()
                        updates.Add(New KeyValuePair(Of String, String)(
                            Convert.ToString(r("Id")),
                            GroupFor(Convert.ToString(r("Name")))))
                    End While
                End Using
            End Using
            For Each u In updates
                Using up As New MySqlCommand("UPDATE MenuItems SET Category=@Cat WHERE Id=@Id", conn)
                    up.Parameters.AddWithValue("@Cat", u.Value)
                    up.Parameters.AddWithValue("@Id", u.Key)
                    up.ExecuteNonQuery()
                End Using
            Next
        End Using
    End Sub

    Private Shared Function Make(name As String, cat As String, price As Decimal, stock As Integer, sold As Integer, Optional imagePath As String = "") As MenuItem
        Return New MenuItem With {
            .Id = Guid.NewGuid().ToString("N"),
            .Name = name,
            .Category = cat,
            .Price = price,
            .ImagePath = If(imagePath, ""),
            .Available = True,
            .Stock = stock,
            .Sold = sold
        }
    End Function

    Private Shared Function CountItems() As Integer
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("SELECT COUNT(*) FROM MenuItems", conn)
                Return Convert.ToInt32(cmd.ExecuteScalar())
            End Using
        End Using
    End Function

    Private Shared Function ReadItem(r As MySqlDataReader) As MenuItem
        Return New MenuItem With {
            .Id = Convert.ToString(r("Id")),
            .Name = Convert.ToString(r("Name")),
            .Category = Convert.ToString(r("Category")),
            .Price = Convert.ToDecimal(r("Price")),
            .ImagePath = Convert.ToString(r("ImagePath")),
            .Available = Convert.ToBoolean(r("Available")),
            .Stock = Convert.ToInt32(r("Stock")),
            .Sold = Convert.ToInt32(r("Sold"))
        }
    End Function

    Public Shared Function LoadAll() As List(Of MenuItem)
        EnsureSeed()
        Dim list As New List(Of MenuItem)
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("SELECT * FROM MenuItems ORDER BY Category, Name", conn)
                Using r = cmd.ExecuteReader()
                    While r.Read()
                        list.Add(ReadItem(r))
                    End While
                End Using
            End Using
        End Using
        Return list
    End Function

    Public Shared Function GetById(id As String) As MenuItem
        If String.IsNullOrEmpty(id) Then Return Nothing
        EnsureSeed()
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("SELECT * FROM MenuItems WHERE Id = @Id LIMIT 1", conn)
                cmd.Parameters.AddWithValue("@Id", id)
                Using r = cmd.ExecuteReader()
                    If r.Read() Then Return ReadItem(r)
                End Using
            End Using
        End Using
        Return Nothing
    End Function

    Public Shared Function Categories() As List(Of String)
        Dim present = LoadAll().Select(Function(x) x.Category).Where(Function(c) Not String.IsNullOrEmpty(c)).Distinct().ToList()
        Dim ordered As New List(Of String)
        For Each known In KnownCategories()
            If present.Any(Function(c) String.Equals(c, known, StringComparison.OrdinalIgnoreCase)) Then
                ordered.Add(known)
            End If
        Next
        For Each extra In present.OrderBy(Function(c) c)
            If Not ordered.Any(Function(c) String.Equals(c, extra, StringComparison.OrdinalIgnoreCase)) Then
                ordered.Add(extra)
            End If
        Next
        Return ordered
    End Function

    Public Shared Function AllCategoryOptions() As List(Of String)
        Dim opts As New List(Of String)
        For Each known In KnownCategories()
            opts.Add(known)
        Next
        For Each custom In LoadCustomCategories()
            If Not opts.Any(Function(c) String.Equals(c, custom, StringComparison.OrdinalIgnoreCase)) Then
                opts.Add(custom)
            End If
        Next
        For Each used In LoadAll().Select(Function(x) x.Category).Where(Function(c) Not String.IsNullOrEmpty(c)).Distinct()
            If Not opts.Any(Function(c) String.Equals(c, used, StringComparison.OrdinalIgnoreCase)) Then
                opts.Add(used)
            End If
        Next
        Return opts
    End Function

    Public Shared Function IsValidCategory(cat As String) As Boolean
        Dim v As String = If(cat, "").Trim()
        If v.Length = 0 Then Return False
        Return AllCategoryOptions().Any(Function(c) String.Equals(c, v, StringComparison.OrdinalIgnoreCase))
    End Function

    Public Shared Function AddCategory(name As String) As String
        Dim v As String = If(name, "").Trim()
        If v.Length = 0 Then Return "Category name is required."
        If v.Length > 80 Then Return "Category name is too long."
        If AllCategoryOptions().Any(Function(c) String.Equals(c, v, StringComparison.OrdinalIgnoreCase)) Then
            Return "Category already exists."
        End If
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("INSERT INTO ToolCategories (Name) VALUES (@Name)", conn)
                cmd.Parameters.AddWithValue("@Name", v)
                cmd.ExecuteNonQuery()
            End Using
        End Using
        Return ""
    End Function

    Private Shared Function LoadCustomCategories() As List(Of String)
        Dim list As New List(Of String)
        Try
            Using conn = Db.Open()
                Using cmd As New MySqlCommand("SELECT Name FROM ToolCategories ORDER BY Name", conn)
                    Using r = cmd.ExecuteReader()
                        While r.Read()
                            list.Add(Convert.ToString(r("Name")))
                        End While
                    End Using
                End Using
            End Using
        Catch
        End Try
        Return list
    End Function

    Public Shared Sub Add(item As MenuItem)
        If String.IsNullOrEmpty(item.Id) Then item.Id = Guid.NewGuid().ToString("N")
        Using conn = Db.Open()
            Using cmd As New MySqlCommand(
                "INSERT INTO MenuItems (Id, Name, Category, Price, ImagePath, Available, Stock, Sold) " &
                "VALUES (@Id, @Name, @Category, @Price, @ImagePath, @Available, @Stock, @Sold)", conn)
                BindItem(cmd, item)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Public Shared Sub Update(item As MenuItem)
        Using conn = Db.Open()
            Using cmd As New MySqlCommand(
                "UPDATE MenuItems SET Name=@Name, Category=@Category, Price=@Price, ImagePath=@ImagePath, " &
                "Available=@Available, Stock=@Stock, Sold=@Sold WHERE Id=@Id", conn)
                BindItem(cmd, item)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Private Shared Sub BindItem(cmd As MySqlCommand, item As MenuItem)
        cmd.Parameters.AddWithValue("@Id", If(item.Id, ""))
        cmd.Parameters.AddWithValue("@Name", If(item.Name, ""))
        cmd.Parameters.AddWithValue("@Category", If(item.Category, ""))
        cmd.Parameters.AddWithValue("@Price", item.Price)
        cmd.Parameters.AddWithValue("@ImagePath", If(item.ImagePath, ""))
        cmd.Parameters.AddWithValue("@Available", If(item.Available, 1, 0))
        cmd.Parameters.AddWithValue("@Stock", item.Stock)
        cmd.Parameters.AddWithValue("@Sold", item.Sold)
    End Sub

    Public Shared Sub Delete(id As String)
        Dim item = GetById(id)
        If item Is Nothing Then Return
        If Not String.IsNullOrEmpty(item.ImagePath) Then
            Try
                Dim phys = HttpContext.Current.Server.MapPath(item.ImagePath)
                If File.Exists(phys) Then File.Delete(phys)
            Catch
            End Try
        End If
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("DELETE FROM MenuItems WHERE Id = @Id", conn)
                cmd.Parameters.AddWithValue("@Id", id)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Public Shared Function ConsumeStock(id As String, qty As Integer) As Boolean
        Using conn = Db.Open()
            Using tx = conn.BeginTransaction()
                Dim stock As Integer = 0
                Dim available As Boolean = False
                Using cmd As New MySqlCommand("SELECT Stock, Available FROM MenuItems WHERE Id = @Id", conn, tx)
                    cmd.Parameters.AddWithValue("@Id", id)
                    Using r = cmd.ExecuteReader()
                        If Not r.Read() Then
                            tx.Rollback()
                            Return False
                        End If
                        stock = Convert.ToInt32(r("Stock"))
                        available = Convert.ToBoolean(r("Available"))
                    End Using
                End Using

                If Not available OrElse qty <= 0 OrElse stock < qty Then
                    tx.Rollback()
                    Return False
                End If

                Dim newStock As Integer = stock - qty
                Dim stillAvail As Integer = If(newStock > 0, 1, 0)
                Using cmd As New MySqlCommand(
                    "UPDATE MenuItems SET Stock=@Stock, Sold=Sold+@Qty, Available=@Available WHERE Id=@Id", conn, tx)
                    cmd.Parameters.AddWithValue("@Stock", newStock)
                    cmd.Parameters.AddWithValue("@Qty", qty)
                    cmd.Parameters.AddWithValue("@Available", stillAvail)
                    cmd.Parameters.AddWithValue("@Id", id)
                    cmd.ExecuteNonQuery()
                End Using
                tx.Commit()
                Return True
            End Using
        End Using
    End Function
End Class
