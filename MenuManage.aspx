<%@ Page Title="Manage Shoes" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="MenuManage.aspx.vb" Inherits="MenuManagePage" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
  <link href="<%= ResolveUrl("~/Content/shoes.css") %>?v=lb31" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="shop mm-page lb-mm">
    <div class="shop-top">
      <div>
        <p class="shop-kicker">LeBron TR 1 · Inventory</p>
        <h3>Manage shoes</h3>
      </div>
      <a class="shop-manage" href="Ordering.aspx">Back to store</a>
    </div>

    <div class="mm-layout">
      <asp:UpdatePanel ID="upForm" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
        <ContentTemplate>
          <div class="mm-form">
            <div class="mm-form-title"><asp:Literal ID="litFormTitle" runat="server" Text="Add item" /></div>
            <asp:HiddenField ID="hidId" runat="server" />

            <label class="mm-label">Shown</label>
            <asp:TextBox ID="txtShown" runat="server" CssClass="input" placeholder="e.g. White/Black/Metallic Silver" />

            <label class="mm-label">Style</label>
            <asp:TextBox ID="txtStyle" runat="server" CssClass="input" placeholder="e.g. DR8784-101" />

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

            <label class="mm-label">Size</label>
            <div class="mm-size-dd" id="mmSizeDd">
              <button type="button" class="input mm-select mm-size-toggle" id="mmSizeToggle" aria-expanded="false" aria-haspopup="listbox">
                <span id="mmSizeSummary">Select sizes...</span>
              </button>
              <div class="mm-size-menu" id="mmSizeMenu" hidden>
                <label class="mm-size-opt mm-size-all">
                  <input type="checkbox" id="mmSizeAll" />
                  <span>All sizes</span>
                </label>
                <div class="mm-size-opts" id="mmSizeOpts"></div>
              </div>
            </div>
            <asp:HiddenField ID="hidSizes" runat="server" />

            <label class="mm-label">Item image</label>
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
        </ContentTemplate>
        <Triggers>
          <asp:PostBackTrigger ControlID="btnSave" />
        </Triggers>
      </asp:UpdatePanel>

      <div class="mm-list-wrap" id="mmListWrap">
        <div class="mm-list-head">
          <div class="shop-section">All items</div>
        </div>

        <asp:UpdatePanel ID="upList" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
          <ContentTemplate>
            <div class="mm-tools" id="mmTools">
              <input type="search" id="mmSearchLive" class="input mm-search" placeholder="Search..." autocomplete="off" />
              <select id="mmCatFilter" class="input mm-select mm-cat-filter" aria-label="Filter category">
                <asp:Literal ID="litCatTabs" runat="server" />
              </select>
              <div class="mm-view-tabs" id="mmViewTabs" role="tablist" aria-label="Item layout">
                <span class="mm-view-thumb" id="mmViewThumb" aria-hidden="true"></span>
                <button type="button" class="mm-view-tab active" data-view="list" role="tab" aria-selected="true">
                  <svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"><path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/></svg>
                  List
                </button>
                <button type="button" class="mm-view-tab" data-view="grid" role="tab" aria-selected="false">
                  <svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>
                  Grid
                </button>
              </div>
            </div>
            <div class="shop-list mm-items mm-view-list" id="mmItemList">
              <asp:Repeater ID="rptItems" runat="server" OnItemCommand="rptItems_ItemCommand">
                <ItemTemplate>
                  <div class="shop-item mm-row"
                    data-cat='<%# Server.HtmlEncode(Convert.ToString(Eval("Category"))) %>'
                    data-name='<%# Server.HtmlEncode(Convert.ToString(Eval("Name")).ToLowerInvariant()) %>'
                    data-path='<%# Server.HtmlEncode(Convert.ToString(Eval("ImagePath")).ToLowerInvariant()) %>'>
                    <div class="shop-thumb">
                      <%# ImageHtml(Eval("ImagePath"), Eval("Name")) %>
                    </div>
                    <div class="shop-info">
                      <div class="shop-name"><%# Eval("Name") %></div>
                      <div class="shop-meta">
                        <span class="mm-cat-pill"><%# Eval("Category") %></span>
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
                      <asp:Button ID="btnDel" runat="server" Text="Delete" CssClass="btn btn-ghost mm-del-btn"
                        CommandName="Delete" CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                        OnClientClick="return window.mmAskDelete(this);" />
                    </div>
                  </div>
                </ItemTemplate>
              </asp:Repeater>
            </div>

            <div class="mm-pager shop-pager-pills" id="mmLivePager" aria-label="Pagination">
              <button type="button" class="shop-page-nav" id="mmLivePrev" aria-label="Previous page">‹</button>
              <div class="shop-page-pills" id="mmLivePills"></div>
              <button type="button" class="shop-page-nav" id="mmLiveNext" aria-label="Next page">›</button>
              <asp:LinkButton ID="btnPrev" runat="server" Text="‹" CssClass="shop-page-nav" style="display:none"
                OnClick="btnPrev_Click" CausesValidation="false" />
              <asp:Repeater ID="rptPages" runat="server" OnItemCommand="rptPages_ItemCommand" Visible="false">
                <ItemTemplate></ItemTemplate>
              </asp:Repeater>
              <asp:LinkButton ID="btnNext" runat="server" Text="›" CssClass="shop-page-nav" style="display:none"
                OnClick="btnNext_Click" CausesValidation="false" />
            </div>
          </ContentTemplate>
        </asp:UpdatePanel>
      </div>
    </div>
  </div>

  <div class="mm-confirm" id="mmConfirm" hidden>
    <div class="mm-confirm-card" role="dialog" aria-modal="true" aria-labelledby="mmConfirmTitle">
      <div class="mm-confirm-kicker">Manage inventory</div>
      <h3 id="mmConfirmTitle">Delete this item?</h3>
      <p>This removes the shoe from inventory. You can’t undo this.</p>
      <div class="mm-confirm-actions">
        <button type="button" class="btn btn-ghost" id="mmConfirmCancel">Cancel</button>
        <button type="button" class="btn btn-soft" id="mmConfirmOk">Delete</button>
      </div>
    </div>
  </div>

  <script type="text/javascript">
    (function () {
      var pendingDeleteBtn = null;
      window.mmAskDelete = function (btn) {
        if (!btn) return false;
        if (btn.getAttribute('data-mm-ok') === '1') {
          btn.removeAttribute('data-mm-ok');
          return true;
        }
        pendingDeleteBtn = btn;
        var box = document.getElementById('mmConfirm');
        if (box) box.hidden = false;
        document.body.classList.add('mm-confirm-open');
        return false;
      };
      function closeMmConfirm() {
        var box = document.getElementById('mmConfirm');
        if (box) box.hidden = true;
        document.body.classList.remove('mm-confirm-open');
        pendingDeleteBtn = null;
      }
      function confirmMmDelete() {
        var btn = pendingDeleteBtn;
        closeMmConfirm();
        if (!btn) return;
        btn.setAttribute('data-mm-ok', '1');
        btn.click();
      }
      document.addEventListener('click', function (e) {
        if (e.target && e.target.id === 'mmConfirmCancel') closeMmConfirm();
        if (e.target && e.target.id === 'mmConfirmOk') confirmMmDelete();
        if (e.target && e.target.id === 'mmConfirm') closeMmConfirm();
      });
      document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') closeMmConfirm();
      });

      var currentView = 'list';
      try { currentView = localStorage.getItem('mmView') || 'list'; } catch (e) {}

      var ALL_SIZES = [
        'M 6 / W 7.5', 'M 6.5 / W 8', 'M 7 / W 8.5', 'M 7.5 / W 9',
        'M 8 / W 9.5', 'M 8.5 / W 10', 'M 9 / W 10.5', 'M 9.5 / W 11',
        'M 10 / W 11.5', 'M 10.5 / W 12', 'M 11 / W 12.5', 'M 11.5 / W 13',
        'M 12 / W 13.5', 'M 12.5 / W 14', 'M 13 / W 14.5'
      ];
      var sizeHidId = '<%= hidSizes.ClientID %>';

      function sizeHid() { return document.getElementById(sizeHidId); }

      function selectedSizeList() {
        var hid = sizeHid();
        var raw = ((hid && hid.value) || '').trim();
        if (!raw) return ALL_SIZES.slice();
        var set = {};
        raw.split(',').forEach(function (p) {
          var t = p.replace(/^\s+|\s+$/g, '');
          if (t) set[t] = true;
        });
        return ALL_SIZES.filter(function (s) { return set[s]; });
      }

      function syncSizeSummary(selected) {
        var summary = document.getElementById('mmSizeSummary');
        if (!summary) return;
        if (!selected.length) summary.textContent = 'Select sizes...';
        else if (selected.length === ALL_SIZES.length) summary.textContent = 'All sizes';
        else if (selected.length <= 2) summary.textContent = selected.join(', ');
        else summary.textContent = selected.length + ' sizes selected';
      }

      function writeSizes(selected) {
        var hid = sizeHid();
        if (hid) hid.value = selected.join(',');
        syncSizeSummary(selected);
        var all = document.getElementById('mmSizeAll');
        if (all) all.checked = selected.length === ALL_SIZES.length;
        var opts = document.querySelectorAll('#mmSizeOpts input[type="checkbox"]');
        Array.prototype.forEach.call(opts, function (cb) {
          cb.checked = selected.indexOf(cb.value) >= 0;
        });
      }

      function bindSizeDropdown() {
        var dd = document.getElementById('mmSizeDd');
        var toggle = document.getElementById('mmSizeToggle');
        var menu = document.getElementById('mmSizeMenu');
        var opts = document.getElementById('mmSizeOpts');
        var all = document.getElementById('mmSizeAll');
        if (!dd || !toggle || !menu || !opts) return;

        if (!opts.getAttribute('data-built')) {
          opts.innerHTML = '';
          ALL_SIZES.forEach(function (s) {
            var lab = document.createElement('label');
            lab.className = 'mm-size-opt';
            var cb = document.createElement('input');
            cb.type = 'checkbox';
            cb.value = s;
            lab.appendChild(cb);
            var span = document.createElement('span');
            span.textContent = s;
            lab.appendChild(span);
            opts.appendChild(lab);
          });
          opts.setAttribute('data-built', '1');
        }

        writeSizes(selectedSizeList());

        function closeMenu() {
          menu.hidden = true;
          toggle.setAttribute('aria-expanded', 'false');
        }

        function openMenu() {
          menu.hidden = false;
          toggle.setAttribute('aria-expanded', 'true');
        }

        toggle.onclick = function (e) {
          e.preventDefault();
          if (menu.hidden) openMenu();
          else closeMenu();
        };

        if (all) {
          all.onchange = function () {
            writeSizes(all.checked ? ALL_SIZES.slice() : []);
          };
        }

        Array.prototype.forEach.call(opts.querySelectorAll('input[type="checkbox"]'), function (cb) {
          cb.onchange = function () {
            var picked = [];
            Array.prototype.forEach.call(opts.querySelectorAll('input[type="checkbox"]'), function (x) {
              if (x.checked) picked.push(x.value);
            });
            writeSizes(picked);
          };
        });

        if (!document.documentElement.getAttribute('data-mm-size-doc')) {
          document.documentElement.setAttribute('data-mm-size-doc', '1');
          document.addEventListener('click', function (e) {
            var box = document.getElementById('mmSizeDd');
            if (!box) return;
            if (!box.contains(e.target)) {
              var m = document.getElementById('mmSizeMenu');
              var t = document.getElementById('mmSizeToggle');
              if (m) m.hidden = true;
              if (t) t.setAttribute('aria-expanded', 'false');
            }
          });
        }
      }

      function moveThumb(btn, instant) {
        var tabs = document.getElementById('mmViewTabs');
        var thumb = document.getElementById('mmViewThumb');
        if (!tabs || !thumb || !btn) return;
        if (instant) thumb.style.transition = 'none';
        var tr = tabs.getBoundingClientRect();
        var br = btn.getBoundingClientRect();
        thumb.style.width = br.width + 'px';
        thumb.style.height = br.height + 'px';
        thumb.style.transform = 'translate(' + (br.left - tr.left) + 'px, ' + (br.top - tr.top) + 'px)';
        thumb.classList.add('ready');
        if (instant) {
          void thumb.offsetWidth;
          thumb.style.transition = '';
        }
      }

      function applyListClasses(view, animate) {
        var list = document.getElementById('mmItemList');
        if (!list) return;
        list.classList.toggle('mm-view-list', view === 'list');
        list.classList.toggle('mm-view-grid', view === 'grid');
        list.classList.toggle('mm-anim', !!animate);
      }

      function setView(view, animate) {
        currentView = view;
        var tabs = document.querySelectorAll('#mmViewTabs .mm-view-tab');
        applyListClasses(view, animate);
        Array.prototype.forEach.call(tabs, function (t) {
          var on = t.getAttribute('data-view') === view;
          t.classList.toggle('active', on);
          t.setAttribute('aria-selected', on ? 'true' : 'false');
          if (on) moveThumb(t, !animate);
        });
        try { localStorage.setItem('mmView', view); } catch (e) {}
        pageIndex = 0;
        applyLiveFilter(!!animate);
      }

      function bindTabs() {
        var tabs = document.querySelectorAll('#mmViewTabs .mm-view-tab');
        Array.prototype.forEach.call(tabs, function (t) {
          t.onclick = function () { setView(t.getAttribute('data-view'), true); };
        });
      }

      var filterCat = '';
      var searchQuery = '';
      var pageIndex = 0;
      function currentPageSize() { return currentView === 'grid' ? 7 : 5; }

      function restoreAfterAjax() {
        applyListClasses(currentView, false);
        bindTabs();
        var active = document.querySelector('#mmViewTabs .mm-view-tab[data-view="' + currentView + '"]');
        if (active) {
          active.classList.add('active');
          moveThumb(active, true);
        }
        var search = document.getElementById('mmSearchLive');
        if (search) search.value = searchQuery || '';
        var catSel = document.getElementById('mmCatFilter');
        if (catSel) {
          catSel.value = filterCat || '';
          if (catSel.value !== (filterCat || '')) filterCat = catSel.value || '';
        }
        bindLiveFilter();
        bindSizeDropdown();
      }

      function matchedRows() {
        var qEl = document.getElementById('mmSearchLive');
        var q = ((qEl && qEl.value) || searchQuery || '').trim().toLowerCase();
        var rows = Array.prototype.slice.call(document.querySelectorAll('#mmItemList .shop-item.mm-row'));
        return rows.filter(function (row) {
          var cat = (row.getAttribute('data-cat') || '');
          var name = (row.getAttribute('data-name') || '');
          var path = (row.getAttribute('data-path') || '');
          var catOk = !filterCat || cat === filterCat;
          var qOk = !q || name.indexOf(q) >= 0 || cat.toLowerCase().indexOf(q) >= 0 || path.indexOf(q) >= 0;
          return catOk && qOk;
        });
      }

      function renderPager(totalPages) {
        var pills = document.getElementById('mmLivePills');
        var prev = document.getElementById('mmLivePrev');
        var next = document.getElementById('mmLiveNext');
        if (!pills) return;
        pills.innerHTML = '';
        for (var i = 0; i < totalPages; i++) {
          (function (idx) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'shop-page-pill' + (idx === pageIndex ? ' active' : '');
            b.textContent = String(idx + 1);
            b.onclick = function () {
              pageIndex = idx;
              applyLiveFilter(false);
            };
            pills.appendChild(b);
          })(i);
        }
        if (prev) {
          prev.classList.toggle('disabled', pageIndex <= 0);
          prev.disabled = pageIndex <= 0;
        }
        if (next) {
          next.classList.toggle('disabled', pageIndex >= totalPages - 1);
          next.disabled = pageIndex >= totalPages - 1;
        }
      }

      function applyLiveFilter(animate) {
        var all = Array.prototype.slice.call(document.querySelectorAll('#mmItemList .shop-item.mm-row'));
        var matched = matchedRows();
        var pageSize = currentPageSize();
        var totalPages = Math.max(1, Math.ceil(matched.length / pageSize));
        if (pageIndex >= totalPages) pageIndex = totalPages - 1;
        if (pageIndex < 0) pageIndex = 0;
        var start = pageIndex * pageSize;
        var end = start + pageSize;
        all.forEach(function (row) { row.style.display = 'none'; });
        matched.forEach(function (row, i) {
          var show = i >= start && i < end;
          row.style.display = show ? '' : 'none';
          if (show && animate) {
            row.classList.remove('mm-row-in');
            void row.offsetWidth;
            row.classList.add('mm-row-in');
          }
        });
        renderPager(totalPages);
      }

      function bindLiveFilter() {
        var search = document.getElementById('mmSearchLive');
        if (search) {
          search.value = searchQuery || '';
          search.oninput = function () {
            searchQuery = search.value || '';
            pageIndex = 0;
            applyLiveFilter(false);
          };
        }
        var catSel = document.getElementById('mmCatFilter');
        if (catSel) {
          catSel.value = filterCat || '';
          catSel.onchange = function () {
            filterCat = catSel.value || '';
            pageIndex = 0;
            applyLiveFilter(true);
          };
        }
        var prev = document.getElementById('mmLivePrev');
        var next = document.getElementById('mmLiveNext');
        if (prev) {
          prev.onclick = function () {
            if (pageIndex > 0) { pageIndex--; applyLiveFilter(false); }
          };
        }
        if (next) {
          next.onclick = function () {
            var totalPages = Math.max(1, Math.ceil(matchedRows().length / currentPageSize()));
            if (pageIndex < totalPages - 1) { pageIndex++; applyLiveFilter(false); }
          };
        }
        applyLiveFilter(false);
      }

      bindTabs();
      setView(currentView, false);
      bindLiveFilter();
      bindSizeDropdown();

      if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function () {
          restoreAfterAjax();
        });
      }
      window.addEventListener('resize', function () {
        var active = document.querySelector('#mmViewTabs .mm-view-tab.active');
        if (active) moveThumb(active, true);
      });
    })();
  </script>
</asp:Content>
