Imports System.Web.UI

Partial Class ProfileCardPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Profile Card")
        UserStore.EnsureSeed()
        LoadSchoolId()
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
            txtStudentNo.Text = If(u IsNot Nothing AndAlso Not String.IsNullOrEmpty(u.StudentNo), u.StudentNo, "1440")
            txtSchool.Text = "Datamex College of Saint Adeline"
        End If
    End Sub
End Class
