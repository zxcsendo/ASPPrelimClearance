Imports System.Text
Imports MySql.Data.MySqlClient

Public Class CalcHistoryRow
    Public Property expr As String
    Public Property res As String
    Public Property at As String
End Class

Public NotInheritable Class CalcHistoryStore
    Private Sub New()
    End Sub

    Public Shared Function ListJson(username As String) As String
        Db.EnsureReady()
        Dim sb As New StringBuilder()
        sb.Append("[")
        Dim first As Boolean = True
        Using conn = Db.Open()
            Using cmd As New MySqlCommand(
                "SELECT `Expression`, `ResultValue`, `CreatedAt` FROM `CalcHistory` " &
                "WHERE `Username`=@Username ORDER BY `Id` DESC LIMIT 50", conn)
                cmd.Parameters.AddWithValue("@Username", If(username, ""))
                Using r = cmd.ExecuteReader()
                    While r.Read()
                        If Not first Then sb.Append(",")
                        first = False
                        Dim created = Convert.ToDateTime(r("CreatedAt"))
                        sb.Append("{")
                        sb.Append("""expr"":""").Append(JsonEscape(Convert.ToString(r("Expression")))).Append("""")
                        sb.Append(",""res"":""").Append(JsonEscape(Convert.ToString(r("ResultValue")))).Append("""")
                        sb.Append(",""at"":""").Append(JsonEscape(created.ToString("h:mm:ss tt"))).Append("""")
                        sb.Append("}")
                    End While
                End Using
            End Using
        End Using
        sb.Append("]")
        Return sb.ToString()
    End Function

    Public Shared Sub Add(username As String, expr As String, res As String)
        Db.EnsureReady()
        Using conn = Db.Open()
            Using cmd As New MySqlCommand(
                "INSERT INTO `CalcHistory` (`Username`, `Expression`, `ResultValue`) VALUES (@Username, @Expression, @ResultValue)", conn)
                cmd.Parameters.AddWithValue("@Username", If(username, ""))
                cmd.Parameters.AddWithValue("@Expression", LeftSafe(expr, 200))
                cmd.Parameters.AddWithValue("@ResultValue", LeftSafe(res, 100))
                cmd.ExecuteNonQuery()
            End Using

            Using cmd As New MySqlCommand(
                "DELETE FROM `CalcHistory` WHERE `Username`=@Username AND `Id` NOT IN (" &
                "SELECT `Id` FROM (SELECT `Id` FROM `CalcHistory` WHERE `Username`=@Username ORDER BY `Id` DESC LIMIT 50) t)", conn)
                cmd.Parameters.AddWithValue("@Username", If(username, ""))
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Public Shared Sub Clear(username As String)
        Db.EnsureReady()
        Using conn = Db.Open()
            Using cmd As New MySqlCommand("DELETE FROM `CalcHistory` WHERE `Username`=@Username", conn)
                cmd.Parameters.AddWithValue("@Username", If(username, ""))
                cmd.ExecuteNonQuery()
            End Using
        End Using
    End Sub

    Private Shared Function LeftSafe(s As String, maxLen As Integer) As String
        If s Is Nothing Then Return ""
        If s.Length <= maxLen Then Return s
        Return s.Substring(0, maxLen)
    End Function

    Private Shared Function JsonEscape(s As String) As String
        If s Is Nothing Then Return ""
        Return s.Replace("\", "\\").Replace("""", "\""").Replace(vbCr, "\r").Replace(vbLf, "\n")
    End Function
End Class
