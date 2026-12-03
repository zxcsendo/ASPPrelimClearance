Imports System.Collections.Generic
Imports System.IO
Imports System.Text
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Class PersonalInfoPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Personal Info")
        UserStore.EnsureSeed()

        If Not IsPostBack Then
            hfStayOnForm.Value = ""
            LoadProfile()
        Else
            ' After submit/clear only — refresh still opens Portfolio
            hfStayOnForm.Value = "1"
        End If
    End Sub

    Private Function CurrentUsername() As String
        If Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing AndAlso Context.User.Identity.IsAuthenticated Then
            Return Context.User.Identity.Name
        End If
        Return "joshua"
    End Function

    Private Shared Function JoinName(first As String, middle As String, last As String) As String
        Dim parts As New List(Of String)
        If Not String.IsNullOrWhiteSpace(first) Then parts.Add(first.Trim())
        If Not String.IsNullOrWhiteSpace(middle) Then parts.Add(middle.Trim())
        If Not String.IsNullOrWhiteSpace(last) Then parts.Add(last.Trim())
        Return String.Join(" ", parts.ToArray())
    End Function

    Private Sub SplitIntoNameFields(fullName As String, first As String, middle As String, last As String)
        If Not String.IsNullOrWhiteSpace(first) OrElse Not String.IsNullOrWhiteSpace(last) Then
            txtFirstName.Text = If(first, "")
            txtMiddleName.Text = If(middle, "")
            txtLastName.Text = If(last, "")
            Return
        End If

        Dim parts = If(fullName, "").Trim().Split(New Char() {" "c}, StringSplitOptions.RemoveEmptyEntries)
        If parts.Length = 0 Then
            txtFirstName.Text = ""
            txtMiddleName.Text = ""
            txtLastName.Text = ""
        ElseIf parts.Length = 1 Then
            txtFirstName.Text = parts(0)
            txtMiddleName.Text = ""
            txtLastName.Text = ""
        ElseIf parts.Length = 2 Then
            txtFirstName.Text = parts(0)
            txtMiddleName.Text = ""
            txtLastName.Text = parts(1)
        Else
            txtFirstName.Text = parts(0)
            txtLastName.Text = parts(parts.Length - 1)
            txtMiddleName.Text = String.Join(" ", parts, 1, parts.Length - 2)
        End If
    End Sub

    Private Sub LoadProfile()
        Dim u = UserStore.Find(CurrentUsername())
        If u Is Nothing Then Return

        SplitIntoNameFields(u.FullName, u.FirstName, u.MiddleName, u.LastName)
        txtNickname.Text = If(u.DisplayName, "")
        txtAge.Text = If(u.Age, "")
        If Not String.IsNullOrEmpty(u.Gender) AndAlso ddlGender.Items.FindByValue(u.Gender) IsNot Nothing Then
            ddlGender.SelectedValue = u.Gender
        End If
        txtBirthday.Text = If(u.Birthday, "")
        txtStudentNo.Text = If(u.StudentNo, "")
        txtCourse.Text = If(u.CourseSection, "")
        If Not String.IsNullOrEmpty(u.YearLevel) AndAlso ddlYearLevel.Items.FindByValue(u.YearLevel) IsNot Nothing Then
            ddlYearLevel.SelectedValue = u.YearLevel
        End If
        txtContact.Text = If(u.ContactNo, "")
        txtEmail.Text = If(u.Email, "")
        txtNationality.Text = If(u.Nationality, "")
        txtGuardian.Text = If(u.GuardianName, "")
        txtAddress.Text = If(u.Address, "")

        BindPortfolio(u)

        If Not String.IsNullOrWhiteSpace(u.FullName) OrElse Not String.IsNullOrWhiteSpace(u.FirstName) OrElse Not String.IsNullOrWhiteSpace(u.StudentNo) Then
            ShowResultsTable(u)
        End If
    End Sub

    Private Shared Function OrDash(value As String) As String
        If String.IsNullOrWhiteSpace(value) Then Return "—"
        Return value.Trim()
    End Function

    Private Shared Function DisplayNameOf(u As AppUser) As String
        Dim full = JoinName(If(u.FirstName, ""), If(u.MiddleName, ""), If(u.LastName, ""))
        If Not String.IsNullOrWhiteSpace(full) Then Return full
        If Not String.IsNullOrWhiteSpace(u.FullName) Then Return u.FullName.Trim()
        If Not String.IsNullOrWhiteSpace(u.DisplayName) Then Return u.DisplayName.Trim()
        Return If(u.Username, "Student")
    End Function

    Private Shared Function PhotoUrlOf(u As AppUser) As String
        If u IsNot Nothing AndAlso Not String.IsNullOrWhiteSpace(u.PhotoPath) Then Return u.PhotoPath
        Return "~/Content/joshua-profile.png"
    End Function

    Private Shared Function YearShort(yearLevel As String) As String
        If String.IsNullOrWhiteSpace(yearLevel) Then Return "4th"
        If yearLevel.StartsWith("1") Then Return "1st"
        If yearLevel.StartsWith("2") Then Return "2nd"
        If yearLevel.StartsWith("3") Then Return "3rd"
        If yearLevel.StartsWith("4") Then Return "4th"
        Return yearLevel.Trim()
    End Function

    Private Shared Function CourseShort(course As String) As String
        If String.IsNullOrWhiteSpace(course) Then Return "BSIT"
        Dim t = course.Trim()
        Dim sp = t.IndexOf(" "c)
        If sp > 0 Then Return t.Substring(0, sp)
        Return t
    End Function

    Private Sub BindPortfolio(u As AppUser)
        Dim name = DisplayNameOf(u)
        Dim year = If(u.YearLevel, "")
        Dim course = If(u.CourseSection, "")
        Dim yearLabel = If(String.IsNullOrWhiteSpace(year), "4th Year", year.Trim())
        Dim courseLabel = If(String.IsNullOrWhiteSpace(course), "BSIT", course.Trim())

        litFolioName.Text = Server.HtmlEncode(name)
        litFolioKicker.Text = Server.HtmlEncode((yearLabel & " STUDENT - " & courseLabel & " - DATAMEX COLLEGE OF SAINT ADELINE - DEPED VALENZUELA SDO").ToUpperInvariant())
        litFolioBio.Text = Server.HtmlEncode(name & " builds business systems, web apps, and games. Currently a Web Developer Intern at DepEd Valenzuela SDO.")
        litFolioAbout.Text = Server.HtmlEncode(name & " - " & yearLabel & " Undergraduate in Bachelor of Science in Information Technology at Datamex College of Saint Adeline. Currently a Web Developer Intern at DepEd Valenzuela SDO.")
        litFolioEducation.Text = Server.HtmlEncode(yearLabel & " Undergraduate")
        litFolioYearStat.Text = Server.HtmlEncode(YearShort(year))
        litFolioCourseStat.Text = Server.HtmlEncode(CourseShort(course))

        Dim photo = ResolveUrl(PhotoUrlOf(u))
        imgFolioAvatar.ImageUrl = photo
        imgFolioAvatar.AlternateText = name
        imgPhoto.ImageUrl = photo
        imgPhoto.AlternateText = name

        litQdName.Text = Server.HtmlEncode(OrDash(name))
        litQdAge.Text = Server.HtmlEncode(OrDash(u.Age))
        litQdGender.Text = Server.HtmlEncode(OrDash(u.Gender))
        litQdBirthday.Text = Server.HtmlEncode(OrDash(u.Birthday))
        litQdCourse.Text = Server.HtmlEncode(OrDash(u.CourseSection))
        litQdYear.Text = Server.HtmlEncode(OrDash(u.YearLevel))
        litQdStudent.Text = Server.HtmlEncode(OrDash(u.StudentNo))
        litQdContact.Text = Server.HtmlEncode(OrDash(u.ContactNo))
        litQdEmail.Text = Server.HtmlEncode(OrDash(u.Email))
        litQdNationality.Text = Server.HtmlEncode(OrDash(u.Nationality))
        litQdGuardian.Text = Server.HtmlEncode(OrDash(u.GuardianName))
        litQdAddress.Text = Server.HtmlEncode(OrDash(u.Address))
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        litMsg.Text = ""
        If Not (Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing AndAlso Context.User.Identity.IsAuthenticated) Then
            litMsg.Text = "<span class='err'>Sign in from the Login tab to save changes.</span>"
            Return
        End If

        Dim username As String = Context.User.Identity.Name
        Dim existing = UserStore.Find(username)
        If existing Is Nothing Then
            litMsg.Text = "<span class='err'>User not found.</span>"
            Return
        End If

        Dim first = txtFirstName.Text.Trim()
        Dim middle = txtMiddleName.Text.Trim()
        Dim last = txtLastName.Text.Trim()
        Dim fullName = JoinName(first, middle, last)
        Dim ageText = txtAge.Text.Trim()

        If String.IsNullOrWhiteSpace(first) OrElse String.IsNullOrWhiteSpace(last) Then
            litMsg.Text = "<span class='err'>First name and last name are required.</span>"
            Return
        End If
        If ageText.Length > 0 Then
            Dim ageNum As Integer
            If Not Integer.TryParse(ageText, ageNum) OrElse ageNum < 1 OrElse ageNum > 120 Then
                litMsg.Text = "<span class='err'>Enter a valid age (1–120).</span>"
                Return
            End If
        End If

        Dim photoPath As String = If(existing.PhotoPath, "")
        Dim savedPhoto = SaveProfilePhoto(username)
        If savedPhoto = "ERR" Then Return
        If savedPhoto.Length > 0 Then photoPath = savedPhoto

        Dim updated As New AppUser With {
            .Username = username,
            .FirstName = first,
            .MiddleName = middle,
            .LastName = last,
            .FullName = fullName,
            .DisplayName = If(String.IsNullOrWhiteSpace(txtNickname.Text), first, txtNickname.Text.Trim()),
            .Age = ageText,
            .Gender = ddlGender.SelectedValue,
            .Birthday = txtBirthday.Text.Trim(),
            .StudentNo = txtStudentNo.Text.Trim(),
            .CourseSection = txtCourse.Text.Trim(),
            .YearLevel = ddlYearLevel.SelectedValue,
            .ContactNo = txtContact.Text.Trim(),
            .Email = txtEmail.Text.Trim(),
            .Nationality = txtNationality.Text.Trim(),
            .GuardianName = txtGuardian.Text.Trim(),
            .Address = txtAddress.Text.Trim(),
            .PhotoPath = photoPath
        }

        UserStore.UpdateProfile(updated)
        litMsg.Text = "<span class='ok'>Personal information saved. Portfolio and results table updated.</span>"
        BindPortfolio(updated)
        ShowResultsTable(updated)
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        txtFirstName.Text = ""
        txtMiddleName.Text = ""
        txtLastName.Text = ""
        txtNickname.Text = ""
        txtAge.Text = ""
        ddlGender.SelectedIndex = 0
        txtBirthday.Text = ""
        txtStudentNo.Text = ""
        txtCourse.Text = ""
        ddlYearLevel.SelectedIndex = 0
        txtContact.Text = ""
        txtEmail.Text = ""
        txtNationality.Text = ""
        txtGuardian.Text = ""
        txtAddress.Text = ""
        litMsg.Text = ""
        pnlResults.Visible = False
        pnlEmpty.Visible = True
        litResultsTable.Text = ""
    End Sub

    Private Sub ShowResultsTable(u As AppUser)
        Dim rows As New StringBuilder()
        rows.Append("<table class='pi-table'><thead><tr><th>#</th><th>Field</th><th>Value</th></tr></thead><tbody>")
        AppendRow(rows, 1, "First name", u.FirstName)
        AppendRow(rows, 2, "Middle name", u.MiddleName)
        AppendRow(rows, 3, "Last name", u.LastName)
        AppendRow(rows, 4, "Full name", u.FullName)
        AppendRow(rows, 5, "Nickname", u.DisplayName)
        AppendRow(rows, 6, "Age", u.Age)
        AppendRow(rows, 7, "Gender", u.Gender)
        AppendRow(rows, 8, "Birthday", u.Birthday)
        AppendRow(rows, 9, "Student number", u.StudentNo)
        AppendRow(rows, 10, "Course & section", u.CourseSection)
        AppendRow(rows, 11, "Year level", u.YearLevel)
        AppendRow(rows, 12, "Contact number", u.ContactNo)
        AppendRow(rows, 13, "Email", u.Email)
        AppendRow(rows, 14, "Nationality", u.Nationality)
        AppendRow(rows, 15, "Guardian / parent", u.GuardianName)
        AppendRow(rows, 16, "Address", u.Address)
        AppendRow(rows, 17, "Photo", If(String.IsNullOrEmpty(u.PhotoPath), "(none)", "Uploaded"))
        rows.Append("</tbody></table>")

        litResultsTable.Text = rows.ToString()
        pnlResults.Visible = True
        pnlEmpty.Visible = False
    End Sub

    Private Shared Sub AppendRow(sb As StringBuilder, num As Integer, field As String, value As String)
        Dim v = If(String.IsNullOrWhiteSpace(value), "—", System.Web.HttpUtility.HtmlEncode(value))
        sb.Append("<tr><td>").Append(num).Append("</td><td>").Append(System.Web.HttpUtility.HtmlEncode(field)).Append("</td><td>").Append(v).Append("</td></tr>")
    End Sub

    Private Function SaveProfilePhoto(username As String) As String
        If fuPhoto Is Nothing OrElse Not fuPhoto.HasFile Then Return ""

        Dim ext As String = Path.GetExtension(fuPhoto.FileName).ToLowerInvariant()
        Dim allowed As String() = {".jpg", ".jpeg", ".png", ".gif", ".webp"}
        If Array.IndexOf(allowed, ext) < 0 Then
            litMsg.Text = "<span class='err'>Use JPG, PNG, GIF, or WEBP only.</span>"
            Return "ERR"
        End If
        If fuPhoto.PostedFile.ContentLength > 2 * 1024 * 1024 Then
            litMsg.Text = "<span class='err'>Image too large (max 2MB).</span>"
            Return "ERR"
        End If

        Dim uploadDir As String = Server.MapPath("~/Uploads")
        If Not Directory.Exists(uploadDir) Then Directory.CreateDirectory(uploadDir)

        Dim userKey As String = username
        For Each c As Char In Path.GetInvalidFileNameChars()
            userKey = userKey.Replace(c, "_"c)
        Next

        Dim fileName As String = "profile_" & userKey & "_" & DateTime.Now.ToString("yyyyMMddHHmmss") & ext
        fuPhoto.SaveAs(Path.Combine(uploadDir, fileName))
        Return "~/Uploads/" & fileName
    End Function
End Class
