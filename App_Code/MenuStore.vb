Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web
Imports MySql.Data.MySqlClient

Public Class MenuItem
    Public Property Id As String
    Public Property Name As String
    Public Property Style As String
    Public Property Category As String
    Public Property Price As Decimal
    Public Property ImagePath As String
    Public Property Available As Boolean
    Public Property Sold As Integer
    Public Property Stock As Integer
    ''' <summary>Comma-separated size labels, e.g. "M 6 / W 7.5,M 6.5 / W 8". Empty = all sizes.</summary>
    Public Property Sizes As String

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
        MigrateToLeBronRoster()
        If CountItems() = 0 Then SeedRoster()
        EnsureNxxtGen()
    End Sub

    Public Shared Function KnownCategories() As String()
        Return New String() {"LeBron TR 1", "LeBron NXXT Gen"}
    End Function

    Private Shared Sub SeedRoster()
        SeedTr1()
        SeedNxxt()
    End Sub

    Private Shared Sub SeedTr1()
        Add(Make("Aluminum/University Gold/White", "LeBron TR 1", 6495, 24, 3, ShoeImg("fj6151-401")))
        Add(Make("Dusty Cactus/Pink Blast/Black", "LeBron TR 1", 6495, 22, 5, ShoeImg("fj6151-301")))
        Add(Make("Black/White/Black", "LeBron TR 1", 6495, 30, 8, ShoeImg("fj6151-007")))
        Add(Make("Pinksicle/Alabaster/Hydrogen Blue/Black", "LeBron TR 1", 6495, 18, 4, ShoeImg("fj6151-602")))
        Add(Make("Cream II/Gold Leaf/White", "LeBron TR 1", 6495, 20, 6, ShoeImg("fj6151-202")))
        Add(Make("Sail/Orange Frost", "LeBron TR 1", 6495, 26, 7, ShoeImg("fj6151-102")))
        Add(Make("Cool Grey/Iron Grey/Aluminum", "LeBron TR 1", 6495, 28, 5, ShoeImg("fj6151-008")))
        Add(Make("Phantom/Light Orewood Brown/Metallic Gold/Camo Green", "LeBron TR 1", 6495, 16, 2, ShoeImg("fj6151-009")))
    End Sub

    Private Shared Sub SeedNxxt()
        Add(Make("Wolf Grey/Iron Grey/Black/White", "LeBron NXXT Gen", 7495, 20, 2, ShoeImg("dr8784-004")))
        Add(Make("Black/Medium Soft Pink/White", "LeBron NXXT Gen", 7495, 18, 3, ShoeImg("dr8784-003")))
        Add(Make("Light Orewood Brown/Sesame/Sail/Coral Chalk", "LeBron NXXT Gen", 7495, 16, 1, ShoeImg("dr8784-100")))
        Add(Make("White/Black/Metallic Silver", "LeBron NXXT Gen", 7495, 22, 4, ShoeImg("dr8784-101")))
    End Sub

    Private Shared Sub EnsureNxxtGen()
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("SELECT COUNT(*) FROM MenuItems WHERE Category=@Cat", conn)
                cmd.Parameters.AddWithValue("@Cat", "LeBron NXXT Gen")
                If Convert.ToInt32(cmd.ExecuteScalar()) > 0 Then Return
            End Using
        End Using
        SeedNxxt()
    End Sub

    Private Shared Function ShoeImg(fileStem As String) As String
        Return "~/Content/shoes/" & fileStem & ".png"
    End Function

    Private Shared Sub MigrateToLeBronRoster()
        Using conn = Db.Open()
            Dim needs As Boolean = False
            Using cmd As New MySqlCommand(
                "SELECT COUNT(*) FROM MenuItems WHERE Category IN ('Main Tools','Other Tools','Screw Driver','Hammer') " &
                "OR Name IN ('Felipe','Pat','Jack','Ticks') OR IFNULL(ImagePath,'') LIKE '%/Content/tools/%'", conn)
                If Convert.ToInt32(cmd.ExecuteScalar()) > 0 Then needs = True
            End Using
            If Not needs Then
                Using cmd As New MySqlCommand("SELECT COUNT(*) FROM MenuItems WHERE Category='LeBron TR 1'", conn)
                    If Convert.ToInt32(cmd.ExecuteScalar()) = 0 AndAlso CountItems() > 0 Then needs = True
                End Using
            End If
            If Not needs Then Return
            Using del As New MySqlCommand("DELETE FROM MenuItems", conn)
                del.ExecuteNonQuery()
            End Using
        End Using
        SeedTr1()
        SeedNxxt()
    End Sub

    Private Shared Function Make(name As String, cat As String, price As Decimal, stock As Integer, sold As Integer, Optional imagePath As String = "") As MenuItem
        Dim style As String = ""
        If Not String.IsNullOrEmpty(imagePath) Then
            style = Path.GetFileNameWithoutExtension(imagePath).ToUpperInvariant()
        End If
        Return New MenuItem With {
            .Id = Guid.NewGuid().ToString("N"),
            .Name = name,
            .Style = style,
            .Category = cat,
            .Price = price,
            .ImagePath = If(imagePath, ""),
            .Available = True,
            .Stock = stock,
            .Sold = sold,
            .Sizes = ""
        }
    End Function

    Private Shared Function CountItems() As Integer
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("SELECT COUNT(*) FROM MenuItems", conn)
                Return Convert.ToInt32(cmd.ExecuteScalar())
            End Using
        End Using
    End Function

    Private Shared Function HasColumn(r As MySqlDataReader, name As String) As Boolean
        For i As Integer = 0 To r.FieldCount - 1
            If String.Equals(r.GetName(i), name, StringComparison.OrdinalIgnoreCase) Then Return True
        Next
        Return False
    End Function

    Private Shared Function ReadItem(r As MySqlDataReader) As MenuItem
        Dim style As String = ""
        Dim sizes As String = ""
        If HasColumn(r, "Style") AndAlso Not IsDBNull(r("Style")) Then style = Convert.ToString(r("Style"))
        If HasColumn(r, "Sizes") AndAlso Not IsDBNull(r("Sizes")) Then sizes = Convert.ToString(r("Sizes"))
        Dim imagePath As String = Convert.ToString(r("ImagePath"))
        If String.IsNullOrEmpty(style) AndAlso Not String.IsNullOrEmpty(imagePath) Then
            style = Path.GetFileNameWithoutExtension(imagePath).ToUpperInvariant()
        End If
        Return New MenuItem With {
            .Id = Convert.ToString(r("Id")),
            .Name = Convert.ToString(r("Name")),
            .Style = style,
            .Category = Convert.ToString(r("Category")),
            .Price = Convert.ToDecimal(r("Price")),
            .ImagePath = imagePath,
            .Available = Convert.ToBoolean(r("Available")),
            .Stock = Convert.ToInt32(r("Stock")),
            .Sold = Convert.ToInt32(r("Sold")),
            .Sizes = If(sizes, "")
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
        ' Include known + custom categories even before items exist,
        ' so new categories show up in Manage / Ordering tabs immediately.
        Return AllCategoryOptions()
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
                "INSERT INTO MenuItems (Id, Name, Style, Category, Price, ImagePath, Available, Stock, Sold, Sizes) " &
                "VALUES (@Id, @Name, @Style, @Category, @Price, @ImagePath, @Available, @Stock, @Sold, @Sizes)", conn)
                BindItem(cmd, item)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Public Shared Sub Update(item As MenuItem)
        Using conn = Db.Open()
            Using cmd As New MySqlCommand(
                "UPDATE MenuItems SET Name=@Name, Style=@Style, Category=@Category, Price=@Price, ImagePath=@ImagePath, " &
                "Available=@Available, Stock=@Stock, Sold=@Sold, Sizes=@Sizes WHERE Id=@Id", conn)
                BindItem(cmd, item)
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Private Shared Sub BindItem(cmd As MySqlCommand, item As MenuItem)
        cmd.Parameters.AddWithValue("@Id", If(item.Id, ""))
        cmd.Parameters.AddWithValue("@Name", If(item.Name, ""))
        cmd.Parameters.AddWithValue("@Style", If(item.Style, ""))
        cmd.Parameters.AddWithValue("@Category", If(item.Category, ""))
        cmd.Parameters.AddWithValue("@Price", item.Price)
        cmd.Parameters.AddWithValue("@ImagePath", If(item.ImagePath, ""))
        cmd.Parameters.AddWithValue("@Available", If(item.Available, 1, 0))
        cmd.Parameters.AddWithValue("@Stock", item.Stock)
        cmd.Parameters.AddWithValue("@Sold", item.Sold)
        cmd.Parameters.AddWithValue("@Sizes", If(item.Sizes, ""))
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
