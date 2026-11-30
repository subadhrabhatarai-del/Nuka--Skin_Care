<%@ Page Title="Nuka | Order placed" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="Nuka__Skincare.OrderSuccess" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero page-hero-compact" aria-labelledby="order-title">
  <div class="container">
    <h1 id="order-title" class="page-title" data-hero-title><asp:Literal ID="litOrderHeading" runat="server" Mode="Encode" /></h1>
    <p class="page-lede" data-hero-fade>Your order is confirmed. Thank you for choosing Nuka.</p>
  </div>
</section>

<section class="cart-section">
  <div class="container">
    <div class="cart-summary" aria-label="Order details">
      <h2>Order details</h2>
      <asp:Repeater ID="rptOrderItems" runat="server">
        <ItemTemplate>
          <article class="cart-item">
            <div class="cart-info">
              <h3><%#: Eval("ProductName") %></h3>
              <p>Quantity: <%#: Eval("Quantity") %></p>
            </div>
            <b class="line-total">&#8377;<%#: Eval("LineTotal", "{0:0.00}") %></b>
          </article>
        </ItemTemplate>
      </asp:Repeater>
      <div class="sum-row sum-total"><span>Total</span><b>&#8377;<asp:Literal ID="litOrderTotal" runat="server" Mode="Encode" /></b></div>
      <a href="Default.aspx#products" class="btn btn-solid"><span>Shop the collection</span></a>
    </div>
  </div>
</section>
</asp:Content>
