Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Class MenuManagePage
    Inherits Page

    Private Const PageSize As Integer = 5

    Private Property PageIndex As Integer
        Get
            Dim v = TryCast(ViewState("page"), Object)
            If v Is Nothing Then Return 0
            Return Convert.ToInt32(v)
        End Get
        Set(value As Integer)
            ViewState("page") = value
        End Set
    End Property

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        CType(Master, SiteMaster).SetTitle("Manage Menu")
        MenuStore.EnsureSeed()
        If Not IsPostBack Then
            BindCategories()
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
            Return "<div class=""shop-ph"" title=""" & name & """><span>" & If(name.Length > 0, name.Substring(0, 1).ToUpperInvariant(), "?") & "</span></div>"
        End If
        Return "<img class=""shop-item-img"" src=""" & ResolveUrl(path) & """ alt=""" & name & """ />"
    End Function

    Private Sub BindCategories(Optional selected As String = "")
        Dim keep As String = If(selected, "").Trim()
        If keep.Length = 0 AndAlso ddlCategory.Items.Count > 0 Then
            keep = ddlCategory.SelectedValue
        End If
        ddlCategory.Items.Clear()
        For Each c In MenuStore.AllCategoryOptions()
            ddlCategory.Items.Add(New ListItem(c, c))
        Next
        If ddlCategory.Items.Count = 0 Then
            ddlCategory.Items.Add(New ListItem("Main Tools", "Main Tools"))
        End If
        SetCategory(If(keep.Length > 0, keep, "Main Tools"))
    End Sub

    Private Sub BindList()
        Dim all = MenuStore.LoadAll().OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        Dim totalPages As Integer = Math.Max(1, CInt(Math.Ceiling(all.Count / CDbl(PageSize))))
        If PageIndex < 0 Then PageIndex = 0
        If PageIndex >= totalPages Then PageIndex = totalPages - 1

        Dim pageItems = all.Skip(PageIndex * PageSize).Take(PageSize).ToList()
        rptItems.DataSource = pageItems
        rptItems.DataBind()

        rptPages.DataSource = BuildPageNav(totalPages, PageIndex)
        rptPages.DataBind()
        btnPrev.Enabled = PageIndex > 0
        btnNext.Enabled = PageIndex < totalPages - 1
        If PageIndex <= 0 Then
            btnPrev.CssClass = "shop-page-nav disabled"
        Else
            btnPrev.CssClass = "shop-page-nav"
        End If
        If PageIndex >= totalPages - 1 Then
            btnNext.CssClass = "shop-page-nav disabled"
        Else
            btnNext.CssClass = "shop-page-nav"
        End If
    End Sub

    Private Function BuildPageNav(totalPages As Integer, current As Integer) As List(Of Object)
        Dim nav As New List(Of Object)
        Dim indexes As New List(Of Integer)
        If totalPages <= 7 Then
            For i As Integer = 0 To totalPages - 1
                indexes.Add(i)
            Next
        Else
            indexes.Add(0)
            Dim left As Integer = Math.Max(1, current - 1)
            Dim right As Integer = Math.Min(totalPages - 2, current + 1)
            If left > 1 Then indexes.Add(-1)
            For i As Integer = left To right
                indexes.Add(i)
            Next
            If right < totalPages - 2 Then indexes.Add(-1)
            indexes.Add(totalPages - 1)
        End If

        For Each idx In indexes
            If idx < 0 Then
                nav.Add(New With {.IsPill = False, .IsActive = False, .Index = -1, .Label = "…"})
            Else
                nav.Add(New With {
                    .IsPill = True,
                    .IsActive = (idx = current),
                    .Index = idx,
                    .Label = (idx + 1).ToString()
                })
            End If
        Next
        Return nav
    End Function

    Protected Sub rptPages_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        If e.CommandName <> "Go" Then Return
        Dim idx As Integer
        If Integer.TryParse(Convert.ToString(e.CommandArgument), idx) Then
            PageIndex = idx
            BindList()
        End If
    End Sub

    Private Sub SetCategory(cat As String)
        Dim v As String = If(cat, "").Trim()
        Dim item = ddlCategory.Items.FindByValue(v)
        If item IsNot Nothing Then
            ddlCategory.ClearSelection()
            item.Selected = True
        Else
            ddlCategory.SelectedIndex = 0
        End If
    End Sub

    Private Sub ResetForm()
        hidId.Value = ""
        txtName.Text = ""
        SetCategory("Main Tools")
        txtPrice.Text = "0.00"
        txtStock.Text = "50"
        txtSold.Text = "0"
        chkAvailable.Checked = True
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
        SetCategory(m.Category)
        txtPrice.Text = m.Price.ToString("0.00")
        txtStock.Text = m.Stock.ToString()
        txtSold.Text = m.Sold.ToString()
        chkAvailable.Checked = m.Available
        If m.HasImage Then
            litPreview.Text = "<img class=""mm-img shop-item-img"" src=""" & ResolveUrl(m.ImagePath) & """ alt="""" /><span class=""mm-hint"">Current image</span>"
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

    Protected Sub btnPrev_Click(sender As Object, e As EventArgs)
        PageIndex -= 1
        BindList()
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As EventArgs)
        PageIndex += 1
        BindList()
    End Sub

    Protected Sub btnCancel_Click(sender As Object, e As EventArgs)
        ResetForm()
        litMsg.Text = ""
    End Sub

    Protected Sub btnAddCategory_Click(sender As Object, e As EventArgs)
        Dim err As String = MenuStore.AddCategory(txtNewCategory.Text)
        If err.Length > 0 Then
            litMsg.Text = "<span class='err'>" & Server.HtmlEncode(err) & "</span>"
            Return
        End If
        Dim added As String = txtNewCategory.Text.Trim()
        txtNewCategory.Text = ""
        BindCategories(added)
        litMsg.Text = "<span class='ok'>Category added.</span>"
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim name As String = txtName.Text.Trim()
        Dim cat As String = ddlCategory.SelectedValue
        If name.Length = 0 Then
            litMsg.Text = "<span class='err'>Name is required.</span>"
            Return
        End If
        If Not MenuStore.IsValidCategory(cat) Then
            litMsg.Text = "<span class='err'>Pick a valid tool category.</span>"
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

        ' New upload: auto remove background and save as transparent PNG.
        If fuImage.HasFile Then
            Dim ext As String = Path.GetExtension(fuImage.FileName).ToLower()
            If ext <> ".jpg" AndAlso ext <> ".jpeg" AndAlso ext <> ".png" AndAlso ext <> ".gif" AndAlso ext <> ".webp" Then
                litMsg.Text = "<span class='err'>Image must be png, webp, gif, or jpg.</span>"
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

            Dim fileName As String = item.Id & ".png"
            Dim savePath As String = Path.Combine(uploadDir, fileName)
            Dim ok As Boolean = False
            Try
                Using stream = fuImage.PostedFile.InputStream
                    ok = ImageBg.MakeTransparentPngFromStream(stream, savePath)
                End Using
            Catch
                ok = False
            End Try

            If Not ok Then
                ' Fallback: keep original bytes as PNG if bg strip fails
                Try
                    fuImage.SaveAs(savePath)
                    ok = True
                Catch
                    litMsg.Text = "<span class='err'>Could not process image.</span>"
                    Return
                End Try
            End If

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
