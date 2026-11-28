Imports System.Web.UI

Partial Class CalculatorPage
    Inherits Page

    Protected HistoryJson As String = "[]"

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Calculator")
        LoadHistoryJson()
    End Sub

    Private Sub LoadHistoryJson()
        Try
            Db.EnsureReady()
            Dim userName As String = CurrentUserName()
            HistoryJson = CalcHistoryStore.ListJson(userName)
        Catch
            HistoryJson = "[]"
        End Try
    End Sub

    Private Function CurrentUserName() As String
        If Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing Then
            Return Context.User.Identity.Name
        End If
        Return ""
    End Function
End Class
