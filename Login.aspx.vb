Imports System.Web.Security
Imports System.Web.UI

Partial Class LoginPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        UserStore.EnsureSeed()
        If Request.IsAuthenticated Then
            Response.Redirect("~/PersonalInfo.aspx")
            Return
        End If
        If Not IsPostBack AndAlso Request.QueryString("registered") = "1" Then
            litMsg.Text = "<span class='ok'>Account created. Please log in.</span>"
        End If
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        errUser.Text = ""
        errPass.Text = ""
        litMsg.Text = ""

        Dim user As String = If(txtUser.Text, "").Trim()
        Dim pass As String = If(txtPass.Text, "")
        Dim ok As Boolean = True

        If String.IsNullOrWhiteSpace(user) Then
            errUser.Text = "Username is required."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(pass) Then
            errPass.Text = "Password is required."
            ok = False
        End If
        If Not ok Then Return

        If Not UserStore.Validate(user, pass) Then
            litMsg.Text = "<span class='err'>Invalid username or password.</span>"
            Return
        End If

        FormsAuthentication.SetAuthCookie(user, chkRemember.Checked)
        Response.Redirect("~/PersonalInfo.aspx")
    End Sub
End Class
