Imports System.Web
Imports System.Web.UI

Partial Class CalcHistoryApiPage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        Response.Clear()
        Response.ContentType = "application/json; charset=utf-8"
        Response.Cache.SetCacheability(HttpCacheability.NoCache)

        Dim principal = HttpContext.Current.User
        If principal Is Nothing OrElse principal.Identity Is Nothing OrElse Not principal.Identity.IsAuthenticated Then
            Response.StatusCode = 401
            Response.Write("{""ok"":false,""error"":""login required""}")
            HttpContext.Current.ApplicationInstance.CompleteRequest()
            Return
        End If

        Dim userName As String = principal.Identity.Name
        Dim action As String = Convert.ToString(Request("action")).ToLower()

        Try
            Select Case action
                Case "list"
                    Response.Write(CalcHistoryStore.ListJson(userName))
                Case "add"
                    Dim expr As String = Convert.ToString(Request.Form("expr"))
                    Dim res As String = Convert.ToString(Request.Form("res"))
                    If String.IsNullOrEmpty(expr) Then expr = Convert.ToString(Request("expr"))
                    If String.IsNullOrEmpty(res) Then res = Convert.ToString(Request("res"))
                    CalcHistoryStore.Add(userName, expr, res)
                    Response.Write("{""ok"":true}")
                Case "clear"
                    CalcHistoryStore.Clear(userName)
                    Response.Write("{""ok"":true}")
                Case Else
                    Response.Write("{""ok"":false,""error"":""unknown action""}")
            End Select
        Catch ex As Exception
            Response.StatusCode = 500
            Response.Write("{""ok"":false,""error"":""" & JsonEscape(ex.Message) & """}")
        End Try

        HttpContext.Current.ApplicationInstance.CompleteRequest()
    End Sub

    Private Shared Function JsonEscape(s As String) As String
        If s Is Nothing Then Return ""
        Return s.Replace("\", "\\").Replace("""", "\""")
    End Function
End Class
