Imports System.IO
Imports System.Web.UI

Partial Class ProfileCardPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Profile Card")
        UserStore.EnsureSeed()

        ' School ID stays fixed from account data
        LoadSchoolId()

        If Not IsPostBack Then
            ResetVoterCard()
        End If
    End Sub

    Private Sub LoadSchoolId()
        Dim userName As String = ""
        If Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing Then
            userName = Context.User.Identity.Name
        End If
        Dim u = UserStore.Find(userName)
        Dim photoUrl As String = ResolveUrl("~/Content/joshua-profile.png")
        Dim displayName As String = "Joshua Trajano"

        If u IsNot Nothing Then
            displayName = If(String.IsNullOrEmpty(u.FullName), u.Username, u.FullName)
            litStudent.Text = If(String.IsNullOrEmpty(u.StudentNo), "—", u.StudentNo)
            Dim course As String = If(u.CourseSection, "")
            If course.ToUpper().StartsWith("BSIT") Then
                litCourse.Text = "BSIT"
            ElseIf course.Length > 0 Then
                litCourse.Text = course
            Else
                litCourse.Text = "BSIT"
            End If
            litAddress.Text = If(String.IsNullOrEmpty(u.Address), "—", u.Address)
            If Not String.IsNullOrEmpty(u.PhotoPath) Then
                photoUrl = ResolveUrl(u.PhotoPath)
            End If
        Else
            litStudent.Text = "1440"
            litCourse.Text = "BSIT"
            litAddress.Text = "5225 Demetillo st. Valenzuela City"
        End If

        litName.Text = displayName
        imgPhoto.ImageUrl = photoUrl
        litEmergency.Text = "Mark Christian Trajano"
        litContact.Text = "09916947479"

        If Not IsPostBack Then
            txtStudentName.Text = displayName
        End If
    End Sub

    Private Sub ResetVoterCard()
        litGenName.Text = "—"
        litGenAge.Text = "—"
        litVoterNo.Text = "—"
        lblStatus.Text = "Generate a profile to fill this card"
        lblStatus.CssClass = "vid-status vid-wait"
        pnlProfile.CssClass = "vid vid-empty"
        imgVoterPhoto.Visible = False
        imgVoterPhoto.ImageUrl = ""
        vidPhotoBlank.Visible = True
        ViewState("VoterPhoto") = Nothing
    End Sub

    Protected Sub btnGenerate_Click(sender As Object, e As EventArgs)
        litMsg.Text = ""
        Dim studentName As String = txtStudentName.Text.Trim()
        Dim age As Integer

        If String.IsNullOrEmpty(studentName) Then
            litMsg.Text = "<span class='err'>Enter student name.</span>"
            ResetVoterCard()
            Return
        End If

        If Not Integer.TryParse(txtAge.Text.Trim(), age) OrElse age < 0 OrElse age > 120 Then
            litMsg.Text = "<span class='err'>Enter a valid age.</span>"
            ResetVoterCard()
            Return
        End If

        Dim voterPhoto As String = SaveVoterPhoto()
        If voterPhoto = "ERR" Then
            Return
        End If
        If String.IsNullOrEmpty(voterPhoto) AndAlso ViewState("VoterPhoto") IsNot Nothing Then
            voterPhoto = ViewState("VoterPhoto").ToString()
        End If

        litGenName.Text = Server.HtmlEncode(studentName)
        litGenAge.Text = age.ToString()
        litVoterNo.Text = "VE-" & DateTime.Now.ToString("yy") & "-" & Math.Abs(studentName.GetHashCode() Mod 10000).ToString("0000")

        If Not String.IsNullOrEmpty(voterPhoto) Then
            ViewState("VoterPhoto") = voterPhoto
            imgVoterPhoto.ImageUrl = ResolveUrl(voterPhoto)
            imgVoterPhoto.Visible = True
            vidPhotoBlank.Visible = False
        Else
            imgVoterPhoto.Visible = False
            imgVoterPhoto.ImageUrl = ""
            vidPhotoBlank.Visible = True
        End If

        If age >= 18 Then
            lblStatus.Text = "Status: Eligible to Vote"
            lblStatus.CssClass = "vid-status vid-ok"
            pnlProfile.CssClass = "vid vid-eligible"
        Else
            lblStatus.Text = "Status: Minor"
            lblStatus.CssClass = "vid-status vid-no"
            pnlProfile.CssClass = "vid vid-minor"
        End If
    End Sub

    ''' <summary>Returns virtual path, empty if no file, or ERR if invalid upload.</summary>
    Private Function SaveVoterPhoto() As String
        If fuVoterPhoto Is Nothing OrElse Not fuVoterPhoto.HasFile Then
            Return ""
        End If

        Dim ext As String = Path.GetExtension(fuVoterPhoto.FileName).ToLowerInvariant()
        Dim allowed As String() = {".jpg", ".jpeg", ".png", ".gif", ".webp"}
        If Array.IndexOf(allowed, ext) < 0 Then
            litMsg.Text = "<span class='err'>Use JPG, PNG, GIF, or WEBP only.</span>"
            Return "ERR"
        End If
        If fuVoterPhoto.PostedFile.ContentLength > 2 * 1024 * 1024 Then
            litMsg.Text = "<span class='err'>Image too large (max 2MB).</span>"
            Return "ERR"
        End If

        Dim uploadDir As String = Server.MapPath("~/Uploads/voters")
        If Not Directory.Exists(uploadDir) Then Directory.CreateDirectory(uploadDir)

        Dim userKey As String = "guest"
        If Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing AndAlso Context.User.Identity.IsAuthenticated Then
            userKey = Context.User.Identity.Name
        End If
        For Each c As Char In Path.GetInvalidFileNameChars()
            userKey = userKey.Replace(c, "_"c)
        Next

        Dim fileName As String = "voter_" & userKey & "_" & DateTime.Now.ToString("yyyyMMddHHmmss") & ext
        Dim savePath As String = Path.Combine(uploadDir, fileName)
        fuVoterPhoto.SaveAs(savePath)
        Return "~/Uploads/voters/" & fileName
    End Function
End Class
