<%@ Page Title="Manage Menu" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="MenuManage.aspx.vb" Inherits="MenuManagePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <asp:UpdatePanel ID="upManage" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
    <ContentTemplate>
      <div class="shop">
        <div class="shop-top">
          <div>
            <p class="shop-kicker">CRUD</p>
            <h3>Manage inventory</h3>
          </div>
          <a class="shop-manage" href="Ordering.aspx">Back to ordering</a>
        </div>

        <div class="mm-layout">
          <div class="mm-form">
            <div class="mm-form-title"><asp:Literal ID="litFormTitle" runat="server" Text="Add item" /></div>
            <asp:HiddenField ID="hidId" runat="server" />

            <label class="mm-label">Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input" />

            <label class="mm-label">Category</label>
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input mm-select" />

            <label class="mm-label">Add category</label>
            <div class="mm-cat-add">
              <asp:TextBox ID="txtNewCategory" runat="server" CssClass="input" placeholder="New category name..." />
              <asp:Button ID="btnAddCategory" runat="server" Text="Add" CssClass="btn btn-ghost" OnClick="btnAddCategory_Click" CausesValidation="false" />
            </div>

            <label class="mm-label">Price</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="input" Text="0.00" />

            <label class="mm-label">Stock</label>
            <asp:TextBox ID="txtStock" runat="server" CssClass="input" Text="50" />

            <label class="mm-label">Sold count</label>
            <asp:TextBox ID="txtSold" runat="server" CssClass="input" Text="0" />

            <label class="mm-check">
              <asp:CheckBox ID="chkAvailable" runat="server" Checked="true" />
              <span>Available for ordering</span>
            </label>

            <label class="mm-label">Item image (optional)</label>
            <asp:FileUpload ID="fuImage" runat="server" CssClass="mm-file" accept=".png,.webp,.gif,.jpg,.jpeg" />
            <div class="mm-preview">
              <asp:Literal ID="litPreview" runat="server" />
            </div>

            <div class="mm-actions">
              <asp:Button ID="btnSave" runat="server" Text="Save item" CssClass="btn btn-soft" OnClick="btnSave_Click" />
              <asp:Button ID="btnCancel" runat="server" Text="Cancel edit" CssClass="btn btn-ghost" OnClick="btnCancel_Click" CausesValidation="false" />
            </div>
            <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
          </div>

          <div class="mm-list-wrap">
            <div class="shop-section">All items</div>
            <div class="shop-list">
              <asp:Repeater ID="rptItems" runat="server" OnItemCommand="rptItems_ItemCommand">
                <ItemTemplate>
                  <div class="shop-item mm-row">
                    <div class="shop-thumb">
                      <%# ImageHtml(Eval("ImagePath"), Eval("Name")) %>
                    </div>
                    <div class="shop-info">
                      <div class="shop-name"><%# Eval("Name") %></div>
                      <div class="shop-meta">
                        <span><%# Eval("Category") %></span>
                        <span class="shop-dot">·</span>
                        <span class='<%# AvailCss(Eval("CanOrder")) %>'><%# Eval("StatusText") %></span>
                        <span class="shop-dot">·</span>
                        <span><%# Eval("StockText") %></span>
                      </div>
                    </div>
                    <div class="shop-price"><%# Eval("PriceText") %></div>
                    <div class="mm-btns">
                      <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-ghost"
                        CommandName="Edit" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" />
                      <asp:Button ID="btnDel" runat="server" Text="Delete" CssClass="btn btn-ghost"
                        CommandName="Delete" CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                        OnClientClick="return confirm('Delete this item?');" />
                    </div>
                  </div>
                </ItemTemplate>
              </asp:Repeater>
            </div>

            <div class="mm-pager shop-pager-pills" aria-label="Pagination">
              <asp:LinkButton ID="btnPrev" runat="server" Text="‹" CssClass="shop-page-nav"
                OnClick="btnPrev_Click" CausesValidation="false" aria-label="Previous page" />
              <div class="shop-page-pills">
                <asp:Repeater ID="rptPages" runat="server" OnItemCommand="rptPages_ItemCommand">
                  <ItemTemplate>
                    <asp:LinkButton ID="btnPage" runat="server"
                      Visible='<%# Convert.ToBoolean(Eval("IsPill")) %>'
                      CssClass='<%# If(Convert.ToBoolean(Eval("IsActive")), "shop-page-pill active", "shop-page-pill") %>'
                      CommandName="Go" CommandArgument='<%# Eval("Index") %>'
                      Text='<%# Eval("Label") %>' CausesValidation="false" />
                    <asp:Label ID="litDots" runat="server" CssClass="shop-page-ellipsis"
                      Visible='<%# Not Convert.ToBoolean(Eval("IsPill")) %>'
                      Text="…" />
                  </ItemTemplate>
                </asp:Repeater>
              </div>
              <asp:LinkButton ID="btnNext" runat="server" Text="›" CssClass="shop-page-nav"
                OnClick="btnNext_Click" CausesValidation="false" aria-label="Next page" />
            </div>
          </div>
        </div>
      </div>
    </ContentTemplate>
    <Triggers>
      <asp:PostBackTrigger ControlID="btnSave" />
    </Triggers>
  </asp:UpdatePanel>
</asp:Content>
