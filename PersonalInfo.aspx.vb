Imports System.Web.UI

Partial Class PersonalInfoPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Personal Info")
    End Sub
End Class
