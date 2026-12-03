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
            <label class="mm-label" for="pcVoterPhoto">Voter Photo</label>
            <input type="file" id="pcVoterPhoto" class="pc-file" accept=".jpg,.jpeg,.png,.gif,.webp" />
          </div>
          <div class="pc-actions">
            <button type="button" id="btnGeneratePc" class="btn btn-soft">Generate Profile</button>
          </div>
        </div>
        <div class="msg" id="pcMsg"></div>
      </div>

      <div class="pc-right">
        <div class="pc-kicker">Generated Cards</div>
        <div class="id-duo id-trio">
          <!-- VOTER ID -->
          <div id="pnlProfile" class="vid vid-empty">
            <div class="vid-top">
              <div class="vid-seal">VE</div>
              <div class="vid-head">
                <strong>VOTER ELIGIBILITY</strong>
                <span>Prelim ASP Clearance · Activity #4</span>
              </div>
            </div>

            <div class="vid-body">
              <div class="vid-photo-wrap">
                <img id="imgVoterPhoto" class="vid-photo" alt="Voter photo" style="display:none;" />
                <div class="vid-photo-blank" id="vidPhotoBlank"></div>
              </div>
              <div class="vid-meta">
                <div class="vid-label">FULL NAME</div>
                <div class="vid-name" id="litGenName">—</div>
                <div class="vid-grid">
                  <div>
                    <div class="vid-label">AGE</div>
                    <div class="vid-val" id="litGenAge">—</div>
                  </div>
                  <div>
                    <div class="vid-label">CARD NO.</div>
                    <div class="vid-val" id="litVoterNo">—</div>
                  </div>
                </div>
              </div>
            </div>

            <div class="vid-status-wrap">
              <span id="lblStatus" class="vid-status vid-wait">Generate a profile to fill this card</span>
            </div>

            <div class="vid-foot">
              <span>FOR ACADEMIC DEMO ONLY</span>
              <span>S.Y. 2025–2026</span>
            </div>
          </div>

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

  <script type="text/javascript">
  (function () {
    var nameInput = document.getElementById('<%= txtStudentName.ClientID %>');
    var ageInput = document.getElementById('<%= txtAge.ClientID %>');
    var fileInput = document.getElementById('pcVoterPhoto');
    var btn = document.getElementById('btnGeneratePc');
    var msg = document.getElementById('pcMsg');
    var panel = document.getElementById('pnlProfile');
    var genName = document.getElementById('litGenName');
    var genAge = document.getElementById('litGenAge');
    var voterNo = document.getElementById('litVoterNo');
    var status = document.getElementById('lblStatus');
    var photo = document.getElementById('imgVoterPhoto');
    var blank = document.getElementById('vidPhotoBlank');
    var photoUrl = '';

    function esc(s) {
      return String(s || '').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
    }

    function resetCard() {
      genName.textContent = '—';
      genAge.textContent = '—';
      voterNo.textContent = '—';
      status.textContent = 'Generate a profile to fill this card';
      status.className = 'vid-status vid-wait';
      panel.className = 'vid vid-empty';
      photo.style.display = 'none';
      photo.removeAttribute('src');
      blank.style.display = '';
    }

    function applyPhoto(url) {
      if (url) {
        photo.src = url;
        photo.style.display = '';
        blank.style.display = 'none';
      } else {
        photo.style.display = 'none';
        photo.removeAttribute('src');
        blank.style.display = '';
      }
    }

    if (fileInput) {
      fileInput.addEventListener('change', function () {
        var f = fileInput.files && fileInput.files[0];
        if (!f) { photoUrl = ''; return; }
        if (f.size > 2 * 1024 * 1024) {
          msg.innerHTML = "<span class='err'>Image too large (max 2MB).</span>";
          fileInput.value = '';
          photoUrl = '';
          return;
        }
        var reader = new FileReader();
        reader.onload = function (e) {
          photoUrl = e.target.result;
          msg.innerHTML = '';
        };
        reader.readAsDataURL(f);
      });
    }

    function generate() {
      msg.innerHTML = '';
      var studentName = (nameInput.value || '').replace(/^\s+|\s+$/g, '');
      var age = parseInt((ageInput.value || '').replace(/^\s+|\s+$/g, ''), 10);

      if (!studentName) {
        msg.innerHTML = "<span class='err'>Enter student name.</span>";
        resetCard();
        return;
      }
      if (!isFinite(age) || age < 0 || age > 120) {
        msg.innerHTML = "<span class='err'>Enter a valid age.</span>";
        resetCard();
        return;
      }

      var hash = 0;
      for (var i = 0; i < studentName.length; i++) {
        hash = ((hash << 5) - hash) + studentName.charCodeAt(i);
        hash |= 0;
      }
      var yy = String(new Date().getFullYear()).slice(-2);
      var no = 'VE-' + yy + '-' + String(Math.abs(hash % 10000) + 10000).slice(-4);

      genName.textContent = studentName;
      genAge.textContent = String(age);
      voterNo.textContent = no;
      applyPhoto(photoUrl);

      if (age >= 18) {
        status.textContent = 'Status: Eligible to Vote';
        status.className = 'vid-status vid-ok';
        panel.className = 'vid vid-eligible';
      } else {
        status.textContent = 'Status: Minor';
        status.className = 'vid-status vid-no';
        panel.className = 'vid vid-minor';
      }

      panel.classList.remove('is-in');
      void panel.offsetWidth;
      panel.classList.add('is-in');
    }

    if (btn) btn.addEventListener('click', generate);
  })();
  </script>
</asp:Content>
