Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Partial Class MenuManagePage
    Inherits Page

    Private Const PageSize As Integer = 5

    Private Shared ReadOnly AllSizeOptions As String() = {
        "M 6 / W 7.5", "M 6.5 / W 8", "M 7 / W 8.5", "M 7.5 / W 9",
        "M 8 / W 9.5", "M 8.5 / W 10", "M 9 / W 10.5", "M 9.5 / W 11",
        "M 10 / W 11.5", "M 10.5 / W 12", "M 11 / W 12.5", "M 11.5 / W 13",
        "M 12 / W 13.5", "M 12.5 / W 14", "M 13 / W 14.5"
    }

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
        CType(Master, SiteMaster).SetTitle("Manage Shoes")
        MenuStore.EnsureSeed()
        If Not IsPostBack Then
            BindSizeOptions(Nothing)
            BindCategories()
            BindCatTabs()
            BindList()
            ResetForm()
        End If
    End Sub

    Private Sub BindSizeOptions(selectedCsv As String)
        Dim raw As String = If(selectedCsv, "").Trim()
        If raw.Length = 0 Then
            hidSizes.Value = String.Join(",", AllSizeOptions)
        Else
            Dim selected As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
            For Each part In raw.Split(","c)
                Dim t = part.Trim()
                If t.Length > 0 Then selected.Add(t)
            Next
            Dim parts As New List(Of String)
            For Each s In AllSizeOptions
                If selected.Contains(s) Then parts.Add(s)
            Next
            If parts.Count = 0 Then
                hidSizes.Value = String.Join(",", AllSizeOptions)
            Else
                hidSizes.Value = String.Join(",", parts)
            End If
        End If
    End Sub

    Private Function SelectedSizesCsv() As String
        Dim raw As String = If(hidSizes.Value, "").Trim()
        If raw.Length = 0 Then Return ""
        Dim selected As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
        For Each part In raw.Split(","c)
            Dim t = part.Trim()
            If t.Length > 0 Then selected.Add(t)
        Next
        Dim parts As New List(Of String)
        For Each s In AllSizeOptions
            If selected.Contains(s) Then parts.Add(s)
        Next
        Return String.Join(",", parts)
    End Function

    Private Sub BindCatTabs()
        Dim sb As New System.Text.StringBuilder()
        sb.Append("<option value="""">All categories</option>")
        For Each c In MenuStore.Categories()
            Dim enc As String = Server.HtmlEncode(c)
            sb.Append("<option value=""")
            sb.Append(enc)
            sb.Append(""">")
            sb.Append(enc)
            sb.Append("</option>")
        Next
        litCatTabs.Text = sb.ToString()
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
        Return "<img class=""shop-item-img"" src=""" & ResolveUrl(path) & "?v=4"" alt=""" & name & """ />"
    End Function

    Private Sub BindCategories(Optional selected As String = Nothing)
        Dim keep As String = If(selected, "").Trim()
        ddlCategory.Items.Clear()
        ddlCategory.Items.Add(New ListItem("Select category...", ""))
        For Each c In MenuStore.AllCategoryOptions()
            ddlCategory.Items.Add(New ListItem(c, c))
        Next
        If keep.Length > 0 Then
            SetCategory(keep)
        Else
            ddlCategory.ClearSelection()
            ddlCategory.SelectedIndex = 0
        End If
    End Sub

    Private Sub BindList()
        Dim all = MenuStore.LoadAll().OrderBy(Function(x) x.Category).ThenBy(Function(x) x.Name).ToList()
        PageIndex = 0
        rptItems.DataSource = all
        rptItems.DataBind()
        rptPages.DataSource = New List(Of Object)()
        rptPages.DataBind()
        btnPrev.CssClass = "shop-page-nav disabled"
        btnNext.CssClass = "shop-page-nav disabled"
        btnPrev.Enabled = False
        btnNext.Enabled = False
        BindCatTabs()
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
        ddlCategory.ClearSelection()
        Dim item = ddlCategory.Items.FindByValue(v)
        If item IsNot Nothing Then
            item.Selected = True
        ElseIf ddlCategory.Items.Count > 0 Then
            ddlCategory.SelectedIndex = 0
        End If
    End Sub

    Private Sub ResetForm()
        hidId.Value = ""
        txtShown.Text = ""
        txtStyle.Text = ""
        txtNewCategory.Text = ""
        BindCategories("")
        txtPrice.Text = "0.00"
        txtStock.Text = "50"
        BindSizeOptions(Nothing)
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
        txtShown.Text = m.Name
        txtStyle.Text = m.Style
        SetCategory(m.Category)
        txtPrice.Text = m.Price.ToString("0.00")
        txtStock.Text = m.Stock.ToString()
        BindSizeOptions(m.Sizes)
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
            upForm.Update()
            Return
        End If
        If e.CommandName = "Delete" Then
            MenuStore.Delete(id)
            If hidId.Value = id Then
                ResetForm()
                upForm.Update()
            End If
            BindList()
            litMsg.Text = "<span class='ok'>Item deleted.</span>"
            upForm.Update()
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
        BindCatTabs()
        litMsg.Text = "<span class='ok'>Category added. It now appears in Manage and Ordering.</span>"
        upList.Update()
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim shown As String = txtShown.Text.Trim()
        Dim style As String = txtStyle.Text.Trim().ToUpperInvariant()
        Dim cat As String = If(ddlCategory.SelectedValue, "").Trim()
        Dim newCat As String = txtNewCategory.Text.Trim()

        If shown.Length = 0 Then
            litMsg.Text = "<span class='err'>Shown is required.</span>"
            Return
        End If
        If style.Length = 0 Then
            litMsg.Text = "<span class='err'>Style is required.</span>"
            Return
        End If

        ' Category dropdown not required when adding via "Add category" text.
        If cat.Length = 0 AndAlso newCat.Length > 0 Then
            Dim addErr As String = MenuStore.AddCategory(newCat)
            If addErr.Length > 0 AndAlso addErr <> "Category already exists." Then
                litMsg.Text = "<span class='err'>" & Server.HtmlEncode(addErr) & "</span>"
                Return
            End If
            cat = newCat
            txtNewCategory.Text = ""
        End If
        If cat.Length = 0 Then
            litMsg.Text = "<span class='err'>Pick a category or type a new one under Add category.</span>"
            Return
        End If
        If Not MenuStore.IsValidCategory(cat) Then
            litMsg.Text = "<span class='err'>Pick a valid category.</span>"
            Return
        End If

        Dim price As Decimal = 0
        If Not Decimal.TryParse(txtPrice.Text.Trim(), price) Then
            litMsg.Text = "<span class='err'>Enter a valid price.</span>"
            Return
        End If
        If price < 0 Then
            litMsg.Text = "<span class='err'>Price cannot be negative.</span>"
            Return
        End If

        Dim stock As Integer = 0
        If Not Integer.TryParse(txtStock.Text.Trim(), stock) OrElse stock < 0 Then
            litMsg.Text = "<span class='err'>Enter a valid stock count.</span>"
            Return
        End If

        Dim sizesCsv As String = SelectedSizesCsv()
        If sizesCsv.Length = 0 Then
            litMsg.Text = "<span class='err'>Select at least one size.</span>"
            Return
        End If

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

        If Not fuImage.HasFile AndAlso String.IsNullOrEmpty(item.ImagePath) Then
            litMsg.Text = "<span class='err'>Item image is required.</span>"
            Return
        End If

        item.Name = shown
        item.Style = style
        item.Category = cat
        item.Price = price
        item.Stock = stock
        item.Sizes = sizesCsv
        item.Available = stock > 0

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

            If Not String.IsNullOrEmpty(item.ImagePath) AndAlso item.ImagePath.IndexOf("/Uploads/", StringComparison.OrdinalIgnoreCase) >= 0 Then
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
        BindCategories()
        BindList()
        upList.Update()
    End Sub
End Class
