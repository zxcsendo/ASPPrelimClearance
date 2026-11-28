<%@ Page Title="Personal Info" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="PersonalInfo.aspx.vb" Inherits="PersonalInfoPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="folio folio-flat">
    <!-- Hero -->
    <section class="folio-hero">
      <div class="folio-hero-copy">
        <div class="folio-kicker">4TH-YEAR BSIT STUDENT - DATAMEX COLLEGE OF SAINT ADELINE - DEPED VALENZUELA SDO</div>
        <h1>Hi, I'm Joshua Trajano</h1>
        <p class="folio-bio">Full-stack developer building business systems, web apps, and games. Currently a Web Developer Intern at DepEd Valenzuela SDO.</p>
        <div class="folio-stats">
          <div><strong>11</strong><span>Projects</span></div>
          <div><strong>4th</strong><span>Year BSIT</span></div>
          <div><strong>2027</strong><span>Expected grad</span></div>
        </div>
      </div>
      <div class="folio-hero-media">
        <img src="<%= ResolveUrl("~/Content/joshua-profile.png") %>" alt="Joshua Trajano" class="folio-avatar" />
        <img src="<%= ResolveUrl("~/Content/dcsa-logo.png") %>" alt="Datamex College of Saint Adeline" class="folio-school" />
      </div>
    </section>

    <div class="folio-grid">
      <div class="folio-main">
        <!-- About -->
        <section class="folio-block">
          <div class="folio-label">ABOUT</div>
          <h2>Builder first. Systems second.</h2>
          <p>Joshua Trajano - 4th Year Undergraduate in Bachelor of Science in Information Technology at Datamex College of Saint Adeline. Currently a Web Developer Intern at DepEd Valenzuela SDO.</p>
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
              <div class="folio-muted">Datamex College of Saint Adeline - 4th Year Undergraduate</div>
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
          <p><strong>Age</strong> 19</p>
          <p><strong>Course</strong> BSIT 4A</p>
          <p><strong>Student No.</strong> 1440</p>
          <p><strong>Contact</strong> 09349297178</p>
          <p><strong>Address</strong> 5225 Demetillo st. Valenzuela City</p>
        </section>
      </aside>
    </div>
  </div>
</asp:Content>
