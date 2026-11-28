<%@ Page Title="Database Browser" Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="DbBrowser.aspx.vb" Inherits="DbBrowserPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="dbb">
    <div class="dbb-top">
      <div>
        <p class="dbb-kicker">SQL Server · SSMS-style viewer</p>
        <h3>Database Browser</h3>
        <p class="dbb-sub"><asp:Literal ID="litConn" runat="server" /></p>
      </div>
      <asp:Button ID="btnRefresh" runat="server" Text="Refresh" CssClass="btn btn-ghost" OnClick="btnRefresh_Click" />
    </div>

    <div class="msg"><asp:Literal ID="litMsg" runat="server" /></div>

    <div class="dbb-layout">
      <aside class="dbb-side">
        <div class="dbb-side-title">Tables</div>
        <asp:Repeater ID="rptTables" runat="server" OnItemCommand="rptTables_ItemCommand">
          <ItemTemplate>
            <asp:LinkButton ID="btnTable" runat="server"
              CssClass='<%# TableCss(Eval("Name")) %>'
              CommandName="Open"
              CommandArgument='<%# Eval("Name") %>'><%# Eval("Name") %></asp:LinkButton>
          </ItemTemplate>
        </asp:Repeater>
      </aside>

      <section class="dbb-main">
        <div class="dbb-main-head">
          <h4><asp:Literal ID="litTable" runat="server" Text="Select a table" /></h4>
          <span class="dbb-count"><asp:Literal ID="litCount" runat="server" /></span>
        </div>

        <div class="dbb-scroll">
          <asp:GridView ID="gvData" runat="server" CssClass="dbb-grid" AutoGenerateColumns="true"
            GridLines="None" EmptyDataText="No rows in this table." />
        </div>
      </section>
    </div>
  </div>
</asp:Content>
