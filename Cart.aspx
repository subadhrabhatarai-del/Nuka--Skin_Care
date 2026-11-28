<%@ Page Title="Nuka | Your Bag" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Nuka__Skincare.Cart" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="cart-page">
<section class="page-hero cart-hero"><div class="container">
  <span class="eyebrow">The Nuka edit</span>
  <h1><span class="line"><span>Your bag</span></span></h1>
  <p>A considered look at the pieces you have selected.</p>
</div></section>
<section class="section cart-section"><div class="container cart-wrap">
  <asp:Label ID="lblCartMessage" runat="server" CssClass="msg-ok" role="status" aria-live="polite" />
  <asp:Panel ID="pnlEmpty" runat="server" CssClass="cart-empty" Visible="false">
    <span class="eyebrow">A fresh start</span><h2>Your bag is waiting</h2><p>Explore the Nuka concept collection and add an item to your bag.</p>
    <a href="Default.aspx#products" class="btn btn-pink">Explore the collection</a>
  </asp:Panel>
  <asp:Panel ID="pnlCart" runat="server" Visible="false">
    <div class="cart-layout">
    <div class="cart-main">
      <div class="cart-list-heading"><span>Selection</span><span>Product details</span><span>Quantity &amp; price</span></div>
    <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
      <HeaderTemplate><div class="cart-list"></HeaderTemplate>
      <ItemTemplate>
        <article class="cart-item">
          <img src='Images/<%# Eval("Image") %>' alt='<%# Eval("Name") %>' />
          <div class="cart-info"><span class="eyebrow"><%# Eval("Category") %></span><h3><%# Eval("Name") %></h3><p class="cart-unit-price">&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %> <span>per item</span></p></div>
          <div class="cart-actions">
            <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Decrease" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Decrease quantity">&#8722;</asp:LinkButton>
            <span class="qty-value"><%# Eval("Quantity") %></span>
            <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Increase" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Increase quantity">+</asp:LinkButton>
            <b class="line-total"><span>Line total</span>&#8377;<%# (Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %></b>
            <asp:LinkButton runat="server" CssClass="remove-link" CommandName="Remove" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false">Remove</asp:LinkButton>
          </div>
        </article>
      </ItemTemplate>
      <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>
    </div>
    <aside class="cart-order-card" aria-label="Order summary">
      <span class="eyebrow">Your summary</span><h2>Order details</h2>
      <div class="cart-summary-row"><span>Subtotal</span><b>&#8377;<asp:Label ID="lblSubtotal" runat="server" /></b></div>
      <div class="cart-summary cart-total"><span>Estimated total</span><b>&#8377;<asp:Label ID="lblTotal" runat="server" /></b></div>
      <p class="cart-note">Demo cart for project evaluation. Orders and payments are not processed.</p>
      <a href="Default.aspx#products" class="btn btn-outline cart-continue">Continue shopping</a>
    </aside>
    </div>
  </asp:Panel>
</div></section>
</div>
</asp:Content>
