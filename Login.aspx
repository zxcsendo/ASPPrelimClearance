<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Login.aspx.vb" Inherits="LoginPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login - PRELIM ASP CLEARANCE SIR NORMS</title>
    <link href="Content/site.css?v=ui43" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
  <asp:HiddenField ID="hfMode" runat="server" Value="signin" />

  <div class="login-page page-motion">
    <div id="authCard" class="auth-card">
      <div class="auth-forms">
        <section class="auth-form-pane auth-signin-pane" aria-label="Sign in">
          <div class="auth-form-inner">
            <p class="auth-kicker">Handy Manny · ASP Clearance</p>
            <h1 class="auth-title">Sign in<span class="auth-title-rule"></span></h1>
            <p class="auth-lead">Enter your username and password to continue your clearance.</p>

            <div class="field line-field">
              <label for="<%= txtUser.ClientID %>">Username</label>
              <div class="line-control">
                <asp:TextBox ID="txtUser" runat="server" CssClass="input line-input" placeholder="Enter username" autocomplete="username" />
                <span class="field-ico" aria-hidden="true">
                  <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M20 21a8 8 0 0 0-16 0"/><circle cx="12" cy="8" r="4"/></svg>
                </span>
              </div>
              <div class="hint-err"><asp:Literal ID="errUser" runat="server" /></div>
            </div>

            <div class="field line-field">
              <label for="<%= txtPass.ClientID %>">Password</label>
              <div class="line-control pass-wrap">
                <asp:TextBox ID="txtPass" runat="server" CssClass="input line-input" TextMode="Password" placeholder="Enter password" autocomplete="current-password" />
                <button type="button" class="eye-btn" onclick="togglePass('<%= txtPass.ClientID %>', this)" aria-label="Show password">SHOW</button>
              </div>
              <div class="hint-err"><asp:Literal ID="errPass" runat="server" /></div>
            </div>

            <div class="row-between auth-meta-row">
              <span></span>
              <a href="ForgotPassword.aspx">Forgot password?</a>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign in" CssClass="btn btn-primary auth-submit" OnClick="btnLogin_Click" CausesValidation="false" />
            <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>

            <div class="foot-link auth-switch">
              New here?
              <button type="button" class="auth-switch-btn" data-mode="signup">Create an account</button>
            </div>
          </div>
        </section>

        <section class="auth-form-pane auth-signup-pane" aria-label="Create account">
          <div class="auth-form-inner">
            <p class="auth-kicker">Activity #1</p>
            <h1 class="auth-title">Create account<span class="auth-title-rule"></span></h1>
            <p class="auth-lead">Username, password, and an offline security answer. No email needed.</p>

            <div class="field line-field">
              <label for="<%= txtRegUser.ClientID %>">Username</label>
              <div class="line-control">
                <asp:TextBox ID="txtRegUser" runat="server" CssClass="input line-input" placeholder="Choose a username" autocomplete="username" />
                <span class="field-ico" aria-hidden="true">
                  <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M20 21a8 8 0 0 0-16 0"/><circle cx="12" cy="8" r="4"/></svg>
                </span>
              </div>
              <div class="hint-err"><asp:Literal ID="errRegUser" runat="server" /></div>
            </div>

            <div class="field line-field">
              <label for="<%= txtRegPass.ClientID %>">Password</label>
              <div class="line-control pass-wrap">
                <asp:TextBox ID="txtRegPass" runat="server" CssClass="input line-input" TextMode="Password" placeholder="Create password" autocomplete="new-password" />
                <button type="button" class="eye-btn" onclick="togglePass('<%= txtRegPass.ClientID %>', this)" aria-label="Show password">SHOW</button>
              </div>
              <div class="hint-err"><asp:Literal ID="errRegPass" runat="server" /></div>
            </div>

            <div class="field line-field">
              <label for="<%= txtRegConfirm.ClientID %>">Confirm password</label>
              <div class="line-control pass-wrap">
                <asp:TextBox ID="txtRegConfirm" runat="server" CssClass="input line-input" TextMode="Password" placeholder="Confirm password" autocomplete="new-password" />
                <button type="button" class="eye-btn" onclick="togglePass('<%= txtRegConfirm.ClientID %>', this)" aria-label="Show password">SHOW</button>
              </div>
              <div class="hint-err"><asp:Literal ID="errRegConfirm" runat="server" /></div>
            </div>

            <div class="field line-field">
              <label for="<%= txtRegAnswer.ClientID %>">Security answer</label>
              <div class="line-control">
                <asp:TextBox ID="txtRegAnswer" runat="server" CssClass="input line-input" placeholder="What city do you live in?" />
                <span class="field-ico" aria-hidden="true">
                  <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M12 21s7-4.5 7-11a7 7 0 1 0-14 0c0 6.5 7 11 7 11z"/><circle cx="12" cy="10" r="2.5"/></svg>
                </span>
              </div>
              <div class="hint-err"><asp:Literal ID="errRegAnswer" runat="server" /></div>
              <div class="auth-note">Offline recovery question: What city do you live in?</div>
            </div>

            <asp:Button ID="btnCreate" runat="server" Text="Create account" CssClass="btn btn-primary auth-submit" OnClick="btnCreate_Click" CausesValidation="false" />
            <div class="msg"><asp:Literal ID="litRegMsg" runat="server" /></div>

            <div class="foot-link auth-switch">
              Already have an account?
              <button type="button" class="auth-switch-btn" data-mode="signin">Sign in</button>
            </div>
          </div>
        </section>
      </div>

      <div class="auth-overlay" aria-hidden="true">
        <div class="auth-overlay-stack">
          <div class="auth-overlay-copy auth-overlay-signin">
            <p class="auth-brand">Handy Manny</p>
            <h2>Welcome <em>back.</em></h2>
            <p>We fix it! Jump back into your clearance — info, calc, card, and the Handy Manny shop.</p>
            <ul class="auth-activity-dots">
              <li>Registration</li>
              <li>Personal Info</li>
              <li>Calculator</li>
              <li>Profile Card</li>
              <li>Handy Manny Shop</li>
            </ul>
          </div>
          <div class="auth-overlay-copy auth-overlay-signup">
            <p class="auth-brand">We fix it!</p>
            <h2>Start the <em>first page.</em></h2>
            <p>One account for every clearance activity — powered by Sheetrock Hills energy.</p>
            <ul class="auth-activity-dots">
              <li>Offline signup</li>
              <li>Local recovery</li>
              <li>Five activities</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>

  <div class="floatnav-wrap">
    <nav class="floatnav" aria-label="Main">
      <a class="nav-item active" href="Login.aspx" title="Login">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="M10 17l5-5-5-5"/><path d="M15 12H3"/></svg>
        </span>
        <span class="nav-lbl">Login</span>
      </a>
      <a class="nav-item" href="PersonalInfo.aspx" title="Personal Info">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M3 10.5L12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M9 21v-7h6v7"/></svg>
        </span>
        <span class="nav-lbl">Info</span>
      </a>
      <a class="nav-item" href="Calculator.aspx" title="Calculator">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="2.5" width="16" height="19" rx="2"/><path d="M8 7h8"/><path d="M8 12h.01"/><path d="M12 12h.01"/><path d="M16 12h.01"/><path d="M8 16h.01"/><path d="M12 16h.01"/><path d="M16 16h.01"/></svg>
        </span>
        <span class="nav-lbl">Calc</span>
      </a>
      <a class="nav-item" href="ProfileCard.aspx" title="Profile Card">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="3.2"/><path d="M5.5 19.5c1.6-3.2 4-4.8 6.5-4.8s4.9 1.6 6.5 4.8"/></svg>
        </span>
        <span class="nav-lbl">Card</span>
      </a>
      <a class="nav-item" href="Ordering.aspx" title="Ordering">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 8v8"/><path d="M8 12h8"/></svg>
        </span>
        <span class="nav-lbl">Order</span>
      </a>
    </nav>
  </div>

<script>
(function () {
  var card = document.getElementById('authCard');
  var modeField = document.getElementById('<%= hfMode.ClientID %>');
  if (!card || !modeField) return;

  function setMode(mode, animate) {
    var next = mode === 'signup' ? 'signup' : 'signin';
    if (!animate) card.classList.add('no-anim');
    card.classList.toggle('mode-signup', next === 'signup');
    modeField.value = next;
    if (!animate) {
      // Force reflow so the next toggle can animate cleanly.
      void card.offsetWidth;
      card.classList.remove('no-anim');
    }
  }

  setMode(modeField.value || 'signin', false);

  card.querySelectorAll('[data-mode]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      setMode(btn.getAttribute('data-mode'), true);
    });
  });

  if (location.search.indexOf('mode=signup') !== -1) {
    setMode('signup', false);
  }
})();

function togglePass(id, btn) {
  var el = document.getElementById(id);
  if (!el) return;
  if (el.type === 'password') { el.type = 'text'; btn.textContent = 'HIDE'; }
  else { el.type = 'password'; btn.textContent = 'SHOW'; }
}
</script>
<script src="Content/motion.js?v=3"></script>
</form>
</body>
</html>
