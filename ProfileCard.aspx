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
        <div class="pc-kicker">Live preview</div>
        <div class="pc-form">
          <div class="pc-field">
            <label class="mm-label" for="<%= txtStudentName.ClientID %>">Student Name</label>
            <asp:TextBox ID="txtStudentName" runat="server" CssClass="input pc-input" placeholder="Enter full name" autocomplete="name" />
          </div>
          <div class="pc-field pc-field-age">
            <label class="mm-label" for="<%= txtAge.ClientID %>">Age</label>
            <asp:TextBox ID="txtAge" runat="server" CssClass="input pc-input" placeholder="e.g. 18" inputmode="numeric" autocomplete="off" />
          </div>
          <div class="pc-field">
            <label class="mm-label" for="<%= txtStudentNo.ClientID %>">Student No.</label>
            <asp:TextBox ID="txtStudentNo" runat="server" CssClass="input pc-input" placeholder="e.g. 1440" />
          </div>
          <div class="pc-field">
            <label class="mm-label" for="<%= txtSchool.ClientID %>">School</label>
            <asp:TextBox ID="txtSchool" runat="server" CssClass="input pc-input" placeholder="School name" />
          </div>
          <div class="pc-field">
            <label class="mm-label" for="pcVoterPhoto">Voter Photo</label>
            <label class="pc-file-btn" for="pcVoterPhoto">
              <span class="pc-file-title" id="pcFileLabel">Choose photo</span>
            </label>
            <input type="file" id="pcVoterPhoto" class="pc-file-native" accept=".jpg,.jpeg,.png,.gif,.webp" />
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
                <div class="vid-label">SCHOOL</div>
                <div class="vid-val" id="litGenSchool">—</div>
                <div class="vid-grid">
                  <div>
                    <div class="vid-label">AGE</div>
                    <div class="vid-val" id="litGenAge">—</div>
                  </div>
                  <div>
                    <div class="vid-label">STUDENT NO.</div>
                    <div class="vid-val" id="litGenStudentNo">—</div>
                  </div>
                  <div>
                    <div class="vid-label">CARD NO.</div>
                    <div class="vid-val" id="litVoterNo">—</div>
                  </div>
                </div>
              </div>
            </div>

            <div class="vid-status-wrap">
              <span id="lblStatus" class="vid-status vid-wait">Type age to check eligibility</span>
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
    var studentNoInput = document.getElementById('<%= txtStudentNo.ClientID %>');
    var schoolInput = document.getElementById('<%= txtSchool.ClientID %>');
    var fileInput = document.getElementById('pcVoterPhoto');
    var fileLabel = document.getElementById('pcFileLabel');
    var msg = document.getElementById('pcMsg');
    var panel = document.getElementById('pnlProfile');
    var genName = document.getElementById('litGenName');
    var genAge = document.getElementById('litGenAge');
    var genSchool = document.getElementById('litGenSchool');
    var genStudentNo = document.getElementById('litGenStudentNo');
    var voterNo = document.getElementById('litVoterNo');
    var status = document.getElementById('lblStatus');
    var photo = document.getElementById('imgVoterPhoto');
    var blank = document.getElementById('vidPhotoBlank');
    var photoUrl = '';
    var lastKey = '';

    function trim(v) {
      return String(v || '').replace(/^\s+|\s+$/g, '');
    }

    function fillPartial(studentName, age, studentNo, school) {
      genName.textContent = studentName || '—';
      genAge.textContent = (age != null && isFinite(age)) ? String(age) : '—';
      genStudentNo.textContent = studentNo || '—';
      genSchool.textContent = school || '—';
      voterNo.textContent = studentName ? voterNumber(studentName) : '—';
    }

    function resetCard(waitText) {
      status.textContent = waitText || 'Type age to check eligibility';
      status.className = 'vid-status vid-wait';
      panel.className = 'vid vid-empty';
      applyPhoto(photoUrl);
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

    function voterNumber(studentName) {
      var hash = 0;
      for (var i = 0; i < studentName.length; i++) {
        hash = ((hash << 5) - hash) + studentName.charCodeAt(i);
        hash |= 0;
      }
      var yy = String(new Date().getFullYear()).slice(-2);
      return 'VE-' + yy + '-' + String(Math.abs(hash % 10000) + 10000).slice(-4);
    }

    function refresh() {
      msg.innerHTML = '';
      var studentName = trim(nameInput && nameInput.value);
      var ageRaw = trim(ageInput && ageInput.value);
      var studentNo = trim(studentNoInput && studentNoInput.value);
      var school = trim(schoolInput && schoolInput.value);
      var age = parseInt(ageRaw, 10);

      if (!ageRaw) {
        resetCard(studentName ? 'Type age to check eligibility' : 'Enter name and age');
        fillPartial(studentName, null, studentNo, school);
        lastKey = '';
        return;
      }

      if (!isFinite(age) || age < 0 || age > 120) {
        msg.innerHTML = "<span class='err'>Enter a valid age (0–120).</span>";
        resetCard('Enter a valid age');
        fillPartial(studentName, null, studentNo, school);
        lastKey = '';
        return;
      }

      if (!studentName) {
        msg.innerHTML = "<span class='err'>Enter student name.</span>";
        resetCard('Enter student name');
        fillPartial('', age, studentNo, school);
        lastKey = '';
        return;
      }

      var key = [studentName, age, studentNo, school, photoUrl ? '1' : '0'].join('|');
      fillPartial(studentName, age, studentNo, school);
      applyPhoto(photoUrl);

      if (age >= 18) {
        status.textContent = 'Status: Eligible to Vote';
        status.className = 'vid-status vid-ok';
        panel.className = 'vid vid-eligible';
      } else {
        status.textContent = 'Status: Not Eligible (Minor)';
        status.className = 'vid-status vid-no';
        panel.className = 'vid vid-minor';
      }

      if (key !== lastKey) {
        panel.classList.remove('is-in');
        void panel.offsetWidth;
        panel.classList.add('is-in');
        lastKey = key;
      }
    }

    if (fileInput) {
      fileInput.addEventListener('change', function () {
        var f = fileInput.files && fileInput.files[0];
        if (!f) {
          photoUrl = '';
          if (fileLabel) fileLabel.textContent = 'Choose photo';
          refresh();
          return;
        }
        if (f.size > 2 * 1024 * 1024) {
          msg.innerHTML = "<span class='err'>Image too large (max 2MB).</span>";
          fileInput.value = '';
          photoUrl = '';
          if (fileLabel) fileLabel.textContent = 'Choose photo';
          refresh();
          return;
        }
        var reader = new FileReader();
        reader.onload = function (e) {
          photoUrl = e.target.result;
          if (fileLabel) fileLabel.textContent = f.name;
          msg.innerHTML = '';
          refresh();
        };
        reader.readAsDataURL(f);
      });
    }

    if (nameInput) nameInput.addEventListener('input', refresh);
    if (ageInput) ageInput.addEventListener('input', refresh);
    if (studentNoInput) studentNoInput.addEventListener('input', refresh);
    if (schoolInput) schoolInput.addEventListener('input', refresh);
    refresh();
  })();
  </script>
</asp:Content>
