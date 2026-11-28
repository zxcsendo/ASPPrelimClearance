<%@ Page Title="Calculator" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Calculator.aspx.vb" Inherits="CalculatorPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="calc-page">
    <div class="folio-label">ACTIVITY #3</div>

    <div class="calc-layout">
      <div class="calc">
        <div class="calc-expr" id="expr"></div>
        <div class="calc-screen" id="screen">0</div>
        <div class="calc-grid">
          <button type="button" class="util" onclick="clearAll()">C</button>
          <button type="button" class="util" onclick="delOne()">DEL</button>
          <button type="button" class="op" onclick="setOp('%')">%</button>
          <button type="button" class="op" onclick="setOp('/')">/</button>

          <button type="button" onclick="press('7')">7</button>
          <button type="button" onclick="press('8')">8</button>
          <button type="button" onclick="press('9')">9</button>
          <button type="button" class="op" onclick="setOp('*')">x</button>

          <button type="button" onclick="press('4')">4</button>
          <button type="button" onclick="press('5')">5</button>
          <button type="button" onclick="press('6')">6</button>
          <button type="button" class="op" onclick="setOp('-')">-</button>

          <button type="button" onclick="press('1')">1</button>
          <button type="button" onclick="press('2')">2</button>
          <button type="button" onclick="press('3')">3</button>
          <button type="button" class="op" onclick="setOp('+')">+</button>

          <button type="button" onclick="press('0')" style="grid-column: span 2;">0</button>
          <button type="button" onclick="press('.')">.</button>
          <button type="button" class="op" onclick="equals()">=</button>
        </div>
      </div>

      <div class="history-panel">
        <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;margin-bottom:8px;">
          <div>
            <h4>History</h4>
            <div class="sub">8 items per page</div>
          </div>
          <button type="button" class="btn btn-ghost" style="height:34px;padding:0 12px;border-radius:0;background:transparent;" onclick="clearHistory()">Clear</button>
        </div>
        <ul class="history-list" id="historyList"></ul>
        <div class="history-empty" id="historyEmpty">No computations yet. Try 12 + 8 =</div>
        <div class="history-pager" id="historyPager">
          <button type="button" class="btn btn-ghost" id="btnPrev" onclick="prevPage()">Prev</button>
          <span id="pageLabel">Page 1 / 1</span>
          <button type="button" class="btn btn-ghost" id="btnNext" onclick="nextPage()">Next</button>
        </div>
      </div>
    </div>
  </div>

  <script type="text/javascript">
    var cur = '0', prev = null, op = null, reset = false, pending = '';
    var pageSize = 8;
    var pageIndex = 0;
    var apiUrl = '<%= ResolveUrl("~/CalcHistoryApi.aspx") %>';
    var historyCache = [];
    try { historyCache = <%= HistoryJson %>; }
    catch (e) { historyCache = []; }
    if (!(historyCache instanceof Array)) historyCache = [];

    function show() {
      document.getElementById('screen').innerText = cur;
      document.getElementById('expr').innerText = pending || '';
    }
    function symbol(o) {
      if (o === '*') return 'x';
      if (o === '/') return '/';
      return o;
    }
    function press(v) {
      if (reset) { cur = '0'; reset = false; }
      if (v === '.' && cur.indexOf('.') >= 0) return;
      cur = (cur === '0' && v !== '.') ? v : cur + v;
      show();
    }
    function setOp(o) {
      if (op && !reset) equals(true);
      prev = parseFloat(cur);
      op = o;
      pending = prev + ' ' + symbol(o);
      reset = true;
      show();
    }
    function equals(keepChain) {
      if (op == null || prev == null) return;
      var a = prev, b = parseFloat(cur), r = b;
      var line = a + ' ' + symbol(op) + ' ' + b;
      if (op === '+') r = a + b;
      if (op === '-') r = a - b;
      if (op === '*') r = a * b;
      if (op === '/') r = b === 0 ? 'Error' : a / b;
      if (op === '%') r = a % b;
      var out = (typeof r === 'number') ? (Math.round(r * 1e10) / 1e10).toString() : r;
      if (out !== 'Error') addHistory(line, out);
      cur = out;
      op = null; prev = null; reset = true;
      pending = keepChain ? (cur + ' ') : (line + ' =');
      show();
      if (!keepChain) pending = '';
    }
    function clearAll() {
      cur = '0'; prev = null; op = null; reset = false; pending = '';
      show();
    }
    function delOne() {
      if (reset) return;
      cur = cur.length <= 1 ? '0' : cur.slice(0, -1);
      show();
    }
    function refreshHistory(cb) {
      var xhr = new XMLHttpRequest();
      xhr.open('GET', apiUrl + '?action=list&_=' + new Date().getTime(), true);
      xhr.onreadystatechange = function () {
        if (xhr.readyState !== 4) return;
        if (xhr.status >= 200 && xhr.status < 300) {
          try { historyCache = JSON.parse(xhr.responseText || '[]'); }
          catch (e) { /* keep existing cache */ }
          if (!(historyCache instanceof Array)) historyCache = [];
        }
        if (cb) cb();
        renderHistory();
      };
      xhr.send(null);
    }
    function addHistory(expr, res) {
      historyCache.unshift({ expr: expr, res: String(res), at: new Date().toLocaleTimeString() });
      pageIndex = 0;
      renderHistory();
      var xhr = new XMLHttpRequest();
      xhr.open('POST', apiUrl + '?action=add', true);
      xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
      xhr.onreadystatechange = function () {
        if (xhr.readyState !== 4) return;
        refreshHistory();
      };
      xhr.send('expr=' + encodeURIComponent(expr) + '&res=' + encodeURIComponent(String(res)));
    }
    function clearHistory() {
      var xhr = new XMLHttpRequest();
      xhr.open('POST', apiUrl + '?action=clear', true);
      xhr.onreadystatechange = function () {
        if (xhr.readyState !== 4) return;
        historyCache = [];
        pageIndex = 0;
        renderHistory();
      };
      xhr.send(null);
    }
    function pageCount(arr) {
      return Math.max(1, Math.ceil(arr.length / pageSize));
    }
    function prevPage() {
      if (pageIndex > 0) { pageIndex--; renderHistory(); }
    }
    function nextPage() {
      if (pageIndex < pageCount(historyCache) - 1) { pageIndex++; renderHistory(); }
    }
    function esc(s) {
      return String(s == null ? '' : s)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
    }
    function renderHistory() {
      var arr = historyCache;
      var list = document.getElementById('historyList');
      var empty = document.getElementById('historyEmpty');
      var pager = document.getElementById('historyPager');
      var label = document.getElementById('pageLabel');
      var btnPrev = document.getElementById('btnPrev');
      var btnNext = document.getElementById('btnNext');
      list.innerHTML = '';

      if (!arr.length) {
        empty.style.display = 'block';
        pager.style.display = 'none';
        return;
      }
      empty.style.display = 'none';
      pager.style.display = 'flex';

      var pages = pageCount(arr);
      if (pageIndex >= pages) pageIndex = pages - 1;
      var start = pageIndex * pageSize;
      var slice = arr.slice(start, start + pageSize);

      for (var i = 0; i < slice.length; i++) {
        var li = document.createElement('li');
        li.innerHTML = '<span class="expr">' + esc(slice[i].expr) + ' <small>(' + esc(slice[i].at) + ')</small></span>' +
          '<span class="res">' + esc(slice[i].res) + '</span>';
        list.appendChild(li);
      }

      label.innerText = 'Page ' + (pageIndex + 1) + ' / ' + pages;
      btnPrev.disabled = pageIndex <= 0;
      btnNext.disabled = pageIndex >= pages - 1;
    }
    renderHistory();
  </script>
</asp:Content>
