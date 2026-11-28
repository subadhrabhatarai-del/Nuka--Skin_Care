<%@ Page Title="Nuka | Your Bag" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Nuka__Skincare.Cart" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero"><div class="container">
  <span class="eyebrow">Your Nuka selection</span>
  <h1><span class="line"><span>Your bag</span></span></h1>
  <p>Review your items before you continue browsing.</p>
</div></section>
<section class="section"><div class="container cart-wrap">
  <asp:Label ID="lblCartMessage" runat="server" CssClass="msg-ok" />
  <asp:Panel ID="pnlEmpty" runat="server" CssClass="cart-empty" Visible="false">
    <h2>Your bag is waiting</h2><p>Explore the collection and add something you love.</p>
    <a href="Default.aspx#products" class="btn btn-pink">Browse products</a>
  </asp:Panel>
  <asp:Panel ID="pnlCart" runat="server" Visible="false">
    <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
      <HeaderTemplate><div class="cart-list"></HeaderTemplate>
      <ItemTemplate>
        <article class="cart-item">
          <img src='Images/<%# Eval("Image") %>' alt='<%# Eval("Name") %>' />
          <div class="cart-info"><span class="eyebrow"><%# Eval("Category") %></span><h3><%# Eval("Name") %></h3><p>&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %> each</p></div>
          <div class="cart-actions">
            <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Decrease" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Decrease quantity">&#8722;</asp:LinkButton>
            <span class="qty-value"><%# Eval("Quantity") %></span>
            <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Increase" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Increase quantity">+</asp:LinkButton>
            <b class="line-total">&#8377;<%# (Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %></b>
            <asp:LinkButton runat="server" CssClass="remove-link" CommandName="Remove" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false">Remove</asp:LinkButton>
          </div>
        </article>
      </ItemTemplate>
      <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>
    <div class="cart-summary"><span>Estimated total</span><b>&#8377;<asp:Label ID="lblTotal" runat="server" /></b></div>
    <p class="cart-note">Demo cart for project evaluation. Orders and payments are not processed.</p>
    <a href="Default.aspx#products" class="btn btn-outline">Continue browsing</a>
  </asp:Panel>
</div></section>
</asp:Content>
