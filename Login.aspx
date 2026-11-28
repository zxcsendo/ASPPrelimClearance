<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Login.aspx.vb" Inherits="LoginPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login - PRELIM ASP CLEARANCE SIR NORMS</title>
    <link href="Content/site.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
<div class="login-page">
  <div class="login-split">
    <div class="login-form-pane">
      <div class="brand-chip">Prelim ASP Clearance</div>
      <h1>Ready to continue your clearance?</h1>
      <p class="login-lead">Sign in with your username and password to open your activities.</p>

      <div class="field line-field">
        <label>Username</label>
        <asp:TextBox ID="txtUser" runat="server" CssClass="input line-input" placeholder="Enter username" />
        <div class="hint-err"><asp:Literal ID="errUser" runat="server" /></div>
      </div>

      <div class="field line-field">
        <label>Password</label>
        <div class="pass-wrap">
          <asp:TextBox ID="txtPass" runat="server" CssClass="input line-input" TextMode="Password" placeholder="Enter password" />
          <button type="button" class="eye-btn" onclick="togglePass('<%= txtPass.ClientID %>', this)" aria-label="Show password">SHOW</button>
        </div>
        <div class="hint-err"><asp:Literal ID="errPass" runat="server" /></div>
      </div>

      <div class="row-between">
        <label><asp:CheckBox ID="chkRemember" runat="server" /> Remember me</label>
        <a href="ForgotPassword.aspx">Forgot password?</a>
      </div>

      <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
      <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
      <div class="foot-link">Don't have an account? <a href="Register.aspx">Sign Up here</a></div>
    </div>

    <div class="login-art-pane">
      <div class="login-art-inner">
        <div class="brand-chip" style="background:rgba(255,255,255,0.22);color:#fff;border-color:rgba(255,255,255,0.35);">Activities</div>
        <h2>PRELIM ASP CLEARANCE</h2>
        <p class="login-art-sub">Sir Norms</p>

        <ul class="activity-glass-list">
          <li><span class="num">1</span><span>Activity #1 Registration</span></li>
          <li><span class="num">2</span><span>Activity #2 Personal Info</span></li>
          <li><span class="num">3</span><span>Activity #3 Calculator</span></li>
          <li><span class="num">4</span><span>Activity #4 Profile Card</span></li>
          <li><span class="num">5</span><span>Activity #5 Ordering System</span></li>
        </ul>
      </div>
    </div>
  </div>
</div>
<script>
function togglePass(id, btn) {
  var el = document.getElementById(id);
  if (!el) return;
  if (el.type === 'password') { el.type = 'text'; btn.textContent = 'HIDE'; }
  else { el.type = 'password'; btn.textContent = 'SHOW'; }
}
</script>
</form>
</body>
</html>
