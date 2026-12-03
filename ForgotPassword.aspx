<%@ Page Language="VB" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.vb" Inherits="ForgotPasswordPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Forgot Password - PRELIM ASP CLEARANCE</title>
    <link href="Content/site.css?v=ui53" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
<div class="auth-wrap page-motion">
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

  <div class="floatnav-wrap">
    <nav class="floatnav" aria-label="Main">
      <a class="nav-item active" href="Login.aspx" title="Registration">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="M10 17l5-5-5-5"/><path d="M15 12H3"/></svg>
        </span>
        <span class="nav-lbl">Registration</span>
      </a>
      <a class="nav-item" href="PersonalInfo.aspx" title="Personal Info">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M14 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8z"/><path d="M14 3v5h5"/><path d="M9 13h6"/><path d="M9 17h4"/></svg>
        </span>
        <span class="nav-lbl">Info</span>
      </a>
      <a class="nav-item" href="Calculator.aspx" title="Calculator">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="2.5" width="16" height="19" rx="2"/><path d="M8 7h8"/><path d="M8 12h.01"/><path d="M12 12h.01"/><path d="M16 12h.01"/><path d="M8 16h.01"/><path d="M12 16h.01"/><path d="M16 16h.01"/></svg>
        </span>
        <span class="nav-lbl">Calculator</span>
      </a>
      <a class="nav-item" href="ProfileCard.aspx" title="Profile Card">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="5" width="18" height="14" rx="2"/><circle cx="9" cy="12" r="2.2"/><path d="M14 10.5h4"/><path d="M14 13.5h4"/></svg>
        </span>
        <span class="nav-lbl">Card</span>
      </a>
      <a class="nav-item" href="Ordering.aspx" title="Ordering">
        <span class="nav-ico" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M6 7h15l-1.4 8.2a2 2 0 0 1-2 1.8H9a2 2 0 0 1-2-1.6L5 3H2"/><circle cx="9" cy="20" r="1.4"/><circle cx="18" cy="20" r="1.4"/></svg>
        </span>
        <span class="nav-lbl">Ordering</span>
      </a>
    </nav>
  </div>
<script src="Content/motion.js?v=3"></script>
</form>
</body>
</html>
