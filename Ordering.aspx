<%@ Page Title="Ordering System" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Ordering.aspx.vb" Inherits="OrderingPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="shop">
    <div class="shop-top">
      <div>
        <p class="shop-kicker">Activity #5</p>
        <h3>Order Online</h3>
      </div>
      <div class="shop-head-links">
        <a class="shop-manage" href="MenuManage.aspx">Manage menu</a>
        <a class="shop-manage" href="http://localhost/phpmyadmin/" target="_blank">phpMyAdmin</a>
      </div>
    </div>

    <div class="shop-grid">
      <section class="shop-menu">
        <div class="shop-cats">
          <asp:Repeater ID="rptCats" runat="server" OnItemCommand="rptCats_ItemCommand">
            <ItemTemplate>
              <asp:LinkButton ID="btnCat" runat="server" CssClass='<%# CatCss(Eval("Name")) %>'
                CommandName="Cat" CommandArgument='<%# Eval("Name") %>'><%# Eval("Name") %></asp:LinkButton>
            </ItemTemplate>
          </asp:Repeater>
        </div>

        <div class="shop-search-row">
          <asp:TextBox ID="txtSearch" runat="server" CssClass="shop-search" placeholder="Search food or drinks..." autocomplete="off" />
        </div>

        <div class="shop-section">
          <asp:Literal ID="litSection" runat="server" Text="All menu" />
        </div>

        <div class="shop-list" id="shopList">
          <asp:Repeater ID="rptMenu" runat="server" OnItemCommand="rptMenu_ItemCommand">
            <ItemTemplate>
              <div class="shop-item" data-search='<%# SearchKey(Eval("Name"), Eval("Category")) %>'>
                <div class="shop-thumb">
                  <%# ImageHtml(Eval("ImagePath"), Eval("Name")) %>
                </div>
                <div class="shop-info">
                  <div class="shop-name"><%# Eval("Name") %></div>
                  <div class="shop-meta">
                    <span class='<%# AvailCss(Eval("CanOrder")) %>'><%# Eval("StatusText") %></span>
                    <span class="shop-dot">·</span>
                    <span><%# Eval("StockText") %></span>
                    <span class="shop-dot">·</span>
                    <span><%# Eval("Sold") %> sold</span>
                  </div>
                </div>
                <div class="shop-price"><%# Eval("PriceText") %></div>
                <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-soft shop-add"
                  CommandName="Add" CommandArgument='<%# Eval("Id") %>'
                  Enabled='<%# Convert.ToBoolean(Eval("CanOrder")) %>' />
              </div>
            </ItemTemplate>
          </asp:Repeater>
          <asp:Panel ID="pnlEmptyMenu" runat="server" Visible="false" CssClass="shop-empty">
            No items found. Add items in Manage menu.
          </asp:Panel>
          <div id="shopNoMatch" class="shop-empty" style="display:none;">No matching items.</div>
        </div>
      </section>

      <script type="text/javascript">
        (function () {
          var input = document.getElementById('<%= txtSearch.ClientID %>');
          var list = document.getElementById('shopList');
          var empty = document.getElementById('shopNoMatch');
          if (!input || !list) return;

          function filterMenu() {
            var q = (input.value || '').toLowerCase().replace(/^\s+|\s+$/g, '');
            var items = list.querySelectorAll('.shop-item');
            var shown = 0;
            for (var i = 0; i < items.length; i++) {
              var key = (items[i].getAttribute('data-search') || '').toLowerCase();
              var ok = !q || key.indexOf(q) !== -1;
              items[i].style.display = ok ? '' : 'none';
              if (ok) shown++;
            }
            if (empty) empty.style.display = (items.length > 0 && shown === 0) ? '' : 'none';
          }

          if (input.addEventListener) {
            input.addEventListener('input', filterMenu, false);
            input.addEventListener('keyup', filterMenu, false);
          } else if (input.attachEvent) {
            input.attachEvent('onkeyup', filterMenu);
          }
          filterMenu();
        })();
      </script>

      <aside class="shop-bag">
        <h4>Your order</h4>

        <div class="shop-bag-list">
          <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
            <ItemTemplate>
              <div class="shop-bag-row">
                <div class="shop-bag-thumb"><%# ImageHtml(Eval("ImagePath"), Eval("Name")) %></div>
                <div class="shop-bag-info">
                  <div class="shop-bag-name"><%# Eval("Name") %></div>
                  <div class="shop-bag-sub"><%# Eval("Category") %></div>
                  <div class="shop-qty">
                    <asp:LinkButton ID="btnDec" runat="server" CssClass="shop-qty-btn" CommandName="Dec" CommandArgument='<%# Eval("Id") %>'>-</asp:LinkButton>
                    <span><%# Eval("Qty") %></span>
                    <asp:LinkButton ID="btnInc" runat="server" CssClass="shop-qty-btn" CommandName="Inc" CommandArgument='<%# Eval("Id") %>'>+</asp:LinkButton>
                    <asp:LinkButton ID="btnRem" runat="server" CssClass="shop-rem" CommandName="Rem" CommandArgument='<%# Eval("Id") %>'>Remove</asp:LinkButton>
                  </div>
                </div>
                <div class="shop-bag-price"><%# Eval("LineTotalText") %></div>
              </div>
            </ItemTemplate>
          </asp:Repeater>
          <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="shop-empty">Your bag is empty.</asp:Panel>
        </div>

        <div class="shop-totals">
          <div><span>Items</span><b><asp:Literal ID="litItems" runat="server" Text="0" /></b></div>
          <div><span>Subtotal</span><b>P<asp:Literal ID="litSub" runat="server" Text="0.00" /></b></div>
          <div class="shop-grand"><span>Total</span><b>P<asp:Literal ID="litTotal" runat="server" Text="0.00" /></b></div>
        </div>

        <div class="shop-field">
          <span class="shop-label">Order type</span>
          <div class="shop-seg">
            <asp:LinkButton ID="btnDine" runat="server" CssClass="shop-seg-btn" OnClick="btnDine_Click">Dine in</asp:LinkButton>
            <asp:LinkButton ID="btnTake" runat="server" CssClass="shop-seg-btn" OnClick="btnTake_Click">Take out</asp:LinkButton>
          </div>
        </div>

        <div class="shop-field">
          <span class="shop-label">Payment</span>
          <div class="shop-pay">Cash only</div>
        </div>

        <asp:Button ID="btnCheckout" runat="server" Text="Place order" CssClass="btn btn-soft shop-checkout" OnClick="btnCheckout_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Clear bag" CssClass="btn btn-ghost shop-clear" OnClick="btnClear_Click" />
        <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
      </aside>
    </div>
  </div>
</asp:Content>
