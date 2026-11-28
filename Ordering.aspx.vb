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

    Private Property ActiveCat As String
        Get
            Dim v = TryCast(ViewState("cat"), String)
            If String.IsNullOrEmpty(v) Then Return "All"
            Return v
        End Get
        Set(value As String)
            ViewState("cat") = value
        End Set
    End Property

    Private Property OrderType As String
        Get
            Dim v = TryCast(Session("orderType"), String)
            If String.IsNullOrEmpty(v) Then Return "Dine In"
            Return v
        End Get
        Set(value As String)
            Session("orderType") = value
        End Set
    End Property

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Ordering System")
        MenuStore.EnsureSeed()
        If Not IsPostBack Then
            BindCats()
            BindMenu()
            BindCart()
            RefreshOptCss()
        Else
            RefreshOptCss()
        End If
    End Sub

    Protected Function CatCss(nameObj As Object) As String
        Dim name As String = Convert.ToString(nameObj)
        If String.Equals(name, ActiveCat, StringComparison.OrdinalIgnoreCase) Then
            Return "shop-cat active"
        End If
        Return "shop-cat"
    End Function

    Protected Function AvailCss(canOrderObj As Object) As String
        If Convert.ToBoolean(canOrderObj) Then Return "shop-status ok"
        Return "shop-status bad"
    End Function

    Protected Function ImageHtml(pathObj As Object, nameObj As Object) As String
        Dim path As String = Convert.ToString(pathObj)
        Dim name As String = Server.HtmlEncode(Convert.ToString(nameObj))
        If String.IsNullOrEmpty(path) Then
            Return "<div class=""shop-ph"" title=""" & name & """></div>"
        End If
        Return "<img src=""" & ResolveUrl(path) & """ alt=""" & name & """ />"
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
        Dim items = MenuStore.LoadAll().AsEnumerable()
        If Not String.Equals(ActiveCat, "All", StringComparison.OrdinalIgnoreCase) Then
            items = items.Where(Function(x) String.Equals(x.Category, ActiveCat, StringComparison.OrdinalIgnoreCase))
        End If

        Dim list = items.OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        rptMenu.DataSource = list
        rptMenu.DataBind()
        pnlEmptyMenu.Visible = (list.Count = 0)
        litSection.Text = If(String.Equals(ActiveCat, "All", StringComparison.OrdinalIgnoreCase), "All menu", ActiveCat)
    End Sub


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

    Private Sub RefreshOptCss()
        btnDine.CssClass = If(OrderType = "Dine In", "shop-seg-btn active", "shop-seg-btn")
        btnTake.CssClass = If(OrderType = "Take Out", "shop-seg-btn active", "shop-seg-btn")
    End Sub

    Protected Sub rptCats_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName <> "Cat" Then Return
        ActiveCat = Convert.ToString(e.CommandArgument)
        BindCats()
        BindMenu()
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

    Protected Sub btnDine_Click(sender As Object, e As EventArgs)
        OrderType = "Dine In"
        RefreshOptCss()
    End Sub

    Protected Sub btnTake_Click(sender As Object, e As EventArgs)
        OrderType = "Take Out"
        RefreshOptCss()
    End Sub

    Protected Sub btnCheckout_Click(sender As Object, e As EventArgs)
        If Cart.Count = 0 Then
            litMsg.Text = "<span class='err'>Your bag is empty.</span>"
            Return
        End If

        For Each c In Cart.ToList()
            Dim menu = MenuStore.GetById(c.Id)
            If menu Is Nothing OrElse c.Qty > menu.Stock Then
                litMsg.Text = "<span class='err'>Stock changed for " & Server.HtmlEncode(c.Name) & ". Update your bag.</span>"
                BindMenu()
                BindCart()
                Return
            End If
        Next

        For Each c In Cart
            If Not MenuStore.ConsumeStock(c.Id, c.Qty) Then
                litMsg.Text = "<span class='err'>Could not complete order. Check stock.</span>"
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
        Dim orderId As Integer = OrderStore.PlaceOrder(userName, OrderType, "Cash", lines)

        Dim total As Decimal = Cart.Sum(Function(x) x.LineTotal)
        Dim msg As String = "Order #" & orderId.ToString() & " saved to database (" & OrderType & " / Cash). Total: P" & total.ToString("0.00")
        Cart = New List(Of CartItem)()
        BindMenu()
        BindCart()
        litMsg.Text = "<span class='ok'>" & Server.HtmlEncode(msg) & "</span>"
    End Sub


    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        Cart = New List(Of CartItem)()
        BindCart()
        litMsg.Text = "<span class='ok'>Bag cleared.</span>"
    End Sub
End Class
