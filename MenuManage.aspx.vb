Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Class MenuManagePage
    Inherits Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Manage Menu")
        MenuStore.EnsureSeed()
        If Not IsPostBack Then
            BindList()
            ResetForm()
        End If
    End Sub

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

    Private Sub BindList()
        rptItems.DataSource = MenuStore.LoadAll().OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        rptItems.DataBind()
    End Sub

    Private Sub ResetForm()
        hidId.Value = ""
        txtName.Text = ""
        txtCategory.Text = ""
        txtPrice.Text = "0.00"
        txtStock.Text = "50"
        txtSold.Text = "0"
        chkAvailable.Checked = True
        chkClearImage.Checked = False
        litPreview.Text = "<div class=""shop-ph""></div><span class=""mm-hint"">No image yet</span>"
        litFormTitle.Text = "Add item"
        btnCancel.Visible = False
    End Sub

    Private Sub LoadEdit(id As String)
        Dim m = MenuStore.GetById(id)
        If m Is Nothing Then
            litMsg.Text = "<span class='err'>Item not found.</span>"
            Return
        End If
        hidId.Value = m.Id
        txtName.Text = m.Name
        txtCategory.Text = m.Category
        txtPrice.Text = m.Price.ToString("0.00")
        txtStock.Text = m.Stock.ToString()
        txtSold.Text = m.Sold.ToString()
        chkAvailable.Checked = m.Available
        chkClearImage.Checked = False
        If m.HasImage Then
            litPreview.Text = "<img class=""mm-img"" src=""" & ResolveUrl(m.ImagePath) & """ alt="""" /><span class=""mm-hint"">Current image</span>"
        Else
            litPreview.Text = "<div class=""shop-ph""></div><span class=""mm-hint"">No image yet</span>"
        End If
        litFormTitle.Text = "Edit item"
        btnCancel.Visible = True
    End Sub

    Protected Sub rptItems_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        Dim id As String = Convert.ToString(e.CommandArgument)
        If e.CommandName = "Edit" Then
            LoadEdit(id)
            Return
        End If
        If e.CommandName = "Delete" Then
            MenuStore.Delete(id)
            If hidId.Value = id Then ResetForm()
            BindList()
            litMsg.Text = "<span class='ok'>Item deleted.</span>"
        End If
    End Sub

    Protected Sub btnCancel_Click(sender As Object, e As EventArgs)
        ResetForm()
        litMsg.Text = ""
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim name As String = txtName.Text.Trim()
        Dim cat As String = txtCategory.Text.Trim()
        If name.Length = 0 OrElse cat.Length = 0 Then
            litMsg.Text = "<span class='err'>Name and category are required.</span>"
            Return
        End If

        Dim price As Decimal = 0
        If Not Decimal.TryParse(txtPrice.Text.Trim(), price) OrElse price < 0 Then
            litMsg.Text = "<span class='err'>Enter a valid price.</span>"
            Return
        End If

        Dim stock As Integer = 0
        If Not Integer.TryParse(txtStock.Text.Trim(), stock) OrElse stock < 0 Then
            litMsg.Text = "<span class='err'>Enter a valid stock count.</span>"
            Return
        End If

        Dim sold As Integer = 0
        Integer.TryParse(txtSold.Text.Trim(), sold)
        If sold < 0 Then sold = 0

        Dim isEdit As Boolean = Not String.IsNullOrEmpty(hidId.Value)
        Dim item As MenuItem
        If isEdit Then
            item = MenuStore.GetById(hidId.Value)
            If item Is Nothing Then
                litMsg.Text = "<span class='err'>Item not found.</span>"
                Return
            End If
        Else
            item = New MenuItem With {.Id = Guid.NewGuid().ToString("N"), .ImagePath = "", .Sold = 0}
        End If

        item.Name = name
        item.Category = cat
        item.Price = price
        item.Stock = stock
        item.Sold = sold
        item.Available = chkAvailable.Checked AndAlso stock > 0

        If chkClearImage.Checked AndAlso Not String.IsNullOrEmpty(item.ImagePath) Then
            Try
                Dim oldPhys = Server.MapPath(item.ImagePath)
                If File.Exists(oldPhys) Then File.Delete(oldPhys)
            Catch
            End Try
            item.ImagePath = ""
        End If

        If fuImage.HasFile Then
            Dim ext As String = Path.GetExtension(fuImage.FileName).ToLower()
            If ext <> ".jpg" AndAlso ext <> ".jpeg" AndAlso ext <> ".png" AndAlso ext <> ".gif" AndAlso ext <> ".webp" Then
                litMsg.Text = "<span class='err'>Image must be jpg, png, gif, or webp.</span>"
                Return
            End If
            If fuImage.PostedFile.ContentLength > 2 * 1024 * 1024 Then
                litMsg.Text = "<span class='err'>Image too large (max 2MB).</span>"
                Return
            End If

            Dim uploadDir As String = Server.MapPath("~/Uploads/menu")
            If Not Directory.Exists(uploadDir) Then Directory.CreateDirectory(uploadDir)

            If Not String.IsNullOrEmpty(item.ImagePath) Then
                Try
                    Dim oldPhys = Server.MapPath(item.ImagePath)
                    If File.Exists(oldPhys) Then File.Delete(oldPhys)
                Catch
                End Try
            End If

            Dim fileName As String = item.Id & ext
            Dim savePath As String = Path.Combine(uploadDir, fileName)
            fuImage.SaveAs(savePath)
            item.ImagePath = "~/Uploads/menu/" & fileName
        End If

        If isEdit Then
            MenuStore.Update(item)
            litMsg.Text = "<span class='ok'>Item updated.</span>"
        Else
            MenuStore.Add(item)
            litMsg.Text = "<span class='ok'>Item added.</span>"
        End If

        ResetForm()
        BindList()
    End Sub
End Class
