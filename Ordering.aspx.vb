Imports System.Collections.Generic
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Class OrderingPage
    Inherits Page

    Private Property Cart As List(Of CartItem)
        Get
            Dim c = TryCast(Session("cart"), List(Of CartItem))
            If c Is Nothing Then
                c = New List(Of CartItem)()
                Session("cart") = c
            End If
            Return c
        End Get
        Set(value As List(Of CartItem))
            Session("cart") = value
        End Set
    End Property

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Ordering System")
        MenuStore.EnsureSeed()
        If Not IsPostBack Then
            BindCats()
            BindMenu()
            BindCart()
            pnlReceipt.Visible = False
        End If
    End Sub

    Protected Function AvailCss(canOrderObj As Object) As String
        If Convert.ToBoolean(canOrderObj) Then Return "shop-status ok"
        Return "shop-status bad"
    End Function

    Protected Function ImageHtml(pathObj As Object, nameObj As Object, Optional catObj As Object = Nothing) As String
        Dim path As String = Convert.ToString(pathObj)
        Dim rawName As String = Convert.ToString(nameObj)
        Dim name As String = Server.HtmlEncode(rawName)
        Dim cat As String = Server.HtmlEncode(Convert.ToString(catObj)).ToLowerInvariant()
        If String.IsNullOrEmpty(path) Then
            Dim tone As String = "blend"
            If cat.Contains("wrench") OrElse cat.Contains("drill") OrElse cat.Contains("hammer") Then
                tone = "espresso"
            ElseIf cat.Contains("saw") OrElse cat.Contains("vacuum") OrElse cat.Contains("storage") Then
                tone = "matcha"
            End If
            Dim initial As String = If(String.IsNullOrEmpty(rawName), "C", Server.HtmlEncode(rawName.Substring(0, 1).ToUpperInvariant()))
            Return "<div class=""shop-ph shop-ph-" & tone & """ title=""" & name & """><span>" & initial & "</span></div>"
        End If
        Return "<img class=""shop-item-img"" src=""" & ResolveUrl(path) & "?v=5"" alt=""" & name & """ />"
    End Function

    Protected Function SearchKey(nameObj As Object, catObj As Object) As String
        Return (Convert.ToString(nameObj) & " " & Convert.ToString(catObj)).ToLower()
    End Function

    Private Sub BindCats()
        Dim rows As New List(Of CatRow)
        rows.Add(New CatRow With {.Name = "All", .Code = "ALL"})
        For Each c In MenuStore.Categories()
            rows.Add(New CatRow With {.Name = c, .Code = c})
        Next
        rptCats.DataSource = rows
        rptCats.DataBind()
    End Sub

    Private Sub BindMenu()
        ' Bind full roster; client filter + client pagination show 8 at a time.
        Dim list = MenuStore.LoadAll().OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        rptMenu.DataSource = list
        rptMenu.DataBind()
        pnlEmptyMenu.Visible = (list.Count = 0)
    End Sub

    Private Class CatRow
        Public Property Name As String
        Public Property Code As String
    End Class

    Private Sub BindCart()
        rptCart.DataSource = Cart
        rptCart.DataBind()
        pnlEmptyCart.Visible = (Cart.Count = 0)
        Dim count As Integer = Cart.Sum(Function(x) x.Qty)
        Dim subtotal As Decimal = Cart.Sum(Function(x) x.LineTotal)
        litItems.Text = count.ToString()
        litSub.Text = subtotal.ToString("0.00")
        litTotal.Text = subtotal.ToString("0.00")
    End Sub

    Private Sub BindReceipt()
        rptReceipt.DataSource = Cart
        rptReceipt.DataBind()
        Dim count As Integer = Cart.Sum(Function(x) x.Qty)
        Dim subtotal As Decimal = Cart.Sum(Function(x) x.LineTotal)
        litRcptItems.Text = count.ToString()
        litRcptSub.Text = subtotal.ToString("0.00")
        litRcptTotal.Text = subtotal.ToString("0.00")
    End Sub

    Private Function CartQty(id As String) As Integer
        Dim item = Cart.FirstOrDefault(Function(x) x.Id = id)
        If item Is Nothing Then Return 0
        Return item.Qty
    End Function

    Protected Sub rptMenu_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName <> "Add" Then Return
        Dim id As String = Convert.ToString(e.CommandArgument)
        Dim menu = MenuStore.GetById(id)
        If menu Is Nothing OrElse Not menu.CanOrder Then
            litMsg.Text = "<span class='err'>Item is out of stock.</span>"
            BindCart()
            Return
        End If

        If CartQty(id) + 1 > menu.Stock Then
            litMsg.Text = "<span class='err'>Not enough stock for " & Server.HtmlEncode(menu.Name) & ".</span>"
            BindCart()
            Return
        End If

        Dim item = Cart.FirstOrDefault(Function(x) x.Id = id)
        If item Is Nothing Then
            Cart.Add(New CartItem With {
                .Id = menu.Id,
                .Name = menu.Name,
                .Category = menu.Category,
                .Price = menu.Price,
                .Qty = 1,
                .ImagePath = menu.ImagePath
            })
        Else
            item.Qty += 1
        End If

        BindCart()
        litMsg.Text = "<span class='ok'>Added " & Server.HtmlEncode(menu.Name) & "</span>"
    End Sub

    Protected Sub rptCart_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        Dim id As String = Convert.ToString(e.CommandArgument)
        Dim item = Cart.FirstOrDefault(Function(x) x.Id = id)
        If item Is Nothing Then
            BindCart()
            Return
        End If

        Select Case e.CommandName
            Case "Inc"
                Dim menu = MenuStore.GetById(id)
                If menu Is Nothing OrElse item.Qty + 1 > menu.Stock Then
                    litMsg.Text = "<span class='err'>Not enough stock.</span>"
                Else
                    item.Qty += 1
                End If
            Case "Dec"
                item.Qty -= 1
                If item.Qty <= 0 Then Cart.Remove(item)
            Case "Rem"
                Cart.Remove(item)
        End Select

        BindCart()
    End Sub

    Protected Sub btnCheckout_Click(sender As Object, e As EventArgs)
        If Cart.Count = 0 Then
            litMsg.Text = "<span class='err'>Your bag is empty.</span>"
            Return
        End If
        BindReceipt()
        pnlReceipt.Visible = True
        litMsg.Text = ""
    End Sub

    Protected Sub btnCancelBuy_Click(sender As Object, e As EventArgs)
        pnlReceipt.Visible = False
    End Sub

    Protected Sub btnConfirmBuy_Click(sender As Object, e As EventArgs)
        If Cart.Count = 0 Then
            pnlReceipt.Visible = False
            litMsg.Text = "<span class='err'>Your bag is empty.</span>"
            Return
        End If

        For Each c In Cart.ToList()
            Dim menu = MenuStore.GetById(c.Id)
            If menu Is Nothing OrElse c.Qty > menu.Stock Then
                litMsg.Text = "<span class='err'>Stock changed for " & Server.HtmlEncode(c.Name) & ". Update your bag.</span>"
                pnlReceipt.Visible = False
                BindMenu()
                BindCart()
                Return
            End If
        Next

        For Each c In Cart
            If Not MenuStore.ConsumeStock(c.Id, c.Qty) Then
                litMsg.Text = "<span class='err'>Could not complete order. Check stock.</span>"
                pnlReceipt.Visible = False
                BindMenu()
                BindCart()
                Return
            End If
        Next

        Dim lines As New List(Of OrderLine)
        For Each c In Cart
            lines.Add(New OrderLine With {
                .MenuItemId = c.Id,
                .ItemName = c.Name,
                .UnitPrice = c.Price,
                .Qty = c.Qty
            })
        Next

        Dim userName As String = ""
        If Context IsNot Nothing AndAlso Context.User IsNot Nothing AndAlso Context.User.Identity IsNot Nothing Then
            userName = Context.User.Identity.Name
        End If
        Dim orderId As Integer = OrderStore.PlaceOrder(userName, "Counter", "Cash", lines)

        Dim total As Decimal = Cart.Sum(Function(x) x.LineTotal)
        Dim msg As String = "Order #" & orderId.ToString() & " saved (Cash). Total: P" & total.ToString("0.00")
        Cart = New List(Of CartItem)()
        pnlReceipt.Visible = False
        BindMenu()
        BindCart()
        litMsg.Text = "<span class='ok'>" & Server.HtmlEncode(msg) & "</span>"
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        Cart = New List(Of CartItem)()
        pnlReceipt.Visible = False
        BindCart()
        litMsg.Text = "<span class='ok'>Toolbox cleared.</span>"
    End Sub
End Class
