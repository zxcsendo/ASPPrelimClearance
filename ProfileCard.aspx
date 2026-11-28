<%@ Page Title="Profile Card" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ProfileCard.aspx.vb" Inherits="ProfileCardPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="panel panel-plain">
    <div class="panel-head">
      <div>
        <h3>Profile Card</h3>
      </div>
      <span class="act-badge">Activity #4</span>
    </div>

    <div class="pc-split">
      <div class="pc-left">
        <div class="pc-kicker">Generate</div>
        <div class="pc-form">
          <div class="pc-field">
            <label class="mm-label" for="<%= txtStudentName.ClientID %>">Student Name</label>
            <asp:TextBox ID="txtStudentName" runat="server" CssClass="input input-line" placeholder="Enter full name" />
          </div>
          <div class="pc-field pc-field-age">
            <label class="mm-label" for="<%= txtAge.ClientID %>">Age</label>
            <asp:TextBox ID="txtAge" runat="server" CssClass="input input-line" placeholder="e.g. 18" />
          </div>
          <div class="pc-field">
            <label class="mm-label" for="<%= fuVoterPhoto.ClientID %>">Voter Photo</label>
            <asp:FileUpload ID="fuVoterPhoto" runat="server" CssClass="pc-file" accept=".jpg,.jpeg,.png,.gif,.webp" />
          </div>
          <div class="pc-actions">
            <asp:Button ID="btnGenerate" runat="server" Text="Generate Profile" CssClass="btn btn-soft" OnClick="btnGenerate_Click" />
          </div>
        </div>
        <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>
      </div>

      <div class="pc-right">
        <div class="pc-kicker">Generated Cards</div>
        <div class="id-duo id-trio">
          <!-- VOTER ID -->
          <asp:Panel ID="pnlProfile" runat="server" CssClass="vid vid-empty">
            <div class="vid-top">
              <div class="vid-seal">VE</div>
              <div class="vid-head">
                <strong>VOTER ELIGIBILITY</strong>
                <span>Prelim ASP Clearance · Activity #4</span>
              </div>
            </div>

            <div class="vid-body">
              <div class="vid-photo-wrap">
                <asp:Image ID="imgVoterPhoto" runat="server" CssClass="vid-photo" AlternateText="Voter photo" Visible="false" />
                <div class="vid-photo-blank" id="vidPhotoBlank" runat="server"></div>
              </div>
              <div class="vid-meta">
                <div class="vid-label">FULL NAME</div>
                <div class="vid-name"><asp:Literal ID="litGenName" runat="server" Text="—" /></div>
                <div class="vid-grid">
                  <div>
                    <div class="vid-label">AGE</div>
                    <div class="vid-val"><asp:Literal ID="litGenAge" runat="server" Text="—" /></div>
                  </div>
                  <div>
                    <div class="vid-label">CARD NO.</div>
                    <div class="vid-val"><asp:Literal ID="litVoterNo" runat="server" Text="—" /></div>
                  </div>
                </div>
              </div>
            </div>

            <div class="vid-status-wrap">
              <asp:Label ID="lblStatus" runat="server" CssClass="vid-status vid-wait" Text="Generate a profile to fill this card" />
            </div>

            <div class="vid-foot">
              <span>FOR ACADEMIC DEMO ONLY</span>
              <span>S.Y. 2025–2026</span>
            </div>
          </asp:Panel>

          <!-- SCHOOL ID FRONT -->
          <div class="sid sid-front">
            <div class="sid-top">
              <img src="<%= ResolveUrl("~/Content/dcsa-logo.png") %>" alt="DCSA" class="sid-logo" />
              <div class="sid-school">
                <strong>DATAMEX COLLEGE OF<br />SAINT ADELINE</strong>
                <span>Gotaco Bldg., II McArthur Highway,<br />Marulas, Valenzuela City<br />Tel. No.: 82927536</span>
              </div>
            </div>

            <div class="sid-valid">VALID UNTIL S.Y. 2025-2026</div>

            <div class="sid-photo-wrap">
              <asp:Image ID="imgPhoto" runat="server" CssClass="sid-photo" AlternateText="Student photo" />
            </div>

            <div class="sid-fields">
              <div class="sid-row"><span>STUDENT NO.</span><b><asp:Literal ID="litStudent" runat="server" /></b></div>
              <div class="sid-row"><span>NAME</span><b><asp:Literal ID="litName" runat="server" /></b></div>
              <div class="sid-row"><span>COURSE</span><b><asp:Literal ID="litCourse" runat="server" /></b></div>
            </div>

            <div class="sid-sign">
              <div class="sid-sign-line"></div>
              <em>STUDENT'S SIGNATURE</em>
            </div>

            <div class="sid-foot">STUDENT</div>
          </div>

          <!-- SCHOOL ID BACK -->
          <div class="sid sid-back">
            <div class="sid-top sid-top-center">
              <strong>IMPORTANT</strong>
            </div>

            <div class="sid-back-body">
              <p class="sid-rule">This ID is non-transferable and shall be confiscated when used by others.</p>
              <hr class="sid-div" />
              <p class="sid-rule">Wear this ID Card when entering DCSA premises.</p>
              <hr class="sid-div" />
              <div class="sid-block">
                <p>If found please return to:</p>
                <p><b>Gotaco Bldg., II McArthur Highway,<br />Marulas, Valenzuela City</b></p>
                <p>Tel. No.: 82927536</p>
              </div>
              <hr class="sid-div" />
              <div class="sid-block">
                <p>In case of emergency, please notify:</p>
                <p class="sid-em-name"><asp:Literal ID="litEmergency" runat="server" /></p>
                <p><asp:Literal ID="litAddress" runat="server" /></p>
                <p><asp:Literal ID="litContact" runat="server" /></p>
              </div>
              <hr class="sid-div" />
              <div class="sid-official">
                <div class="sid-sign-line"></div>
                <em>AUTHORIZED SIGNATURE</em>
              </div>
            </div>

            <div class="sid-foot">COLLEGE OF SAINT ADELINE</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
