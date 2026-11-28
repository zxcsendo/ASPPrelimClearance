<%@ Page Language="VB" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.vb" Inherits="ForgotPasswordPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Forgot Password - PRELIM ASP CLEARANCE</title>
    <link href="Content/site.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
<div class="auth-wrap">
  <div class="auth-shell">
    <div class="auth-hero">
      <div>
        <div class="brand-chip" style="background:rgba(255,255,255,0.2);color:#fff;border-color:rgba(255,255,255,0.35);">Offline Recovery</div>
        <h2>Forgot Password</h2>
        <p>No email needed. Answer your security question to reset locally.</p>
      </div>
      <div style="opacity:.85;font-size:12px;">Demo answer for joshua: valenzuela</div>
    </div>
    <div class="glass-card">
      <h1>Reset access</h1>
      <div class="sub">Enter username, security answer, and a new password.</div>

      <div class="field">
        <label>Username</label>
        <asp:TextBox ID="txtUser" runat="server" CssClass="input" placeholder="Your username" />
        <div class="hint-err"><asp:Literal ID="errUser" runat="server" /></div>
      </div>
      <div class="field">
        <label>Security Answer</label>
        <asp:TextBox ID="txtAnswer" runat="server" CssClass="input" placeholder="What city do you live in?" />
        <div class="hint-err"><asp:Literal ID="errAnswer" runat="server" /></div>
      </div>
      <div class="field">
        <label>New Password</label>
        <asp:TextBox ID="txtPass" runat="server" CssClass="input" TextMode="Password" placeholder="New password" />
        <div class="hint-err"><asp:Literal ID="errPass" runat="server" /></div>
      </div>

      <asp:Button ID="btnReset" runat="server" Text="Reset Password" CssClass="btn btn-primary" OnClick="btnReset_Click" />
      <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
      <div class="foot-link"><a href="Login.aspx">Back to Login</a></div>
    </div>
  </div>
</div>
</form>
</body>
</html>
