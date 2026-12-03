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
            BindMenu()
            BindCart()
            pnlReceipt.Visible = False
        Else
            BindOrderCats()
        End If
    End Sub

    Private Sub BindOrderCats()
        Dim cats = MenuStore.Categories()
        Dim enc As New List(Of String)
        For Each c In cats
            enc.Add("""" & Convert.ToString(c).Replace("\", "\\").Replace("""", "\""") & """")
        Next
        litOrderCats.Text = String.Join(",", enc)
    End Sub

    Protected Function ImageHtml(pathObj As Object, nameObj As Object) As String
        Dim path As String = Convert.ToString(pathObj)
        Dim name As String = Server.HtmlEncode(Convert.ToString(nameObj))
        If String.IsNullOrEmpty(path) Then
            Return "<div class=""shop-ph"" title=""" & name & """><span>" & If(name.Length > 0, name.Substring(0, 1), "?") & "</span></div>"
        End If
        Return "<img class=""shop-item-img"" src=""" & ResolveUrl(path) & "?v=2"" alt=""" & name & """ />"
    End Function

    Protected Function StyleCode(pathObj As Object) As String
        Dim path As String = Convert.ToString(pathObj)
        If String.IsNullOrEmpty(path) Then Return ""
        Return IO.Path.GetFileNameWithoutExtension(path).ToUpperInvariant()
    End Function

    Protected Function StyleOf(styleObj As Object, pathObj As Object) As String
        Dim style As String = Convert.ToString(styleObj)
        If Not String.IsNullOrEmpty(style) Then Return style.Trim().ToUpperInvariant()
        Return StyleCode(pathObj)
    End Function

    Protected Function PaletteFor(nameObj As Object, Optional pathObj As Object = Nothing) As String
        Dim fromShown As String = ColorTheme.FromShown(Convert.ToString(nameObj))
        If fromShown.Length > 0 Then Return fromShown

        Dim stem As String = IO.Path.GetFileNameWithoutExtension(Convert.ToString(pathObj)).ToLowerInvariant()
        Select Case stem
            Case "fj6151-401" : Return "#9AA8C7|#F0A12A|#F7F7F7"
            Case "fj6151-301" : Return "#1FA8A0|#FF2D95|#111111"
            Case "fj6151-007" : Return "#111111|#F4F4F4|#6B6B6B"
            Case "fj6151-602" : Return "#FF2D6F|#F2EDE4|#B8E0F0"
            Case "fj6151-202" : Return "#C5B4A2|#E89B2D|#FFFFFF"
            Case "fj6151-102" : Return "#F2EBE0|#FF6B3D|#FFFFFF"
            Case "fj6151-008" : Return "#9AA0A6|#3F444A|#A8B4D0"
            Case "fj6151-009" : Return "#E8E0D5|#C9A227|#4A5C3A"
            Case "dr8784-004" : Return "#9AA0A6|#3F444A|#F4F4F4"
            Case "dr8784-003" : Return "#111111|#F2A7C2|#FFFFFF"
            Case "dr8784-100" : Return "#C9B59A|#E8A07A|#F7F1E8"
            Case "dr8784-101" : Return "#F4F4F4|#C0C0C0|#111111"
            Case Else : Return "#222222|#111111|#888888"
        End Select
    End Function

    Private Sub BindMenu()
        Dim list = MenuStore.LoadAll().OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        rptMenu.DataSource = list
        rptMenu.DataBind()
        pnlEmptyMenu.Visible = (list.Count = 0)
        BindOrderCats()
    End Sub

    Private Sub BindCart()
        rptCart.DataSource = Cart
        rptCart.DataBind()
        pnlEmptyCart.Visible = (Cart.Count = 0)
        Dim count As Integer = Cart.Sum(Function(x) x.Qty)
        Dim subtotal As Decimal = Cart.Sum(Function(x) x.LineTotal)
        litItems.Text = count.ToString()
        litTotal.Text = subtotal.ToString("0.00")
        litSubSafe()
    End Sub

    Private Sub litSubSafe()
        ' litSub may be absent in new markup; keep receipt binder independent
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

    Private Function FindCart(lineKey As String) As CartItem
        Return Cart.FirstOrDefault(Function(x) x.LineKey = lineKey)
    End Function

    Protected Sub btnAddBag_Click(sender As Object, e As EventArgs)
        Dim id As String = hfShoeId.Value
        Dim size As String = hfSize.Value.Trim()
        If String.IsNullOrEmpty(id) Then
            litMsg.Text = "<span class='err'>Pick a shoe first.</span>"
            Return
        End If
        If String.IsNullOrEmpty(size) Then
            litMsg.Text = "<span class='err'>Select a size first.</span>"
            Return
        End If

        Dim menu = MenuStore.GetById(id)
        If menu Is Nothing OrElse Not menu.CanOrder Then
            litMsg.Text = "<span class='err'>Shoe is out of stock.</span>"
            BindCart()
            Return
        End If

        Dim key As String = id & "|" & size
        Dim existing = FindCart(key)
        Dim qtyNow As Integer = If(existing Is Nothing, 0, existing.Qty)
        If qtyNow + 1 > menu.Stock Then
            litMsg.Text = "<span class='err'>Not enough stock.</span>"
            BindCart()
            Return
        End If

        If existing Is Nothing Then
            Cart.Add(New CartItem With {
                .Id = menu.Id,
                .Name = menu.Name,
                .Category = menu.Category,
                .Price = menu.Price,
                .Qty = 1,
                .ImagePath = menu.ImagePath,
                .Size = size
            })
        Else
            existing.Qty += 1
        End If

        BindCart()
        litMsg.Text = "<span class='ok'>Added " & Server.HtmlEncode(menu.Name) & " (" & Server.HtmlEncode(size) & ")</span>"
    End Sub

    Protected Sub rptCart_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        Dim key As String = Convert.ToString(e.CommandArgument)
        Dim item = FindCart(key)
        If item Is Nothing Then
            BindCart()
            Return
        End If

        Select Case e.CommandName
            Case "Inc"
                Dim menu = MenuStore.GetById(item.Id)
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
                litMsg.Text = "<span class='err'>Stock changed for " & Server.HtmlEncode(c.Name) & ".</span>"
                pnlReceipt.Visible = False
                BindMenu()
                BindCart()
                Return
            End If
        Next

        For Each c In Cart
            If Not MenuStore.ConsumeStock(c.Id, c.Qty) Then
                litMsg.Text = "<span class='err'>Could not complete order.</span>"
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
                .ItemName = c.DisplayName,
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
        Cart = New List(Of CartItem)()
        pnlReceipt.Visible = False
        BindMenu()
        BindCart()
        litMsg.Text = "<span class='ok'>Order #" & orderId.ToString() & " saved. Total: P" & total.ToString("0.00") & "</span>"
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        Cart = New List(Of CartItem)()
        pnlReceipt.Visible = False
        BindCart()
        litMsg.Text = "<span class='ok'>Bag cleared.</span>"
    End Sub
End Class
