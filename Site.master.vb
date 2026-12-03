Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.HtmlControls

Partial Class SiteMaster
    Inherits MasterPage

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        Dim authed As Boolean = Request.IsAuthenticated
        navLogin.Visible = Not authed
        btnLogout.Visible = authed
        SetActiveNav()
    End Sub

    Public Sub SetTitle(title As String)
        litPageTitle.Text = title
    End Sub

    Private Sub SetActiveNav()
        Dim path As String = Request.AppRelativeCurrentExecutionFilePath.ToLower()
        Mark(navLogin, path.Contains("login") OrElse path.Contains("register") OrElse path.Contains("forgotpassword"))
        Mark(navInfo, path.Contains("personalinfo"))
        Mark(navCalc, path.Contains("calculator"))
        Mark(navCard, path.Contains("profilecard"))
        Mark(navOrder, path.Contains("ordering") OrElse path.Contains("menumanage"))
    End Sub

    Private Sub Mark(a As HtmlAnchor, isActive As Boolean)
        If a Is Nothing Then Return
        If isActive Then
            a.Attributes("class") = "nav-item active"
        Else
            a.Attributes("class") = "nav-item"
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        FormsAuthentication.SignOut()
        Session.Clear()
        Response.Redirect("~/Login.aspx")
    End Sub
End Class
