<%@ Page Language="VB" %>
<script runat="server">
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Request.IsAuthenticated Then
            Response.Redirect("~/PersonalInfo.aspx")
        Else
            Response.Redirect("~/Login.aspx")
        End If
    End Sub
</script>
