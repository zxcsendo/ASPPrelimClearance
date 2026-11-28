Imports System.Web.UI

Partial Class ForgotPasswordPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        UserStore.EnsureSeed()
    End Sub

    Protected Sub btnReset_Click(sender As Object, e As EventArgs)
        errUser.Text = ""
        errAnswer.Text = ""
        errPass.Text = ""
        litMsg.Text = ""

        Dim user As String = If(txtUser.Text, "").Trim()
        Dim answer As String = If(txtAnswer.Text, "").Trim()
        Dim pass As String = If(txtPass.Text, "")
        Dim ok As Boolean = True

        If String.IsNullOrWhiteSpace(user) Then
            errUser.Text = "Username is required."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(answer) Then
            errAnswer.Text = "Security answer is required."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(pass) OrElse pass.Length < 4 Then
            errPass.Text = "New password must be at least 4 characters."
            ok = False
        End If
        If Not ok Then Return

        Dim result As String = UserStore.ResetPassword(user, answer, pass)
        If result <> "OK" Then
            litMsg.Text = "<span class='err'>" & Server.HtmlEncode(result) & "</span>"
            Return
        End If

        litMsg.Text = "<span class='ok'>Password updated. You can log in now.</span>"
    End Sub
End Class
