<%@ Page Title="Nuka | Your Bag" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Nuka__Skincare.Cart" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="cart-page">

  <section class="page-hero page-hero-compact" aria-labelledby="cart-title">
    <div class="container">
      <h1 id="cart-title" class="page-title" data-hero-title>Your bag</h1>
      <p class="page-lede" data-hero-fade>Everything you have picked so far, in one place.</p>
    </div>
  </section>

  <section class="cart-section">
    <div class="container cart-wrap">
      <asp:Label ID="lblCartMessage" runat="server" CssClass="msg-ok" role="status" aria-live="polite" />

      <asp:Panel ID="pnlEmpty" runat="server" CssClass="cart-empty" Visible="false">
        <h2>Your bag is empty</h2>
        <p>Add a serum, a mask or a lipstick and it will show up here.</p>
        <a href="Default.aspx#products" class="btn btn-solid"><span>Browse the collection</span></a>
      </asp:Panel>

      <asp:Panel ID="pnlCart" runat="server" Visible="false">
        <div class="cart-layout">
          <div class="cart-main">
            <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
              <HeaderTemplate><div class="cart-list"></HeaderTemplate>
              <ItemTemplate>
                <article class="cart-item">
                  <img src='Images/<%# Eval("Image") %>' alt='<%#: Eval("Name") %>' />
                  <div class="cart-info">
                    <span class="cart-cat"><%#: Eval("Category") %></span>
                    <h3><%#: Eval("Name") %></h3>
                    <p class="cart-unit-price">&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0.00") %> each</p>
                  </div>
                  <div class="cart-actions">
                    <div class="qty">
                      <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Decrease" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Decrease quantity">&#8722;</asp:LinkButton>
                      <span class="qty-value"><%# Eval("Quantity") %></span>
                      <asp:LinkButton runat="server" CssClass="qty-btn" CommandName="Increase" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label="Increase quantity">+</asp:LinkButton>
                    </div>
                    <b class="line-total">&#8377;<%# (Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %></b>
                    <asp:LinkButton runat="server" CssClass="remove-link" CommandName="Remove" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false">Remove</asp:LinkButton>
                  </div>
                </article>
              </ItemTemplate>
              <FooterTemplate></div></FooterTemplate>
            </asp:Repeater>
          </div>

          <aside class="cart-summary" aria-label="Order summary">
            <h2>Order details</h2>
            <div class="sum-row"><span>Subtotal</span><b>&#8377;<asp:Label ID="lblSubtotal" runat="server" /></b></div>
            <div class="sum-row sum-total"><span>Estimated total</span><b>&#8377;<asp:Label ID="lblTotal" runat="server" /></b></div>
            <p class="fine">Demo bag for project evaluation. Orders and payments are not processed.</p>
            <a href="Checkout.aspx" class="btn btn-solid"><span>Proceed to checkout</span></a>
            <a href="Default.aspx#products" class="btn btn-line-dark"><span>Continue shopping</span></a>
          </aside>
        </div>
      </asp:Panel>
    </div>
  </section>

</div>
</asp:Content>
