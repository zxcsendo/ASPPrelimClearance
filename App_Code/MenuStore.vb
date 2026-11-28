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
        If CountItems() > 0 Then Return

        Add(Make("Americano", "Coffee", 45, 40, 12))
        Add(Make("Cafe Latte", "Coffee", 55, 35, 20))
        Add(Make("Cappuccino", "Coffee", 55, 28, 8))
        Add(Make("Iced Coffee", "Coffee", 50, 45, 30))
        Add(Make("Chocolate", "Non-Coffee", 45, 30, 15))
        Add(Make("Matcha Latte", "Non-Coffee", 60, 22, 9))
        Add(Make("Iced Tea", "Drinks", 25, 60, 40))
        Add(Make("Bottled Water", "Drinks", 15, 80, 55))
        Add(Make("Burger Steak", "Meals", 75, 25, 18))
        Add(Make("Chicken Sandwich", "Sandwich", 65, 30, 22))
        Add(Make("Spaghetti", "Meals", 55, 20, 14))
        Add(Make("Halo-Halo", "Desserts", 45, 18, 11))
    End Sub

    Private Shared Function Make(name As String, cat As String, price As Decimal, stock As Integer, sold As Integer) As MenuItem
        Return New MenuItem With {
            .Id = Guid.NewGuid().ToString("N"),
            .Name = name,
            .Category = cat,
            .Price = price,
            .ImagePath = "",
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
        Return LoadAll().Select(Function(x) x.Category).Where(Function(c) Not String.IsNullOrEmpty(c)).Distinct().OrderBy(Function(c) c).ToList()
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
