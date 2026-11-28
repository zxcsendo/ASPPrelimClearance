Imports Microsoft.VisualBasic
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Data
Imports MySql.Data.MySqlClient

Public Class Connection
    Public ConnectionString As String =
        If(ConfigurationManager.ConnectionStrings("PrelimDb") Is Nothing,
           "Server=localhost;Port=3306;Database=asp_website;Uid=root;Pwd=;CharSet=utf8mb4",
           ConfigurationManager.ConnectionStrings("PrelimDb").ConnectionString)

    Public Connect As MySqlConnection
    Public Parameters As New List(Of MySqlParameter)
    Public Data As New DataSet
    Public DataCount As Integer = 0

    Public Sub New()
        Connect = New MySqlConnection(ConnectionString)
    End Sub

    Public Sub Open()
        If Connect.State = ConnectionState.Closed Then
            Connect.Open()
        End If
    End Sub

    Public Sub Close()
        If Connect.State = ConnectionState.Open Then
            Connect.Close()
        End If
    End Sub

    Public Sub AddParam(ByVal key As String, ByVal value As String)
        Parameters.Add(New MySqlParameter(key, value))
    End Sub

    Public Function Query(ByVal command_query As String) As Boolean
        Open()
        Dim command As New MySqlCommand(command_query, Connect)

        If Parameters.Count > 0 Then
            For Each param As MySqlParameter In Parameters
                command.Parameters.Add(param)
            Next
            Parameters.Clear()
        End If

        Dim q As String = command_query.Trim().ToUpper()
        If q.StartsWith("INSERT") OrElse q.StartsWith("UPDATE") OrElse q.StartsWith("DELETE") Then
            Dim rowsAffected As Integer = command.ExecuteNonQuery()
            Close()
            Return rowsAffected > 0
        ElseIf q.StartsWith("SELECT") Then
            Dim adapter As New MySqlDataAdapter(command)
            Data = New DataSet()
            DataCount = adapter.Fill(Data)
            Close()
            Return DataCount > 0
        Else
            Close()
            Return False
        End If
    End Function
End Class
