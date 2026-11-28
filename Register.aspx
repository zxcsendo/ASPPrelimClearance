<%@ Page Language="VB" AutoEventWireup="true" CodeFile="Register.aspx.vb" Inherits="RegisterPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Create Account - PRELIM ASP CLEARANCE</title>
    <link href="Content/site.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
<div class="auth-wrap">
  <div class="auth-shell">
    <div class="auth-hero">
      <div>
        <div class="brand-chip" style="background:rgba(255,255,255,0.2);color:#fff;border-color:rgba(255,255,255,0.35);">Create Account</div>
        <h2>Join the clearance site</h2>
        <p>No email needed. Offline username and password with local security answer.</p>
      </div>
      <div style="opacity:.85;font-size:12px;">Activity #1 - Registration</div>
    </div>
    <div class="glass-card">
      <h1>Sign up</h1>
      <div class="sub">Username, password, and confirm password only.</div>

      <div class="field">
        <label>Username</label>
        <asp:TextBox ID="txtUser" runat="server" CssClass="input" placeholder="Choose a username" />
        <div class="hint-err"><asp:Literal ID="errUser" runat="server" /></div>
      </div>
      <div class="field">
        <label>Password</label>
        <div class="pass-wrap">
          <asp:TextBox ID="txtPass" runat="server" CssClass="input" TextMode="Password" placeholder="Create password" />
          <button type="button" class="eye-btn" onclick="togglePass('<%= txtPass.ClientID %>', this)">SHOW</button>
        </div>
        <div class="hint-err"><asp:Literal ID="errPass" runat="server" /></div>
      </div>
      <div class="field">
        <label>Confirm Password</label>
        <div class="pass-wrap">
          <asp:TextBox ID="txtConfirm" runat="server" CssClass="input" TextMode="Password" placeholder="Confirm password" />
          <button type="button" class="eye-btn" onclick="togglePass('<%= txtConfirm.ClientID %>', this)">SHOW</button>
        </div>
        <div class="hint-err"><asp:Literal ID="errConfirm" runat="server" /></div>
      </div>
      <div class="field">
        <label>Security Answer (offline recovery)</label>
        <asp:TextBox ID="txtAnswer" runat="server" CssClass="input" placeholder="e.g. your city" />
        <div class="hint-err"><asp:Literal ID="errAnswer" runat="server" /></div>
        <div class="auth-note">Question: What city do you live in?</div>
      </div>

      <asp:Button ID="btnCreate" runat="server" Text="Create Account" CssClass="btn btn-primary" OnClick="btnCreate_Click" />
      <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
      <div class="foot-link">Already have an account? <a href="Login.aspx">Sign In here</a></div>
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
