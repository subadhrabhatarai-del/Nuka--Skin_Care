<%@ Page Title="Nuka | My orders" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="Nuka__Skincare.MyOrders" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero page-hero-compact"><div class="container"><h1>My orders</h1></div></section>
<section class="container" style="padding-bottom:var(--sec)">
  <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="form-panel">
    <h2>No orders yet</h2><p>Your orders will appear here after checkout.</p><a class="btn btn-line-dark" href="Default.aspx#products">Explore products</a>
  </asp:Panel>
  <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
    <ItemTemplate>
      <article class="form-panel" style="margin-bottom:var(--sec)">
        <h2>Order #<%#: Eval("OrderId") %></h2>
        <p><%#: Eval("OrderDate", "{0:dd MMM yyyy}") %> <span class="chip"><%#: Eval("Status") %></span></p>
        <p>Total: &#8377;<%#: Eval("Total", "{0:N2}") %></p>
        <asp:Repeater ID="rptItems" runat="server">
          <ItemTemplate><p><%#: Eval("ProductName") %> x <%#: Eval("Quantity") %> — &#8377;<%#: Eval("LineTotal", "{0:N2}") %></p></ItemTemplate>
        </asp:Repeater>
      </article>
    </ItemTemplate>
  </asp:Repeater>
</section>
</asp:Content>
