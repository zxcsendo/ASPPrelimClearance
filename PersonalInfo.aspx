<%@ Page Title="Personal Info" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="PersonalInfo.aspx.vb" Inherits="PersonalInfoPage" %>

<asp:Content ID="HeadExtras" ContentPlaceHolderID="HeadContent" runat="server">
  <style>
    .pi-tabs-wrap { margin-bottom: 18px; }
    .pi-tabs {
      position: relative;
      display: inline-flex; gap: 4px; align-items: center;
      border-bottom: 0; padding: 6px;
      background: #ffffff;
      border: 1px solid #D6CCC2;
      border-radius: 999px;
      box-shadow: 0 12px 28px rgba(80, 55, 40, 0.08);
    }
    .pi-tab-thumb {
      position: absolute;
      top: 6px; left: 6px; height: calc(100% - 12px);
      border-radius: 999px;
      background: #111111;
      box-shadow: 0 10px 20px rgba(0,0,0,0.18);
      transition: transform 360ms cubic-bezier(0.22, 1, 0.36, 1), width 360ms cubic-bezier(0.22, 1, 0.36, 1);
      z-index: 0;
      pointer-events: none;
    }
    .pi-tab {
      position: relative; z-index: 1;
      appearance: none; background: transparent; border: 0; cursor: pointer;
      display: inline-flex; align-items: center; gap: 8px;
      padding: 10px 16px; margin-bottom: 0;
      font-family: "DM Sans", "Segoe UI", sans-serif;
      font-size: 14px; font-weight: 600; color: #555555;
      border-bottom: 0; transition: color .25s ease;
    }
    .pi-tab svg { width: 18px; height: 18px; flex-shrink: 0; }
    .pi-tab:hover { color: #000000; }
    .pi-tab.active { color: #ffffff; font-weight: 700; }
    .pi-tab-panel[hidden] { display: none !important; }
    .pi-tab-panel.is-in {
      animation: tabPanelIn 360ms cubic-bezier(0.22, 1, 0.36, 1) both;
    }
    @keyframes tabPanelIn {
      from { opacity: 0; transform: translateX(18px); }
      to { opacity: 1; transform: translateX(0); }
    }
    #tabPortfolio .folio-flat { margin-top: 10px; }
  </style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <asp:UpdatePanel ID="upPersonal" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
    <ContentTemplate>
  <div class="pi-tabs-wrap">
    <div class="pi-tabs" role="tablist" aria-label="Personal Info sections" id="piTabs">
      <span class="pi-tab-thumb" id="piTabThumb" aria-hidden="true"></span>
      <button type="button" class="pi-tab active" role="tab" aria-selected="true" data-tab="portfolio" id="btnTabPortfolio">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="8" r="3.2"/><path d="M5.5 19.5c1.6-3.2 4-4.8 6.5-4.8s4.9 1.6 6.5 4.8"/></svg>
        Portfolio
      </button>
      <button type="button" class="pi-tab" role="tab" aria-selected="false" data-tab="form" id="btnTabForm">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 4h8a2 2 0 0 1 2 2v14l-6-3-6 3V6a2 2 0 0 1 2-2z"/><path d="M10 9h4"/><path d="M10 13h4"/></svg>
        Personal Information
      </button>
    </div>
  </div>

  <div id="tabPortfolio" class="pi-tab-panel" role="tabpanel">
  <div class="folio folio-flat">
    <!-- Hero -->
    <section class="folio-hero">
      <div class="folio-hero-copy">
        <div class="folio-kicker"><asp:Literal ID="litFolioKicker" runat="server" /></div>
        <h1>Hi, I'm <asp:Literal ID="litFolioName" runat="server" /></h1>
        <p class="folio-bio"><asp:Literal ID="litFolioBio" runat="server" /></p>
        <div class="folio-stats">
          <div><strong>11</strong><span>Projects</span></div>
          <div><strong><asp:Literal ID="litFolioYearStat" runat="server" Text="4th" /></strong><span>Year</span></div>
          <div><strong><asp:Literal ID="litFolioCourseStat" runat="server" Text="BSIT" /></strong><span>Course</span></div>
        </div>
      </div>
      <div class="folio-hero-media">
        <asp:Image ID="imgFolioAvatar" runat="server" CssClass="folio-avatar" AlternateText="Profile photo" />
        <img src="<%= ResolveUrl("~/Content/dcsa-logo.png") %>" alt="Datamex College of Saint Adeline" class="folio-school" />
      </div>
    </section>

    <div class="folio-grid">
      <div class="folio-main">
        <!-- About -->
        <section class="folio-block">
          <div class="folio-label">ABOUT</div>
          <h2>Builder first. Systems second.</h2>
          <p><asp:Literal ID="litFolioAbout" runat="server" /></p>
        </section>

        <!-- Work -->
        <section class="folio-block">
          <div class="folio-label">WORK EXPERIENCE</div>
          <div class="folio-job">
            <img src="<%= ResolveUrl("~/Content/deped-sdo-valenzuela.png") %>" alt="DepEd" class="folio-job-logo" />
            <div>
              <div class="folio-job-top">
                <strong>DepEd Valenzuela SDO</strong>
                <span>Present</span>
              </div>
              <div class="folio-muted">Web Developer Intern</div>
              <p>Building Kiosk Information System, Helpdesk Ticketing, MOOE System, Inventory System, and Project Reach during OJT.</p>
            </div>
          </div>
        </section>

        <!-- SDO projects -->
        <section class="folio-block" id="projects">
          <div class="folio-label">SDO VALENZUELA - COMPLETED PROJECTS</div>
          <div class="folio-row"><div><strong>Kiosk Information System</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>Helpdesk Ticketing</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>MOOE System</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>Inventory System</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>Project Reach</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2026</span></div>
        </section>

        <!-- Personal projects -->
        <section class="folio-block">
          <div class="folio-label">PERSONAL PROJECTS</div>
          <div class="folio-row"><div><strong>E-Commerce System</strong><div class="folio-muted">JavaScript - HTML/CSS - MySQL</div></div><span>2025</span></div>
          <div class="folio-row"><div><strong>Roblox Game</strong><div class="folio-muted">Lua - Roblox Studio</div></div><span>2025</span></div>
          <div class="folio-row"><div><strong>Ghost Chaser (VB10)</strong><div class="folio-muted">Visual Basic (VB10)</div></div><span>2024</span></div>
          <div class="folio-row"><div><strong>Inventory Management System</strong><div class="folio-muted">JavaScript - MySQL</div></div><span>2024</span></div>
          <div class="folio-row"><div><strong>Point of Sale (POS) System</strong><div class="folio-muted">JavaScript - MySQL</div></div><span>2024</span></div>
          <div class="folio-row"><div><strong>Payroll Management System</strong><div class="folio-muted">JavaScript - MySQL</div></div><span>2024</span></div>
        </section>

        <!-- OJT timeline -->
        <section class="folio-block">
          <div class="folio-label">OJT TIMELINE</div>
          <div class="folio-timeline">
            <div><strong>Onboarding &amp; scope</strong><span>Mapped office workflows and clarified requirements for kiosk, helpdesk, and inventory needs.</span></div>
            <div><strong>Kiosk Information System</strong><span>Building public-facing kiosk flows for visitor info and directory-style browsing.</span></div>
            <div><strong>Helpdesk Ticketing</strong><span>Implementing ticket intake, status tracking, and support handoff for internal requests.</span></div>
            <div><strong>MOOE + Inventory + Project Reach</strong><span>Supporting ops systems for expenses, stock tracking, and outreach program records.</span></div>
          </div>
        </section>

        <!-- Responsibilities -->
        <section class="folio-block">
          <div class="folio-label">DAY-TO-DAY RESPONSIBILITIES</div>
          <div class="folio-list">
            <div>Gather requirements from office stakeholders</div>
            <div>Design and build web features for SDO systems</div>
            <div>Wire up forms, tables, and status workflows</div>
            <div>Test flows and iterate based on feedback</div>
            <div>Document usage notes for end users</div>
          </div>
        </section>

        <!-- Education -->
        <section class="folio-block">
          <div class="folio-label">EDUCATION</div>
          <div class="folio-row">
            <div>
              <strong>Bachelor of Science in Information Technology</strong>
              <div class="folio-muted">Datamex College of Saint Adeline - <asp:Literal ID="litFolioEducation" runat="server" /></div>
            </div>
            <span>2023 - Present</span>
          </div>
        </section>

        <!-- Certifications -->
        <section class="folio-block">
          <div class="folio-label">CERTIFICATIONS</div>
          <div class="folio-list">
            <div><strong>IT Fundamentals</strong><span class="folio-muted">Networking, hardware, and operating systems.</span></div>
            <div><strong>Web Development</strong><span class="folio-muted">HTML, CSS, JavaScript.</span></div>
            <div><strong>Data &amp; Systems Training</strong><span class="folio-muted">Data Analysis, Database Design, and System Development.</span></div>
          </div>
        </section>

        <!-- Testimonial -->
        <section class="folio-block" id="contact">
          <div class="folio-label">TESTIMONIAL</div>
          <blockquote>“Joshua is dependable and quick to turn requirements into usable features. Clear communicator and easy to work with.”</blockquote>
          <div class="folio-muted">Supervisor name - Placeholder - DepEd Valenzuela SDO</div>
        </section>

        <!-- Notes -->
        <section class="folio-block">
          <div class="folio-label">NOTES</div>
          <h2>Build notes</h2>
          <p class="folio-muted" style="margin-bottom:12px;">Short writeups from OJT systems and personal builds.</p>
          <div class="folio-row"><div><strong>How I'm building the SDO kiosk</strong><div class="folio-muted">Public directory flows and visitor-facing screens.</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>Helpdesk ticket status loops</strong><div class="folio-muted">Intake, tracking, and handoff patterns for office support.</div></div><span>2026</span></div>
          <div class="folio-row"><div><strong>VB10 to web clearance UI</strong><div class="folio-muted">Glossy ASP.NET website for Sir Norms prelim activities.</div></div><span>2026</span></div>
        </section>

        <section class="folio-block folio-cta">
          <strong>Open to full-time / freelance roles after OJT</strong>
          <p class="folio-muted">Currently finishing OJT at DepEd Valenzuela SDO. Let's talk about roles, freelance, or collabs after.</p>
        </section>
      </div>

      <aside class="folio-side">
        <section class="folio-side-block">
          <div class="folio-label">STACK</div>
          <h3>Languages, databases, tools, and deploy targets.</h3>
          <div class="skill-bars">
            <div><span>JavaScript / React / HTML / CSS</span><b>88%</b><i style="width:88%"></i></div>
            <div><span>PHP / Laravel</span><b>84%</b><i style="width:84%"></i></div>
            <div><span>Full-Stack Development</span><b>85%</b><i style="width:85%"></i></div>
            <div><span>Database Management</span><b>82%</b><i style="width:82%"></i></div>
            <div><span>Java &amp; Visual Basic</span><b>80%</b><i style="width:80%"></i></div>
            <div><span>Lua (Roblox Scripting)</span><b>78%</b><i style="width:78%"></i></div>
          </div>
        </section>

        <section class="folio-side-block">
          <div class="folio-label">LANGUAGES</div>
          <div class="chip-wrap">
            <span class="chip">JavaScript</span><span class="chip">React JS</span><span class="chip">HTML5 &amp; CSS3</span>
            <span class="chip">PHP</span><span class="chip">Laravel</span><span class="chip">Java</span>
            <span class="chip">Visual Basic (VB10)</span><span class="chip">Lua</span>
          </div>
        </section>

        <section class="folio-side-block">
          <div class="folio-label">DATABASES</div>
          <div class="chip-wrap">
            <span class="chip">MySQL</span><span class="chip">Firebase</span><span class="chip">Supabase</span>
            <span class="chip">Convex</span><span class="chip">SQL Server (SSMS)</span>
          </div>
        </section>

        <section class="folio-side-block">
          <div class="folio-label">TOOLS / IDE</div>
          <div class="chip-wrap">
            <span class="chip">VS Code</span><span class="chip">Cursor</span><span class="chip">Antigravity</span>
            <span class="chip">Visual Studio</span><span class="chip">Git &amp; GitHub</span>
            <span class="chip">ChatGPT</span><span class="chip">Claude</span>
          </div>
        </section>

        <section class="folio-side-block">
          <div class="folio-label">DEPLOYMENT</div>
          <div class="chip-wrap">
            <span class="chip">Vercel</span><span class="chip">Netlify</span><span class="chip">GitHub Pages</span>
            <span class="chip">InfinityFree</span><span class="chip">VPS KVM2</span>
          </div>
        </section>

        <section class="folio-side-block">
          <div class="folio-label">USING NOW</div>
          <div class="chip-wrap">
            <span class="chip">React JS</span><span class="chip">PHP</span><span class="chip">Git</span>
            <span class="chip">Convex</span><span class="chip">Laravel</span><span class="chip">ChatGPT</span><span class="chip">Claude</span>
          </div>
          <div class="folio-label" style="margin-top:14px;">ALSO</div>
          <p class="folio-muted">JavaScript, Java, VB10, Lua, Firebase, Supabase, Cursor, Antigravity.</p>
        </section>

        <section class="folio-side-block folio-contact-card">
          <div class="folio-label">QUICK DETAILS</div>
          <p><strong>Full name</strong> <asp:Literal ID="litQdName" runat="server" /></p>
          <p><strong>Age</strong> <asp:Literal ID="litQdAge" runat="server" /></p>
          <p><strong>Gender</strong> <asp:Literal ID="litQdGender" runat="server" /></p>
          <p><strong>Birthday</strong> <asp:Literal ID="litQdBirthday" runat="server" /></p>
          <p><strong>Course</strong> <asp:Literal ID="litQdCourse" runat="server" /></p>
          <p><strong>Year level</strong> <asp:Literal ID="litQdYear" runat="server" /></p>
          <p><strong>Student No.</strong> <asp:Literal ID="litQdStudent" runat="server" /></p>
          <p><strong>Contact</strong> <asp:Literal ID="litQdContact" runat="server" /></p>
          <p><strong>Email</strong> <asp:Literal ID="litQdEmail" runat="server" /></p>
          <p><strong>Nationality</strong> <asp:Literal ID="litQdNationality" runat="server" /></p>
          <p><strong>Guardian</strong> <asp:Literal ID="litQdGuardian" runat="server" /></p>
          <p><strong>Address</strong> <asp:Literal ID="litQdAddress" runat="server" /></p>
        </section>
      </aside>
    </div>
  </div>
  </div>

  <div id="tabForm" class="pi-tab-panel" hidden>
    <div class="folio folio-flat pi-form-folio">
      <section class="folio-hero pi-form-hero">
        <div class="folio-hero-copy">
          <div class="folio-kicker">ACTIVITY #2 · ASP PERSONAL INFORMATION FORM</div>
          <h1>Update your details</h1>
          <p class="folio-bio">Fill out at least 10 fields, then submit. Your results show as a table on the right — and your Portfolio updates automatically.</p>
        </div>
        <div class="pi-photo-line">
          <asp:Image ID="imgPhoto" runat="server" CssClass="pi-form-avatar" AlternateText="Profile photo" />
          <div class="pi-photo-meta">
            <div class="folio-label">Profile photo</div>
            <asp:FileUpload ID="fuPhoto" runat="server" CssClass="pi-file" />
            <div class="folio-muted" style="font-size:12px;margin-top:8px;">JPG, PNG, GIF, or WEBP · max 2MB</div>
          </div>
        </div>
      </section>

      <div class="folio-grid pi-form-grid">
        <div class="folio-main">
          <section class="folio-block">
            <div class="folio-label">NAME</div>
            <div class="grid-2">
              <div class="field">
                <label>1. First name</label>
                <asp:TextBox ID="txtFirstName" runat="server" CssClass="input line-input" placeholder="Joshua" />
              </div>
              <div class="field">
                <label>2. Middle name</label>
                <asp:TextBox ID="txtMiddleName" runat="server" CssClass="input line-input" placeholder="Optional" />
              </div>
              <div class="field">
                <label>3. Last name</label>
                <asp:TextBox ID="txtLastName" runat="server" CssClass="input line-input" placeholder="Trajano" />
              </div>
              <div class="field">
                <label>4. Nickname</label>
                <asp:TextBox ID="txtNickname" runat="server" CssClass="input line-input" placeholder="Josh" />
              </div>
            </div>
          </section>

          <section class="folio-block">
            <div class="folio-label">PERSONAL</div>
            <div class="grid-2">
              <div class="field">
                <label>5. Age</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="input line-input" placeholder="19" />
              </div>
              <div class="field">
                <label>6. Gender</label>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="input line-input">
                  <asp:ListItem Text="Select gender" Value="" />
                  <asp:ListItem Text="Male" Value="Male" />
                  <asp:ListItem Text="Female" Value="Female" />
                  <asp:ListItem Text="Prefer not to say" Value="Prefer not to say" />
                </asp:DropDownList>
              </div>
              <div class="field">
                <label>7. Birthday</label>
                <asp:TextBox ID="txtBirthday" runat="server" CssClass="input line-input" TextMode="Date" />
              </div>
              <div class="field">
                <label>8. Nationality</label>
                <asp:TextBox ID="txtNationality" runat="server" CssClass="input line-input" placeholder="Filipino" />
              </div>
            </div>
          </section>

          <section class="folio-block">
            <div class="folio-label">SCHOOL</div>
            <div class="grid-2">
              <div class="field">
                <label>9. Student number</label>
                <asp:TextBox ID="txtStudentNo" runat="server" CssClass="input line-input" placeholder="1440" />
              </div>
              <div class="field">
                <label>10. Course &amp; section</label>
                <asp:TextBox ID="txtCourse" runat="server" CssClass="input line-input" placeholder="BSIT 4A" />
              </div>
              <div class="field">
                <label>11. Year level</label>
                <asp:DropDownList ID="ddlYearLevel" runat="server" CssClass="input line-input">
                  <asp:ListItem Text="Select year level" Value="" />
                  <asp:ListItem Text="1st Year" Value="1st Year" />
                  <asp:ListItem Text="2nd Year" Value="2nd Year" />
                  <asp:ListItem Text="3rd Year" Value="3rd Year" />
                  <asp:ListItem Text="4th Year" Value="4th Year" />
                </asp:DropDownList>
              </div>
              <div class="field">
                <label>12. Guardian / parent name</label>
                <asp:TextBox ID="txtGuardian" runat="server" CssClass="input line-input" placeholder="Guardian full name" />
              </div>
            </div>
          </section>

          <section class="folio-block">
            <div class="folio-label">CONTACT</div>
            <div class="grid-2">
              <div class="field">
                <label>13. Contact number</label>
                <asp:TextBox ID="txtContact" runat="server" CssClass="input line-input" placeholder="09XXXXXXXXX" />
              </div>
              <div class="field">
                <label>14. Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input line-input" placeholder="you@email.com" />
              </div>
            </div>
            <div class="field" style="margin-top:4px;">
              <label>15. Address</label>
              <asp:TextBox ID="txtAddress" runat="server" CssClass="input line-input" placeholder="House no., street, city" />
            </div>
          </section>

          <section class="folio-block" style="border-bottom:0;">
            <div class="actions" style="margin-top:0;">
              <asp:Button ID="btnSave" runat="server" Text="Submit Information" CssClass="btn btn-ink" OnClick="btnSave_Click" style="width:auto;min-width:200px;padding:0 22px;" />
              <asp:Button ID="btnClear" runat="server" Text="Clear form" CssClass="btn btn-ghost" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
            <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
          </section>
        </div>

        <aside class="folio-side">
          <section class="folio-side-block">
            <div class="folio-label">RESULTS TABLE</div>
            <h3 style="font-family:'Fraunces',Georgia,serif;font-size:22px;letter-spacing:-0.02em;margin-bottom:6px;">Submitted info</h3>
            <p class="folio-muted" style="font-size:13px;margin-bottom:14px;line-height:1.45;">Displayed as a table after you submit.</p>
            <asp:Panel ID="pnlResults" runat="server" Visible="false">
              <div class="pi-table-wrap">
                <asp:Literal ID="litResultsTable" runat="server" />
              </div>
            </asp:Panel>
            <asp:Panel ID="pnlEmpty" runat="server" Visible="true" CssClass="pi-empty">
              No results yet. Fill the form and click <strong>Submit Information</strong>.
            </asp:Panel>
          </section>
        </aside>
      </div>
    </div>
  </div>

<asp:HiddenField ID="hfStayOnForm" runat="server" Value="" />
    </ContentTemplate>
    <Triggers>
      <asp:PostBackTrigger ControlID="btnSave" />
    </Triggers>
  </asp:UpdatePanel>

<script type="text/javascript">
(function () {
  var tabKeep = "portfolio";
  var resizeBound = false;

  function moveThumb(wrap, thumb, active) {
    if (!wrap || !thumb || !active) return;
    var wr = wrap.getBoundingClientRect();
    var ar = active.getBoundingClientRect();
    thumb.style.width = ar.width + "px";
    thumb.style.transform = "translateX(" + (ar.left - wr.left - 6) + "px)";
  }

  function syncFolioHeights() {
    if (window.matchMedia && window.matchMedia("(max-width: 900px)").matches) {
      document.querySelectorAll(".folio-main").forEach(function (main) {
        main.style.height = "";
        main.style.maxHeight = "";
      });
      return;
    }
    document.querySelectorAll(".folio-grid").forEach(function (grid) {
      if (grid.offsetParent === null) return;
      var main = grid.querySelector(".folio-main");
      var side = grid.querySelector(".folio-side");
      if (!main || !side) return;
      main.style.height = "";
      main.style.maxHeight = "";
      var h = Math.round(side.getBoundingClientRect().height);
      if (h > 0) {
        main.style.height = h + "px";
        main.style.maxHeight = h + "px";
      }
    });
  }

  function initPi() {
    var wrap = document.getElementById("piTabs");
    var thumb = document.getElementById("piTabThumb");
    var tabs = document.querySelectorAll(".pi-tab");
    var portfolio = document.getElementById("tabPortfolio");
    var form = document.getElementById("tabForm");
    var stay = document.querySelector('[id$="hfStayOnForm"]');
    if (!wrap || !portfolio || !form) return;

    function show(name) {
      tabKeep = name;
      var isForm = name === "form";
      portfolio.hidden = isForm;
      form.hidden = !isForm;
      var active = null;
      tabs.forEach(function (t) {
        var on = t.getAttribute("data-tab") === name;
        t.classList.toggle("active", on);
        t.setAttribute("aria-selected", on ? "true" : "false");
        if (on) active = t;
      });
      moveThumb(wrap, thumb, active);
      var panel = isForm ? form : portfolio;
      if (panel) {
        panel.classList.remove("is-in");
        void panel.offsetWidth;
        panel.classList.add("is-in");
      }
      requestAnimationFrame(function () {
        syncFolioHeights();
        requestAnimationFrame(syncFolioHeights);
      });
    }

    if (!wrap.getAttribute("data-bound")) {
      wrap.setAttribute("data-bound", "1");
      tabs.forEach(function (t) {
        t.addEventListener("click", function () { show(t.getAttribute("data-tab")); });
      });
    }

    var initial = (stay && stay.value === "1") ? "form" : tabKeep;
    if (stay) stay.value = "";
    try { localStorage.removeItem("piActiveTab"); } catch (e) {}
    show(initial);
  }

  function boot() { initPi(); }

  if (window.Sys && Sys.Application) {
    Sys.Application.add_load(boot);
  } else if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", boot);
  } else {
    boot();
  }

  if (!resizeBound) {
    resizeBound = true;
    window.addEventListener("resize", function () {
      var wrap = document.getElementById("piTabs");
      var thumb = document.getElementById("piTabThumb");
      var active = document.querySelector(".pi-tab.active");
      moveThumb(wrap, thumb, active);
      syncFolioHeights();
    });
    window.addEventListener("load", syncFolioHeights);
  }
})();
</script>
</asp:Content>