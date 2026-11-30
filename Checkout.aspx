<%@ Page Title="Nuka | Checkout" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="Nuka__Skincare.Checkout" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero page-hero-compact" aria-labelledby="checkout-title">
  <div class="container">
    <h1 id="checkout-title" class="page-title" data-hero-title>Checkout</h1>
    <p class="page-lede" data-hero-fade>Delivery details for your order.</p>
  </div>
</section>

<section class="cart-section">
  <div class="container cart-layout">
    <div class="form-panel">
      <h2>Delivery details</h2>
      <asp:Label ID="lblMsg" runat="server" role="alert" />
      <asp:ValidationSummary ID="vsCheckout" runat="server" CssClass="msg-err" ValidationGroup="checkout" HeaderText="Please check the delivery details:" />
      <div class="form-grid">
        <div class="field field-wide">
          <label for="<%= txtFullName.ClientID %>">Full name</label>
          <asp:TextBox ID="txtFullName" runat="server" MaxLength="100" autocomplete="name" />
          <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
        </div>
        <div class="field">
          <label for="<%= txtPhone.ClientID %>">Phone</label>
          <asp:TextBox ID="txtPhone" runat="server" MaxLength="20" TextMode="Phone" autocomplete="tel" />
          <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
          <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit Indian phone number." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
        </div>
        <div class="field field-wide">
          <label for="<%= txtAddress.ClientID %>">Address</label>
          <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" MaxLength="300" autocomplete="street-address" />
          <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Address is required." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
        </div>
        <div class="field">
          <label for="<%= txtCity.ClientID %>">City</label>
          <asp:TextBox ID="txtCity" runat="server" MaxLength="80" autocomplete="address-level2" />
          <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
        </div>
        <div class="field">
          <label for="<%= txtPincode.ClientID %>">Pincode</label>
          <asp:TextBox ID="txtPincode" runat="server" MaxLength="10" autocomplete="postal-code" />
          <asp:RequiredFieldValidator ID="rfvPincode" runat="server" ControlToValidate="txtPincode" ErrorMessage="Pincode is required." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
          <asp:RegularExpressionValidator ID="revPincode" runat="server" ControlToValidate="txtPincode" ValidationExpression="^\d{6}$" ErrorMessage="Enter a valid 6-digit pincode." CssClass="err" Display="Dynamic" ValidationGroup="checkout" />
        </div>
        <div class="field field-wide">
          <strong>Payment method</strong>
          <p>Cash on delivery</p>
        </div>
      </div>
      <asp:Button ID="btnPlace" runat="server" Text="Place order" CssClass="btn btn-solid" ValidationGroup="checkout" OnClick="btnPlace_Click" />
    </div>

    <aside class="cart-summary" aria-label="Order summary">
      <h2>Order summary</h2>
      <asp:Repeater ID="rptCheckout" runat="server">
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
      <div class="sum-row sum-total"><span>Total</span><b>&#8377;<asp:Literal ID="litCheckoutTotal" runat="server" Mode="Encode" /></b></div>
    </aside>
  </div>
</section>
</asp:Content>
