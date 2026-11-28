Imports System.Collections.Generic
Imports MySql.Data.MySqlClient

Public Class OrderLine
    Public Property MenuItemId As String
    Public Property ItemName As String
    Public Property UnitPrice As Decimal
    Public Property Qty As Integer
End Class

Public NotInheritable Class OrderStore
    Private Sub New()
    End Sub

    Public Shared Function PlaceOrder(username As String, orderType As String, paymentMethod As String, lines As List(Of OrderLine)) As Integer
        Db.EnsureReady()
        If lines Is Nothing OrElse lines.Count = 0 Then Return 0

        Dim total As Decimal = 0
        For Each line In lines
            total += line.UnitPrice * line.Qty
        Next

        Using conn = Db.Open()
            Using tx = conn.BeginTransaction()
                Dim orderId As Integer
                Using cmd As New MySqlCommand(
                    "INSERT INTO Orders (Username, OrderType, PaymentMethod, Total) VALUES (@Username, @OrderType, @PaymentMethod, @Total); SELECT LAST_INSERT_ID();", conn, tx)
                    cmd.Parameters.AddWithValue("@Username", If(username, ""))
                    cmd.Parameters.AddWithValue("@OrderType", If(orderType, ""))
                    cmd.Parameters.AddWithValue("@PaymentMethod", If(paymentMethod, "Cash"))
                    cmd.Parameters.AddWithValue("@Total", total)
                    orderId = Convert.ToInt32(cmd.ExecuteScalar())
                End Using

                For Each line In lines
                    Using cmd As New MySqlCommand(
                        "INSERT INTO OrderItems (OrderId, MenuItemId, ItemName, UnitPrice, Qty) VALUES (@OrderId, @MenuItemId, @ItemName, @UnitPrice, @Qty)", conn, tx)
                        cmd.Parameters.AddWithValue("@OrderId", orderId)
                        cmd.Parameters.AddWithValue("@MenuItemId", If(line.MenuItemId, ""))
                        cmd.Parameters.AddWithValue("@ItemName", If(line.ItemName, ""))
                        cmd.Parameters.AddWithValue("@UnitPrice", line.UnitPrice)
                        cmd.Parameters.AddWithValue("@Qty", line.Qty)
                        cmd.ExecuteNonQuery()
                    End Using
                Next

                tx.Commit()
                Return orderId
            End Using
        End Using
    End Function
End Class
