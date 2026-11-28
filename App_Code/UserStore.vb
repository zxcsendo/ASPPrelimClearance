Imports System.Collections.Generic
Imports System.Data
Imports System.Security.Cryptography
Imports System.Text

Public Class AppUser
    Public Property Username As String
    Public Property PasswordHash As String
    Public Property SecurityAnswerHash As String
    Public Property FullName As String
    Public Property Age As String
    Public Property Gender As String
    Public Property CourseSection As String
    Public Property Address As String
    Public Property StudentNo As String
    Public Property ContactNo As String
    Public Property PhotoPath As String
    Public Property DisplayName As String
    Public Property UserType As Integer
End Class

Public NotInheritable Class UserStore
    Private Sub New()
    End Sub

    Public Shared Sub EnsureSeed()
        Db.EnsureReady()
        Dim CONNECT As New Connection()
        If CONNECT.Query("SELECT user_id FROM users LIMIT 1") Then Return

        Dim passHash As String = Hash("1234")
        Dim ansHash As String = Hash("valenzuela")
        CONNECT.AddParam("@username", "joshua")
        CONNECT.AddParam("@password", passHash)
        CONNECT.AddParam("@display_name", "Joshua Trajano")
        CONNECT.AddParam("@user_type", "1")
        CONNECT.AddParam("@security_answer", ansHash)
        CONNECT.AddParam("@full_name", "Joshua Trajano")
        CONNECT.AddParam("@age", "19")
        CONNECT.AddParam("@gender", "Male")
        CONNECT.AddParam("@course_section", "BSIT 4A")
        CONNECT.AddParam("@address", "5225 Demetillo st. Valenzuela City")
        CONNECT.AddParam("@student_no", "1440")
        CONNECT.AddParam("@contact_no", "09349297178")
        CONNECT.AddParam("@photo_path", "")
        CONNECT.Query("INSERT INTO users (username, password, display_name, user_type, security_answer, full_name, age, gender, course_section, address, student_no, contact_no, photo_path) " &
                      "VALUES (@username, @password, @display_name, @user_type, @security_answer, @full_name, @age, @gender, @course_section, @address, @student_no, @contact_no, @photo_path)")
    End Sub

    Public Shared Function Hash(input As String) As String
        If input Is Nothing Then input = ""
        Using sha = SHA256.Create()
            Dim bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(input))
            Dim sb As New StringBuilder()
            For Each b As Byte In bytes
                sb.Append(b.ToString("x2"))
            Next
            Return sb.ToString()
        End Using
    End Function

    Private Shared Function MapRow(row As DataRow) As AppUser
        Return New AppUser With {
            .Username = Convert.ToString(row("username")),
            .PasswordHash = Convert.ToString(row("password")),
            .SecurityAnswerHash = Convert.ToString(row("security_answer")),
            .FullName = Convert.ToString(row("full_name")),
            .DisplayName = Convert.ToString(row("display_name")),
            .Age = Convert.ToString(row("age")),
            .Gender = Convert.ToString(row("gender")),
            .CourseSection = Convert.ToString(row("course_section")),
            .Address = Convert.ToString(row("address")),
            .StudentNo = Convert.ToString(row("student_no")),
            .ContactNo = Convert.ToString(row("contact_no")),
            .PhotoPath = Convert.ToString(row("photo_path")),
            .UserType = If(IsDBNull(row("user_type")), 0, Convert.ToInt32(row("user_type")))
        }
    End Function

    Public Shared Function LoadAll() As List(Of AppUser)
        EnsureSeed()
        Dim list As New List(Of AppUser)
        Dim CONNECT As New Connection()
        If Not CONNECT.Query("SELECT * FROM users ORDER BY username") Then Return list
        For Each row As DataRow In CONNECT.Data.Tables(0).Rows
            list.Add(MapRow(row))
        Next
        Return list
    End Function

    Public Shared Function Find(username As String) As AppUser
        If String.IsNullOrWhiteSpace(username) Then Return Nothing
        EnsureSeed()
        Dim CONNECT As New Connection()
        CONNECT.AddParam("@username", username.Trim())
        If Not CONNECT.Query("SELECT * FROM users WHERE username = @username LIMIT 1") Then Return Nothing
        Return MapRow(CONNECT.Data.Tables(0).Rows(0))
    End Function

    Public Shared Function Validate(username As String, password As String) As Boolean
        Dim u = Find(username)
        If u Is Nothing Then Return False
        Return String.Equals(u.PasswordHash, Hash(password), StringComparison.OrdinalIgnoreCase)
    End Function

    Public Shared Function Register(username As String, password As String, securityAnswer As String) As String
        If String.IsNullOrWhiteSpace(username) OrElse String.IsNullOrWhiteSpace(password) Then
            Return "Username and password are required."
        End If
        If password.Length < 4 Then Return "Password must be at least 4 characters."
        If String.IsNullOrWhiteSpace(securityAnswer) Then
            Return "Security answer is required for password recovery."
        End If
        If Find(username) IsNot Nothing Then Return "Username already exists."

        Dim CONNECT As New Connection()
        CONNECT.AddParam("@username", username.Trim())
        CONNECT.AddParam("@password", Hash(password))
        CONNECT.AddParam("@display_name", username.Trim())
        CONNECT.AddParam("@user_type", "0")
        CONNECT.AddParam("@security_answer", Hash(securityAnswer.Trim().ToLower()))
        CONNECT.AddParam("@full_name", username.Trim())
        CONNECT.AddParam("@age", "")
        CONNECT.AddParam("@gender", "")
        CONNECT.AddParam("@course_section", "")
        CONNECT.AddParam("@address", "")
        CONNECT.AddParam("@student_no", "")
        CONNECT.AddParam("@contact_no", "")
        CONNECT.AddParam("@photo_path", "")
        Dim ok = CONNECT.Query(
            "INSERT INTO users (username, password, display_name, user_type, security_answer, full_name, age, gender, course_section, address, student_no, contact_no, photo_path) " &
            "VALUES (@username, @password, @display_name, @user_type, @security_answer, @full_name, @age, @gender, @course_section, @address, @student_no, @contact_no, @photo_path)")
        If ok Then Return "OK"
        Return "Failed to register."
    End Function

    Public Shared Function ResetPassword(username As String, securityAnswer As String, newPassword As String) As String
        Dim u = Find(username)
        If u Is Nothing Then Return "Username not found."

        Dim ans As String = If(securityAnswer, "").Trim().ToLower()
        If Not String.Equals(u.SecurityAnswerHash, Hash(ans), StringComparison.OrdinalIgnoreCase) Then
            Return "Security answer is incorrect."
        End If
        If String.IsNullOrWhiteSpace(newPassword) OrElse newPassword.Length < 4 Then
            Return "New password must be at least 4 characters."
        End If

        Dim CONNECT As New Connection()
        CONNECT.AddParam("@password", Hash(newPassword))
        CONNECT.AddParam("@username", u.Username)
        If CONNECT.Query("UPDATE users SET password = @password WHERE username = @username") Then
            Return "OK"
        End If
        Return "Failed to update password."
    End Function

    Public Shared Sub UpdateProfile(updated As AppUser)
        Dim CONNECT As New Connection()
        CONNECT.AddParam("@full_name", If(updated.FullName, ""))
        CONNECT.AddParam("@display_name", If(updated.DisplayName, updated.FullName))
        CONNECT.AddParam("@age", If(updated.Age, ""))
        CONNECT.AddParam("@gender", If(updated.Gender, ""))
        CONNECT.AddParam("@course_section", If(updated.CourseSection, ""))
        CONNECT.AddParam("@address", If(updated.Address, ""))
        CONNECT.AddParam("@student_no", If(updated.StudentNo, ""))
        CONNECT.AddParam("@contact_no", If(updated.ContactNo, ""))
        CONNECT.AddParam("@photo_path", If(updated.PhotoPath, ""))
        CONNECT.AddParam("@username", If(updated.Username, ""))
        CONNECT.Query("UPDATE users SET full_name=@full_name, display_name=@display_name, age=@age, gender=@gender, course_section=@course_section, address=@address, student_no=@student_no, contact_no=@contact_no, photo_path=@photo_path WHERE username=@username")
    End Sub
End Class
