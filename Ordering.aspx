<%@ Page Title="Ordering System" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Ordering.aspx.vb" Inherits="OrderingPage" %>

<asp:Content ID="Head" ContentPlaceHolderID="HeadContent" runat="server">
  <link href="<%= ResolveUrl("~/Content/shoes.css") %>?v=lb37" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <asp:UpdatePanel ID="upShop" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
    <ContentTemplate>
      <asp:HiddenField ID="hfShoeId" runat="server" />
      <asp:HiddenField ID="hfSize" runat="server" />

      <div class="lb-store" id="lbStore" data-view="gallery">
        <div class="lb-glow" aria-hidden="true"></div>
        <div class="lb-toast" id="lbToast" hidden role="status" aria-live="polite"></div>

        <header class="lb-top">
          <div class="lb-brand">
            <span class="lb-mark lb-jumpman" aria-hidden="true" title="Jumpman"></span>
            <span>Ordering System</span>
          </div>
          <div class="lb-cats" id="lbCats" role="tablist" aria-label="Categories"></div>
          <a class="lb-manage" href="MenuManage.aspx">Manage inventory</a>
        </header>
        <script type="text/javascript">window.__lbCats = [<asp:Literal ID="litOrderCats" runat="server" />];</script>

        <!-- GALLERY -->
        <section class="lb-gallery" id="lbGallery">
          <div class="lb-gallery-copy">
            <p class="lb-kicker" id="lbCatKicker">Collection</p>
          </div>
          <div class="lb-shelf-wrap">
            <div class="lb-shelf-grid" id="lbShelf">
              <asp:Repeater ID="rptMenu" runat="server">
                <ItemTemplate>
                  <button type="button" class="lb-card"
                    data-id='<%# Eval("Id") %>'
                    data-name='<%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %>'
                    data-cat='<%# Server.HtmlEncode(Convert.ToString(Eval("Category"))) %>'
                    data-style='<%# Server.HtmlEncode(StyleOf(Eval("Style"), Eval("ImagePath"))) %>'
                    data-price='<%# Eval("PriceText") %>'
                    data-img='<%# ResolveUrl(Convert.ToString(Eval("ImagePath"))) %>?v=4'
                    data-stock='<%# Eval("Stock") %>'
                    data-sold='<%# Eval("Sold") %>'
                    data-sizes='<%# Server.HtmlEncode(Convert.ToString(Eval("Sizes"))) %>'
                    data-can='<%# Convert.ToBoolean(Eval("CanOrder")).ToString().ToLower() %>'
                    data-palette='<%# PaletteFor(Eval("Name"), Eval("ImagePath")) %>'>
                    <span class="lb-card-media">
                      <img src='<%# ResolveUrl(Convert.ToString(Eval("ImagePath"))) %>?v=4' alt='<%# Server.HtmlEncode(Convert.ToString(Eval("Name"))) %>' />
                    </span>
                    <span class="lb-shelf"></span>
                    <span class="lb-card-name"><%# Eval("Name") %></span>
                  </button>
                </ItemTemplate>
              </asp:Repeater>
            </div>
            <div class="lb-shelf-pager" id="lbShelfPager" hidden>
              <button type="button" class="lb-page-nav" id="lbShelfPrev" aria-label="Previous page">‹</button>
              <div class="lb-page-pills" id="lbShelfPills"></div>
              <button type="button" class="lb-page-nav" id="lbShelfNext" aria-label="Next page">›</button>
            </div>
          </div>
          <asp:Panel ID="pnlEmptyMenu" runat="server" Visible="false" CssClass="lb-empty">No shoes found. Add items in Manage inventory.</asp:Panel>
        </section>

        <!-- DETAIL / CAROUSEL -->
        <section class="lb-detail" id="lbDetail" hidden>
          <button type="button" class="lb-back-link" id="lbBack">← Collection</button>

          <div class="lb-detail-grid">
            <div class="lb-copy">
              <p class="lb-kicker" id="lbStyle">FJ6151</p>
              <h2 id="lbName">LeBron TR 1</h2>
              <p class="lb-desc">Training silhouette with knit upper and sculpted midsole. Pick a size, then add to bag.</p>
              <p class="lb-price" id="lbPrice">P0.00</p>
              <p class="lb-stock" id="lbStock"></p>
              <p class="lb-sold" id="lbSold"></p>
            </div>

            <div class="lb-stage">
              <button type="button" class="lb-round-nav lb-prev" id="lbPrev" aria-label="Previous">‹</button>
              <div class="lb-hero-wrap">
                <img id="lbHero" class="lb-hero" src="" alt="" />
                <div class="lb-pedestal" aria-hidden="true"></div>
              </div>
              <button type="button" class="lb-round-nav lb-next" id="lbNext" aria-label="Next">›</button>
            </div>

            <aside class="lb-buy">
              <div class="lb-size-head">
                <h3>Select Size</h3>
                <button type="button" class="lb-guide-btn" id="lbGuideOpen">Size Guide</button>
              </div>
              <p class="lb-size-note">Fits small; we recommend ordering a half size up.</p>
              <div class="lb-sizes" id="lbSizes"></div>

              <asp:Button ID="btnAddBag" runat="server" Text="Add to Bag" CssClass="lb-add"
                OnClick="btnAddBag_Click" CausesValidation="false" />
              <asp:Button ID="btnCheckout" runat="server" Text="Buy" CssClass="lb-buy-btn"
                OnClick="btnCheckout_Click" CausesValidation="false" />
              <asp:Button ID="btnClear" runat="server" Text="Clear bag" CssClass="lb-clear"
                OnClick="btnClear_Click" CausesValidation="false" />

              <div class="lb-bag">
                <h4>Bag</h4>
                <div class="lb-bag-list">
                  <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                    <ItemTemplate>
                      <div class="lb-bag-row">
                        <div class="lb-bag-thumb"><%# ImageHtml(Eval("ImagePath"), Eval("Name")) %></div>
                        <div>
                          <div class="lb-bag-name"><%# Eval("DisplayName") %></div>
                          <div class="lb-bag-price"><%# Eval("LineTotalText") %></div>
                          <div class="lb-qty">
                            <asp:LinkButton ID="btnDec" runat="server" CssClass="lb-qty-btn" CommandName="Dec" CommandArgument='<%# Eval("LineKey") %>' CausesValidation="false">-</asp:LinkButton>
                            <span><%# Eval("Qty") %></span>
                            <asp:LinkButton ID="btnInc" runat="server" CssClass="lb-qty-btn" CommandName="Inc" CommandArgument='<%# Eval("LineKey") %>' CausesValidation="false">+</asp:LinkButton>
                            <asp:LinkButton ID="btnRem" runat="server" CssClass="lb-rem" CommandName="Rem" CommandArgument='<%# Eval("LineKey") %>' CausesValidation="false">Remove</asp:LinkButton>
                          </div>
                        </div>
                      </div>
                    </ItemTemplate>
                  </asp:Repeater>
                  <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="lb-bag-empty">Your bag is empty.</asp:Panel>
                </div>
                <div class="lb-totals">
                  <div><span>Items</span><b><asp:Literal ID="litItems" runat="server" Text="0" /></b></div>
                  <div><span>Total</span><b>P<asp:Literal ID="litTotal" runat="server" Text="0.00" /></b></div>
                </div>
              </div>
              <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
            </aside>
          </div>
        </section>

        <!-- SIZE GUIDE -->
        <div class="lb-modal" id="lbGuide" hidden>
          <div class="lb-modal-card">
            <div class="lb-modal-head">
              <h3>Size Chart</h3>
              <button type="button" class="lb-modal-close" id="lbGuideClose">×</button>
            </div>
            <div class="lb-chart-wrap">
              <table class="lb-chart">
                <thead>
                  <tr>
                    <th></th>
                    <th>6</th><th>6.5</th><th>7</th><th>7.5</th><th>8</th><th>8.5</th><th>9</th>
                    <th>9.5</th><th>10</th><th>10.5</th><th>11</th><th>11.5</th><th>12</th><th>12.5</th><th>13</th>
                  </tr>
                </thead>
                <tbody>
                  <tr><th>US - Men</th><td>6</td><td>6.5</td><td>7</td><td>7.5</td><td>8</td><td>8.5</td><td>9</td><td>9.5</td><td>10</td><td>10.5</td><td>11</td><td>11.5</td><td>12</td><td>12.5</td><td>13</td></tr>
                  <tr><th>US - Women</th><td>7.5</td><td>8</td><td>8.5</td><td>9</td><td>9.5</td><td>10</td><td>10.5</td><td>11</td><td>11.5</td><td>12</td><td>12.5</td><td>13</td><td>13.5</td><td>14</td><td>14.5</td></tr>
                  <tr><th>UK</th><td>5.5</td><td>6</td><td>6</td><td>6.5</td><td>7</td><td>7.5</td><td>8</td><td>8.5</td><td>9</td><td>9.5</td><td>10</td><td>10.5</td><td>11</td><td>11.5</td><td>12</td></tr>
                  <tr><th>EU</th><td>38.5</td><td>39</td><td>40</td><td>40.5</td><td>41</td><td>42</td><td>42.5</td><td>43</td><td>44</td><td>44.5</td><td>45</td><td>45.5</td><td>46</td><td>47</td><td>47.5</td></tr>
                  <tr><th>Foot Length (in)</th><td>9 3/8</td><td>9 1/2</td><td>9 5/8</td><td>9 7/8</td><td>10</td><td>10 1/8</td><td>10 3/8</td><td>10 1/2</td><td>10 5/8</td><td>10 7/8</td><td>11</td><td>11 1/8</td><td>11 3/8</td><td>11 1/2</td><td>11 5/8</td></tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>

      <asp:Panel ID="pnlReceipt" runat="server" CssClass="receipt-overlay" Visible="false">
        <div class="receipt-card">
          <div class="receipt-top">
            <h3>Receipt preview</h3>
            <p>Review your bag before buying</p>
          </div>
          <div class="receipt-list">
            <asp:Repeater ID="rptReceipt" runat="server">
              <ItemTemplate>
                <div class="receipt-row">
                  <div class="receipt-thumb"><%# ImageHtml(Eval("ImagePath"), Eval("Name")) %></div>
                  <div class="receipt-info">
                    <div class="receipt-name"><%# Eval("DisplayName") %></div>
                    <div class="receipt-sub">x<%# Eval("Qty") %></div>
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
      var SIZES = [
        { m: 6, w: 7.5 }, { m: 6.5, w: 8 }, { m: 7, w: 8.5 }, { m: 7.5, w: 9 },
        { m: 8, w: 9.5 }, { m: 8.5, w: 10 }, { m: 9, w: 10.5 }, { m: 9.5, w: 11 },
        { m: 10, w: 11.5 }, { m: 10.5, w: 12 }, { m: 11, w: 12.5 }, { m: 11.5, w: 13 },
        { m: 12, w: 13.5 }, { m: 12.5, w: 14 }, { m: 13, w: 14.5 }
      ];
      var idx = 0;
      var selectedSize = '';
      var cards = [];
      var activeCat = '';
      var sizeStockMap = {};
      var galleryPage = 0;
      var galleryPageSize = 12;

      function $(id) { return document.getElementById(id); }

      function parseSizeList(raw) {
        var parts = (raw || '').split(',').map(function (s) { return s.replace(/^\s+|\s+$/g, ''); }).filter(Boolean);
        if (parts.length) return parts;
        return SIZES.map(function (s) { return 'M ' + s.m + ' / W ' + s.w; });
      }

      function allocateSizeStocks(total, labels) {
        var map = {};
        var n = labels.length;
        if (!n) return map;
        var stock = Math.max(0, parseInt(total, 10) || 0);
        var weights = labels.map(function (k, i) {
          var h = i + 1;
          for (var j = 0; j < k.length; j++) h = ((h << 5) - h) + k.charCodeAt(j);
          return (Math.abs(h) % 5) + 1;
        });
        var wsum = weights.reduce(function (a, b) { return a + b; }, 0) || 1;
        var assigned = 0;
        labels.forEach(function (k, i) {
          if (i === n - 1) {
            map[k] = Math.max(0, stock - assigned);
          } else {
            var v = Math.floor(stock * weights[i] / wsum);
            map[k] = v;
            assigned += v;
          }
        });
        return map;
      }

      function updateStockSold(sizeLabel) {
        var stockEl = $('lbStock');
        var soldEl = $('lbSold');
        if (!stockEl || !soldEl) return;
        var c = cards[idx];
        if (!c) {
          stockEl.textContent = '';
          soldEl.textContent = '';
          return;
        }
        var sold = parseInt(c.getAttribute('data-sold') || '0', 10) || 0;
        soldEl.textContent = sold + ' sold';
        if (!sizeLabel) {
          var total = parseInt(c.getAttribute('data-stock') || '0', 10) || 0;
          var can = c.getAttribute('data-can') === 'true';
          stockEl.textContent = can ? (total + ' in stock · pick a size') : 'Out of stock';
          return;
        }
        var qty = sizeStockMap[sizeLabel];
        if (typeof qty !== 'number') qty = 0;
        stockEl.textContent = qty > 0 ? (qty + ' in stock') : 'Out of stock';
      }

      function allCards() {
        return Array.prototype.slice.call(document.querySelectorAll('.lb-card'));
      }

      function filteredCards() {
        return allCards().filter(function (c) {
          return !activeCat || c.getAttribute('data-cat') === activeCat;
        });
      }

      function readCards() {
        // Detail carousel uses the full filtered set, not just the 12 on the gallery page.
        cards = filteredCards();
      }

      function renderShelfPager(totalPages) {
        var pager = $('lbShelfPager');
        var pills = $('lbShelfPills');
        var prev = $('lbShelfPrev');
        var next = $('lbShelfNext');
        if (!pager || !pills) return;
        pager.hidden = totalPages <= 1;
        pills.innerHTML = '';
        for (var i = 0; i < totalPages; i++) {
          (function (idx) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'lb-page-pill' + (idx === galleryPage ? ' active' : '');
            b.textContent = String(idx + 1);
            b.onclick = function () {
              galleryPage = idx;
              applyGalleryPage(true);
            };
            pills.appendChild(b);
          })(i);
        }
        if (prev) {
          prev.disabled = galleryPage <= 0;
        }
        if (next) {
          next.disabled = galleryPage >= totalPages - 1;
        }
      }

      function applyGalleryPage(animate) {
        var list = filteredCards();
        var totalPages = Math.max(1, Math.ceil(list.length / galleryPageSize));
        if (galleryPage >= totalPages) galleryPage = totalPages - 1;
        if (galleryPage < 0) galleryPage = 0;
        var start = galleryPage * galleryPageSize;
        var end = start + galleryPageSize;

        allCards().forEach(function (c) { c.style.display = 'none'; });
        list.forEach(function (c, i) {
          c.style.display = (i >= start && i < end) ? '' : 'none';
        });

        var shelf = $('lbShelf');
        if (shelf && animate) {
          shelf.classList.remove('lb-shelf-swap');
          void shelf.offsetWidth;
          shelf.classList.add('lb-shelf-swap');
        }

        renderShelfPager(totalPages);
      }

      function moveCatThumb(btn, instant) {
        var wrap = $('lbCats');
        var thumb = $('lbCatThumb');
        if (!wrap || !thumb || !btn) return;
        if (instant) thumb.style.transition = 'none';
        var tr = wrap.getBoundingClientRect();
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

      function buildCats() {
        var wrap = $('lbCats');
        if (!wrap) return;
        var cats = [];
        if (window.__lbCats && window.__lbCats.length) {
          window.__lbCats.forEach(function (cat) {
            if (cat && cats.indexOf(cat) < 0) cats.push(cat);
          });
        }
        allCards().forEach(function (c) {
          var cat = c.getAttribute('data-cat') || '';
          if (cat && cats.indexOf(cat) < 0) cats.push(cat);
        });
        if (!cats.length) return;
        // Default: All (no forced category)
        if (activeCat && cats.indexOf(activeCat) < 0) activeCat = '';
        wrap.innerHTML = '<span class="lb-cat-thumb" id="lbCatThumb" aria-hidden="true"></span>';
        var allBtn = document.createElement('button');
        allBtn.type = 'button';
        allBtn.className = 'lb-cat' + (!activeCat ? ' active' : '');
        allBtn.setAttribute('role', 'tab');
        allBtn.setAttribute('aria-selected', !activeCat ? 'true' : 'false');
        allBtn.textContent = 'All';
        allBtn.onclick = function () { setCategory('', true); };
        wrap.appendChild(allBtn);
        cats.forEach(function (cat) {
          var b = document.createElement('button');
          b.type = 'button';
          b.className = 'lb-cat' + (cat === activeCat ? ' active' : '');
          b.setAttribute('role', 'tab');
          b.setAttribute('aria-selected', cat === activeCat ? 'true' : 'false');
          b.textContent = cat;
          b.onclick = function () { setCategory(cat, true); };
          wrap.appendChild(b);
        });
        applyCategoryFilter(true);
        var active = wrap.querySelector('.lb-cat.active');
        if (active) moveCatThumb(active, true);
      }

      function setCategory(cat, animate) {
        activeCat = cat || '';
        var activeBtn = null;
        Array.prototype.forEach.call(document.querySelectorAll('.lb-cat'), function (b) {
          var label = b.textContent;
          var on = activeCat ? (label === activeCat) : (label === 'All');
          b.classList.toggle('active', on);
          b.setAttribute('aria-selected', on ? 'true' : 'false');
          if (on) activeBtn = b;
        });
        if (activeBtn) moveCatThumb(activeBtn, !animate);
        applyCategoryFilter(animate);
        showGallery();
      }

      function applyCategoryFilter(animate) {
        var kick = $('lbCatKicker');
        if (kick) kick.textContent = activeCat || 'Collection';
        galleryPage = 0;
        applyGalleryPage(!!animate);
        readCards();
      }

      function pickAccent(parts) {
        var neutrals = {
          '#111111': 1, '#111': 1, '#000000': 1, '#0C0C0C': 1, '#171717': 1,
          '#F4F4F4': 1, '#FFFFFF': 1, '#FFF': 1, '#FFFFF0': 1, '#F7F7F7': 1
        };
        for (var i = 0; i < parts.length; i++) {
          var p = (parts[i] || '').toUpperCase();
          if (p && !neutrals[p]) return parts[i];
        }
        return parts[0] || '#f0a12a';
      }

      function applyTheme(palette, glowing) {
        var store = $('lbStore');
        if (!store) return;
        // Only 2 colors from Shown — left + right; center stays black via CSS
        var parts = (palette || '').split('|').map(function (p) { return (p || '').trim(); }).filter(Boolean);
        var left = parts[0] || '#2a2a2a';
        var right = parts[1] || parts[0] || '#f0a12a';
        if (parts.length > 2 && right.toUpperCase() === left.toUpperCase() && parts[2]) {
          right = parts[2];
        }
        store.style.setProperty('--lb-a', left);
        store.style.setProperty('--lb-b', right);
        store.style.setProperty('--lb-c', '#050505');
        store.style.setProperty('--lb-glow', pickAccent([left, right]));
        store.classList.toggle('is-glow', glowing !== false && !!palette);
      }

      function renderSizes() {
        var wrap = $('lbSizes');
        if (!wrap) return;
        wrap.innerHTML = '';
        var c = cards[idx];
        var labels = parseSizeList(c ? c.getAttribute('data-sizes') : '');
        var total = c ? (parseInt(c.getAttribute('data-stock') || '0', 10) || 0) : 0;
        sizeStockMap = allocateSizeStocks(total, labels);
        labels.forEach(function (label) {
          var b = document.createElement('button');
          b.type = 'button';
          b.className = 'lb-size';
          b.textContent = label;
          var qty = sizeStockMap[label] || 0;
          if (qty <= 0) {
            b.classList.add('disabled');
            b.disabled = true;
            b.title = 'Out of stock';
          }
          b.addEventListener('click', function () {
            if (b.disabled) return;
            selectedSize = label;
            var hf = document.querySelector('[id$="hfSize"]');
            if (hf) hf.value = selectedSize;
            Array.prototype.forEach.call(wrap.querySelectorAll('.lb-size'), function (x) { x.classList.remove('active'); });
            b.classList.add('active');
            updateStockSold(selectedSize);
          });
          wrap.appendChild(b);
        });
      }

      function showDetail(i) {
        readCards();
        if (!cards.length) return;
        idx = (i + cards.length) % cards.length;
        var c = cards[idx];
        var store = $('lbStore');
        store.setAttribute('data-view', 'detail');
        $('lbGallery').hidden = true;
        $('lbDetail').hidden = false;
        document.body.classList.add('lb-order-mode');

        $('lbName').textContent = c.getAttribute('data-name') || '';
        $('lbStyle').textContent = 'Style · ' + (c.getAttribute('data-style') || '');
        $('lbPrice').textContent = c.getAttribute('data-price') || '';
        $('lbHero').src = c.getAttribute('data-img') || '';
        $('lbHero').alt = c.getAttribute('data-name') || '';
        applyTheme(c.getAttribute('data-palette'), true);

        var hfId = document.querySelector('[id$="hfShoeId"]');
        if (hfId) hfId.value = c.getAttribute('data-id') || '';
        selectedSize = '';
        var hfSize = document.querySelector('[id$="hfSize"]');
        if (hfSize) hfSize.value = '';
        renderSizes();
        updateStockSold('');

        var hero = $('lbHero');
        hero.classList.remove('lb-pop');
        void hero.offsetWidth;
        hero.classList.add('lb-pop');
      }

      function showGallery() {
        var store = $('lbStore');
        if (!store) return;
        store.setAttribute('data-view', 'gallery');
        $('lbGallery').hidden = false;
        $('lbDetail').hidden = true;
        document.body.classList.add('lb-order-mode');
        applyTheme('#2a2a2a|#111|#f0a12a', false);
      }

      function bind() {
        buildCats();
        allCards().forEach(function (c) {
          c.onclick = function () {
            readCards();
            var i = cards.indexOf(c);
            if (i >= 0) showDetail(i);
          };
          c.onmouseenter = function () { applyTheme(c.getAttribute('data-palette'), true); };
          c.onmouseleave = function () {
            if (($('lbStore') || {}).getAttribute('data-view') === 'gallery') {
              applyTheme('#2a2a2a|#111|#f0a12a', false);
            }
          };
        });
        var shelfPrev = $('lbShelfPrev');
        var shelfNext = $('lbShelfNext');
        if (shelfPrev) {
          shelfPrev.onclick = function () {
            if (galleryPage > 0) {
              galleryPage--;
              applyGalleryPage(true);
            }
          };
        }
        if (shelfNext) {
          shelfNext.onclick = function () {
            var totalPages = Math.max(1, Math.ceil(filteredCards().length / galleryPageSize));
            if (galleryPage < totalPages - 1) {
              galleryPage++;
              applyGalleryPage(true);
            }
          };
        }
        var back = $('lbBack');
        if (back) back.onclick = showGallery;
        var prev = $('lbPrev');
        var next = $('lbNext');
        if (prev) prev.onclick = function () { showDetail(idx - 1); };
        if (next) next.onclick = function () { showDetail(idx + 1); };
        var open = $('lbGuideOpen');
        var close = $('lbGuideClose');
        var guide = $('lbGuide');
        if (open && guide) open.onclick = function () { guide.hidden = false; };
        if (close && guide) close.onclick = function () { guide.hidden = true; };
        if (guide) guide.onclick = function (e) { if (e.target === guide) guide.hidden = true; };

        function showToast(msg) {
          var t = $('lbToast');
          if (!t) return;
          t.textContent = msg;
          t.hidden = false;
          t.classList.add('show');
          clearTimeout(showToast._timer);
          showToast._timer = setTimeout(function () {
            t.classList.remove('show');
            t.hidden = true;
          }, 2400);
        }
        function requireSize(e) {
          if (!selectedSize) {
            e.preventDefault();
            e.stopPropagation();
            showToast('Select a size first.');
            var sizes = $('lbSizes');
            if (sizes) {
              sizes.classList.remove('lb-shake');
              void sizes.offsetWidth;
              sizes.classList.add('lb-shake');
            }
            return false;
          }
          return true;
        }
        var addBtn = document.querySelector('[id$="btnAddBag"]');
        if (addBtn && !addBtn.getAttribute('data-guard')) {
          addBtn.setAttribute('data-guard', '1');
          addBtn.addEventListener('click', requireSize, true);
        }

        // restore detail after postback if shoe selected
        var hfId = document.querySelector('[id$="hfShoeId"]');
        if (hfId && hfId.value) {
          var i = cards.findIndex(function (c) { return c.getAttribute('data-id') === hfId.value; });
          if (i >= 0) {
            var keepSize = (document.querySelector('[id$="hfSize"]') || {}).value || '';
            showDetail(i);
            if (keepSize) {
              selectedSize = keepSize;
              Array.prototype.forEach.call(document.querySelectorAll('.lb-size'), function (b) {
                if (b.textContent === keepSize) b.classList.add('active');
              });
              updateStockSold(keepSize);
            }
          }
        } else {
          showGallery();
        }
      }

      function boot() { bind(); }
      if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
        Sys.Application.add_load(boot);
      } else if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', boot);
      } else {
        boot();
      }
      window.addEventListener('resize', function () {
        var active = document.querySelector('.lb-cat.active');
        if (active) moveCatThumb(active, true);
      });
    })();
  </script>
</asp:Content>
