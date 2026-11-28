Imports System.Data
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports MySql.Data.MySqlClient

Partial Class DbBrowserPage
    Inherits Page

    Private Property ActiveTable As String
        Get
            Dim v = TryCast(ViewState("table"), String)
            If v Is Nothing Then Return ""
            Return v
        End Get
        Set(value As String)
            ViewState("table") = value
        End Set
    End Property

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Prefer real phpMyAdmin
        Response.Redirect("http://localhost/phpmyadmin/index.php?route=/database/structure&db=prelim_asp_clearance", False)
        Context.ApplicationInstance.CompleteRequest()
    End Sub

    Protected Function TableCss(nameObj As Object) As String
        Return "dbb-table"
    End Function

    Protected Sub rptTables_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
    End Sub

    Protected Sub btnRefresh_Click(sender As Object, e As EventArgs)
    End Sub
End Class
