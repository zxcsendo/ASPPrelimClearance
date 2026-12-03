<%@ Page Title="Ordering System" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Ordering.aspx.vb" Inherits="OrderingPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <asp:UpdatePanel ID="upShop" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
    <ContentTemplate>
      <div class="shop handy">
        <div class="shop-top">
          <div>
            <p class="shop-kicker">Activity #5 · Repair Shop</p>
            <div class="shop-brand-row">
              <img src="<%= ResolveUrl("~/Content/handy-manny-logo.png") %>?v=2" alt="Handy Manny" class="shop-logo" />
            </div>
          </div>
          <div class="shop-head-links">
            <a class="shop-manage" href="MenuManage.aspx">Manage inventory</a>
          </div>
        </div>

        <div class="shop-grid">
          <section class="shop-menu">
            <div class="shop-cats" id="shopCats">
              <span class="shop-cat-thumb" id="shopCatThumb" aria-hidden="true"></span>
              <asp:Repeater ID="rptCats" runat="server">
                <ItemTemplate>
                  <button type="button" class="shop-cat<%# If(Convert.ToString(Eval("Name")) = "All", " active", "") %>"
                    data-cat='<%# Eval("Name") %>'><%# Eval("Name") %></button>
                </ItemTemplate>
              </asp:Repeater>
            </div>

            <div class="shop-search-row">
              <asp:TextBox ID="txtSearch" runat="server" CssClass="shop-search shop-search-solid" placeholder="Search Felipe, wrench, drill..." autocomplete="off" />
            </div>

            <div class="shop-section" id="shopSection">All tools</div>

            <div class="shop-list shop-product-grid" id="shopList">
              <asp:Repeater ID="rptMenu" runat="server" OnItemCommand="rptMenu_ItemCommand">
                <ItemTemplate>
                  <div class="shop-product shop-item"
                    data-cat='<%# Eval("Category") %>'
                    data-search='<%# SearchKey(Eval("Name"), Eval("Category")) %>'>
                    <div class="shop-product-media<%# If(Convert.ToBoolean(Eval("CanOrder")), "", " is-oos") %>">
                      <%# ImageHtml(Eval("ImagePath"), Eval("Name"), Eval("Category")) %>
                      <%# If(Convert.ToBoolean(Eval("CanOrder")), "", "<span class=""shop-oos"">OUT OF STOCK</span>") %>
                    </div>
                    <div class="shop-product-rule" aria-hidden="true"></div>
                    <div class="shop-product-body">
                      <div class="shop-product-cat"><%# Eval("Category") %></div>
                      <div class="shop-product-name"><%# Eval("Name") %></div>
                      <div class="shop-product-price"><%# Eval("PriceText") %></div>
                      <div class="shop-product-stock <%# If(Convert.ToBoolean(Eval("CanOrder")), "ok", "bad") %>">
                        <span class="shop-ico" aria-hidden="true">▢</span>
                        <%# Eval("StockText") %>
                      </div>
                      <div class="shop-product-sold">
                        <span class="shop-ico" aria-hidden="true">▢</span>
                        <%# Eval("Sold") %> sold
                      </div>
                      <asp:LinkButton ID="btnAdd" runat="server" Text="Add to toolbox" CssClass="btn btn-soft shop-add"
                        CommandName="Add" CommandArgument='<%# Eval("Id") %>'
                        CausesValidation="false"
                        Enabled='<%# Convert.ToBoolean(Eval("CanOrder")) %>' />
                    </div>
                  </div>
                </ItemTemplate>
              </asp:Repeater>
              <asp:Panel ID="pnlEmptyMenu" runat="server" Visible="false" CssClass="shop-empty">
                No items found. Add items in Manage inventory.
              </asp:Panel>
              <div id="shopNoMatch" class="shop-empty" style="display:none;">No matching tools.</div>
            </div>

            <div class="shop-pager shop-pager-pills" id="shopPager" aria-label="Pagination">
              <button type="button" class="shop-page-nav" id="btnPrevPage" aria-label="Previous page">‹</button>
              <div class="shop-page-pills" id="shopPagePills"></div>
              <button type="button" class="shop-page-nav" id="btnNextPage" aria-label="Next page">›</button>
            </div>
          </section>

          <aside class="shop-bag shop-invoice">
            <div class="shop-invoice-card">
              <div class="shop-bag-head">
                <h4>Invoice</h4>
                <p>Cash only</p>
              </div>

              <div class="shop-bag-list shop-bag-scroll">
                <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                  <ItemTemplate>
                    <div class="shop-bag-row">
                      <div class="shop-bag-thumb"><%# ImageHtml(Eval("ImagePath"), Eval("Name"), Eval("Category")) %></div>
                      <div class="shop-bag-info">
                        <div class="shop-bag-name"><%# Eval("Name") %></div>
                        <div class="shop-bag-price-line"><%# Eval("LineTotalText") %></div>
                        <div class="shop-qty">
                          <asp:LinkButton ID="btnDec" runat="server" CssClass="shop-qty-btn" CommandName="Dec" CommandArgument='<%# Eval("Id") %>' CausesValidation="false">-</asp:LinkButton>
                          <span><%# Eval("Qty") %></span>
                          <asp:LinkButton ID="btnInc" runat="server" CssClass="shop-qty-btn" CommandName="Inc" CommandArgument='<%# Eval("Id") %>' CausesValidation="false">+</asp:LinkButton>
                          <asp:LinkButton ID="btnRem" runat="server" CssClass="shop-rem" CommandName="Rem" CommandArgument='<%# Eval("Id") %>' CausesValidation="false">Remove</asp:LinkButton>
                        </div>
                      </div>
                    </div>
                  </ItemTemplate>
                </asp:Repeater>
                <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="shop-empty shop-empty-fixed">Your toolbox is empty. Pick a tool!</asp:Panel>
              </div>

              <div class="shop-pay-box">
                <div class="shop-totals">
                  <div><span>Items</span><b><asp:Literal ID="litItems" runat="server" Text="0" /></b></div>
                  <div><span>Sub Total</span><b>P<asp:Literal ID="litSub" runat="server" Text="0.00" /></b></div>
                  <div class="shop-grand"><span>Total Payment</span><b>P<asp:Literal ID="litTotal" runat="server" Text="0.00" /></b></div>
                </div>
                <div class="shop-pay-method">
                  <span class="shop-label">Payment Method</span>
                  <div class="shop-pay">Cash only</div>
                </div>
              </div>

              <asp:Button ID="btnCheckout" runat="server" Text="Buy" CssClass="btn btn-soft shop-checkout"
                OnClick="btnCheckout_Click" CausesValidation="false" />
              <asp:Button ID="btnClear" runat="server" Text="Clear toolbox" CssClass="btn btn-ghost shop-clear" OnClick="btnClear_Click" CausesValidation="false" />
              <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
            </div>
          </aside>
        </div>
      </div>

      <asp:Panel ID="pnlReceipt" runat="server" CssClass="receipt-overlay" Visible="false">
        <div class="receipt-card">
          <div class="receipt-top">
            <h3>Receipt preview</h3>
            <p>Review your toolbox before buying</p>
          </div>
          <div class="receipt-list">
            <asp:Repeater ID="rptReceipt" runat="server">
              <ItemTemplate>
                <div class="receipt-row">
                  <div class="receipt-thumb"><%# ImageHtml(Eval("ImagePath"), Eval("Name"), Eval("Category")) %></div>
                  <div class="receipt-info">
                    <div class="receipt-name"><%# Eval("Name") %></div>
                    <div class="receipt-sub"><%# Eval("Category") %> · x<%# Eval("Qty") %></div>
                  </div>
                  <div class="receipt-price"><%# Eval("LineTotalText") %></div>
                </div>
              </ItemTemplate>
            </asp:Repeater>
          </div>
          <div class="receipt-totals">
            <div><span>Items</span><b><asp:Literal ID="litRcptItems" runat="server" /></b></div>
            <div><span>Sub Total</span><b>P<asp:Literal ID="litRcptSub" runat="server" /></b></div>
            <div class="shop-grand"><span>Total Payment</span><b>P<asp:Literal ID="litRcptTotal" runat="server" /></b></div>
            <div class="receipt-pay">Payment: Cash only</div>
          </div>
          <div class="receipt-actions">
            <asp:Button ID="btnConfirmBuy" runat="server" Text="Confirm Buy" CssClass="btn btn-soft" OnClick="btnConfirmBuy_Click" CausesValidation="false" />
            <asp:Button ID="btnCancelBuy" runat="server" Text="Cancel" CssClass="btn btn-ghost" OnClick="btnCancelBuy_Click" CausesValidation="false" />
          </div>
        </div>
      </asp:Panel>
    </ContentTemplate>
  </asp:UpdatePanel>

  <script type="text/javascript">
    (function () {
      var searchKeep = '';
      var catKeep = 'All';
      var pageKeep = 0;
      var pageSize = 8;

      function moveThumb(catsWrap, thumb, btn) {
        if (!catsWrap || !thumb || !btn) return;
        thumb.style.width = btn.offsetWidth + 'px';
        thumb.style.height = btn.offsetHeight + 'px';
        thumb.style.transform = 'translate(' + btn.offsetLeft + 'px, ' + btn.offsetTop + 'px)';
        thumb.classList.add('ready');
      }

      function initShopUi() {
        var catsWrap = document.getElementById('shopCats');
        var thumb = document.getElementById('shopCatThumb');
        var list = document.getElementById('shopList');
        var empty = document.getElementById('shopNoMatch');
        var section = document.getElementById('shopSection');
        var input = document.querySelector('[id$="txtSearch"]');
        var pills = document.getElementById('shopPagePills');
        var btnPrev = document.getElementById('btnPrevPage');
        var btnNext = document.getElementById('btnNextPage');
        if (!list) return;

        if (input && searchKeep) input.value = searchKeep;

        function matchedItems() {
          var q = (input && input.value ? input.value : '').toLowerCase().replace(/^\s+|\s+$/g, '');
          searchKeep = input ? input.value : '';
          var items = list.querySelectorAll('.shop-item');
          var matched = [];
          for (var i = 0; i < items.length; i++) {
            var key = (items[i].getAttribute('data-search') || '').toLowerCase();
            var cat = (items[i].getAttribute('data-cat') || '');
            var catOk = !catKeep || catKeep === 'All' || cat === catKeep;
            var qOk = !q || key.indexOf(q) !== -1;
            if (catOk && qOk) matched.push(items[i]);
            else items[i].style.display = 'none';
          }
          return matched;
        }

        function pageWindow(total, current) {
          // returns array of page indexes + '…' markers
          if (total <= 7) {
            var all = [];
            for (var i = 0; i < total; i++) all.push(i);
            return all;
          }
          var out = [0];
          var left = Math.max(1, current - 1);
          var right = Math.min(total - 2, current + 1);
          if (left > 1) out.push('…');
          for (var p = left; p <= right; p++) out.push(p);
          if (right < total - 2) out.push('…');
          out.push(total - 1);
          return out;
        }

        function renderPills(totalPages) {
          if (!pills) return;
          pills.innerHTML = '';
          var win = pageWindow(totalPages, pageKeep);
          for (var i = 0; i < win.length; i++) {
            var v = win[i];
            if (v === '…') {
              var dots = document.createElement('span');
              dots.className = 'shop-page-ellipsis';
              dots.textContent = '…';
              pills.appendChild(dots);
              continue;
            }
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'shop-page-pill' + (v === pageKeep ? ' active' : '');
            b.textContent = String(v + 1);
            b.setAttribute('data-page', String(v));
            b.addEventListener('click', function (ev) {
              ev.preventDefault();
              pageKeep = parseInt(ev.currentTarget.getAttribute('data-page'), 10) || 0;
              renderPage();
            });
            pills.appendChild(b);
          }
        }

        function renderPage() {
          var matched = matchedItems();
          var totalPages = Math.max(1, Math.ceil(matched.length / pageSize) || 1);
          if (pageKeep < 0) pageKeep = 0;
          if (pageKeep >= totalPages) pageKeep = totalPages - 1;
          var start = pageKeep * pageSize;
          var end = start + pageSize;
          for (var i = 0; i < matched.length; i++) {
            matched[i].style.display = (i >= start && i < end) ? '' : 'none';
          }
          if (empty) empty.style.display = (list.querySelectorAll('.shop-item').length > 0 && matched.length === 0) ? '' : 'none';
          if (section) section.textContent = (catKeep && catKeep !== 'All') ? catKeep : 'All tools';
          renderPills(totalPages);
          if (btnPrev) btnPrev.disabled = pageKeep <= 0;
          if (btnNext) btnNext.disabled = pageKeep >= totalPages - 1;
        }

        function filterMenu() {
          pageKeep = 0;
          renderPage();
        }

        function setCat(btn) {
          if (!btn || !catsWrap) return;
          catKeep = btn.getAttribute('data-cat') || 'All';
          var buttons = catsWrap.querySelectorAll('.shop-cat');
          for (var i = 0; i < buttons.length; i++) {
            buttons[i].classList.toggle('active', buttons[i] === btn);
          }
          moveThumb(catsWrap, thumb, btn);
          filterMenu();
        }

        if (catsWrap && !catsWrap.getAttribute('data-bound')) {
          catsWrap.setAttribute('data-bound', '1');
          catsWrap.addEventListener('click', function (e) {
            var btn = e.target;
            while (btn && btn !== catsWrap && !(btn.classList && btn.classList.contains('shop-cat'))) {
              btn = btn.parentNode;
            }
            if (!btn || btn === catsWrap) return;
            e.preventDefault();
            setCat(btn);
          });
        }

        if (input && !input.getAttribute('data-bound')) {
          input.setAttribute('data-bound', '1');
          input.addEventListener('input', filterMenu, false);
          input.addEventListener('keyup', filterMenu, false);
        }

        if (btnPrev && !btnPrev.getAttribute('data-bound')) {
          btnPrev.setAttribute('data-bound', '1');
          btnPrev.addEventListener('click', function (e) {
            e.preventDefault();
            pageKeep -= 1;
            renderPage();
          });
        }
        if (btnNext && !btnNext.getAttribute('data-bound')) {
          btnNext.setAttribute('data-bound', '1');
          btnNext.addEventListener('click', function (e) {
            e.preventDefault();
            pageKeep += 1;
            renderPage();
          });
        }

        var startCat = catsWrap && (catsWrap.querySelector('.shop-cat[data-cat="' + catKeep + '"]') || catsWrap.querySelector('.shop-cat.active') || catsWrap.querySelector('.shop-cat'));
        requestAnimationFrame(function () {
          if (startCat) setCat(startCat);
          else renderPage();
        });
      }

      var receiptScrollY = 0;
      function syncReceiptLock() {
        var open = !!document.querySelector('.receipt-overlay');
        var wasOpen = document.body.classList.contains('receipt-open');
        if (open && !wasOpen) {
          receiptScrollY = window.scrollY || window.pageYOffset || 0;
          document.body.style.top = (-receiptScrollY) + 'px';
        }
        document.body.classList.toggle('receipt-open', open);
        document.documentElement.classList.toggle('receipt-open', open);
        if (!open && wasOpen) {
          document.body.style.top = '';
          window.scrollTo(0, receiptScrollY || 0);
        }
      }

      function boot() {
        initShopUi();
        syncReceiptLock();
      }

      if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
        Sys.Application.add_load(boot);
      } else if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', boot);
      } else {
        boot();
      }

      window.addEventListener('resize', function () {
        var catsWrap = document.getElementById('shopCats');
        var thumb = document.getElementById('shopCatThumb');
        if (catsWrap && thumb) {
          var activeCat = catsWrap.querySelector('.shop-cat.active');
          if (activeCat) moveThumb(catsWrap, thumb, activeCat);
        }
      });
    })();
  </script>
</asp:Content>
