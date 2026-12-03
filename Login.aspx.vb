Imports System.Web.Security
Imports System.Web.UI

Partial Class LoginPage
    Inherits Page

    Dim CONNECT As New Connection()

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        UserStore.EnsureSeed()
        If Not IsPostBack AndAlso Request.QueryString("registered") = "1" Then
            litMsg.Text = "<span class='ok'>Account created. Please log in.</span>"
            hfMode.Value = "signin"
        End If
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        hfMode.Value = "signin"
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

        FormsAuthentication.SetAuthCookie(user, False)
        Response.Redirect("~/PersonalInfo.aspx")
    End Sub

    Protected Sub btnCreate_Click(sender As Object, e As EventArgs)
        hfMode.Value = "signup"
        errRegUser.Text = ""
        errRegPass.Text = ""
        errRegConfirm.Text = ""
        errRegAnswer.Text = ""
        litRegMsg.Text = ""

        Dim username As String = If(txtRegUser.Text, "").Trim()
        Dim password As String = If(txtRegPass.Text, "")
        Dim confirm As String = If(txtRegConfirm.Text, "")
        Dim answer As String = If(txtRegAnswer.Text, "").Trim()
        Dim ok As Boolean = True

        If String.IsNullOrWhiteSpace(username) Then
            errRegUser.Text = "Username is required."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(password) Then
            errRegPass.Text = "Password is required."
            ok = False
        ElseIf password.Length < 4 Then
            errRegPass.Text = "At least 4 characters."
            ok = False
        End If
        If password <> confirm Then
            errRegConfirm.Text = "Passwords do not match."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(answer) Then
            errRegAnswer.Text = "Security answer is required."
            ok = False
        End If
        If Not ok Then Return

        If UserStore.Find(username) IsNot Nothing Then
            litRegMsg.Text = "<span class='err'>Username already exists.</span>"
            ClientScript.RegisterStartupScript(Me.GetType(), "regFail", "alert('Failed to Register!');", True)
            Return
        End If

        CONNECT.AddParam("@username", username)
        CONNECT.AddParam("@password", UserStore.Hash(password))
        CONNECT.AddParam("@display_name", username)
        CONNECT.AddParam("@user_type", "0")
        CONNECT.AddParam("@security_answer", UserStore.Hash(answer.ToLower()))
        CONNECT.AddParam("@full_name", username)
        CONNECT.AddParam("@age", "")
        CONNECT.AddParam("@gender", "")
        CONNECT.AddParam("@course_section", "")
        CONNECT.AddParam("@address", "")
        CONNECT.AddParam("@student_no", "")
        CONNECT.AddParam("@contact_no", "")
        CONNECT.AddParam("@photo_path", "")

        Dim insert As Boolean = CONNECT.Query(
            "INSERT INTO users (username, password, display_name, user_type, security_answer, full_name, age, gender, course_section, address, student_no, contact_no, photo_path) " &
            "VALUES (@username, @password, @display_name, @user_type, @security_answer, @full_name, @age, @gender, @course_section, @address, @student_no, @contact_no, @photo_path)")

        If insert Then
            ClientScript.RegisterStartupScript(Me.GetType(), "regOk",
                "alert('Successfully Register!'); window.location='Login.aspx?registered=1';", True)
        Else
            litRegMsg.Text = "<span class='err'>Failed to register.</span>"
            ClientScript.RegisterStartupScript(Me.GetType(), "regFail", "alert('Failed to Register!');", True)
        End If
    End Sub
End Class
