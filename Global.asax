<%@ Application Language="VB" %>
<script runat="server">
    Sub Application_Start(sender As Object, e As EventArgs)
        Try
            Db.EnsureReady()
        Catch
        End Try
    End Sub
</script>
