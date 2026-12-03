Imports System.Web.UI

Partial Class RegisterPage
    Inherits Page

    Dim CONNECT As New Connection()

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Request.IsAuthenticated Then
            Response.Redirect("~/PersonalInfo.aspx")
            Return
        End If
        Response.Redirect("~/Login.aspx?mode=signup")
    End Sub

    Protected Sub btnCreate_Click(sender As Object, e As EventArgs)
        errUser.Text = ""
        errPass.Text = ""
        errConfirm.Text = ""
        errAnswer.Text = ""
        litMsg.Text = ""

        Dim username As String = If(txtUser.Text, "").Trim()
        Dim password As String = If(txtPass.Text, "")
        Dim confirm As String = If(txtConfirm.Text, "")
        Dim answer As String = If(txtAnswer.Text, "").Trim()
        Dim ok As Boolean = True

        If String.IsNullOrWhiteSpace(username) Then
            errUser.Text = "Username is required."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(password) Then
            errPass.Text = "Password is required."
            ok = False
        ElseIf password.Length < 4 Then
            errPass.Text = "At least 4 characters."
            ok = False
        End If
        If password <> confirm Then
            errConfirm.Text = "Passwords do not match."
            ok = False
        End If
        If String.IsNullOrWhiteSpace(answer) Then
            errAnswer.Text = "Security answer is required."
            ok = False
        End If
        If Not ok Then Return

        If UserStore.Find(username) IsNot Nothing Then
            litMsg.Text = "<span class='err'>Username already exists.</span>"
            ClientScript.RegisterStartupScript(Me.GetType(), "regFail", "alert('Failed to Register!');", True)
            Return
        End If

        ' PPT-style register via Connection class into users table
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
            litMsg.Text = "<span class='err'>Failed to register.</span>"
            ClientScript.RegisterStartupScript(Me.GetType(), "regFail", "alert('Failed to Register!');", True)
        End If
    End Sub
End Class
