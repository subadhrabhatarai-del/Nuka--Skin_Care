<%@ Page Title="Nuka | Register" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Nuka__Skincare.Registration" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="auth auth-page auth-registration">
  <div class="container auth-grid">
    <div class="auth-art">
      <img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume from the illustrative concept collection" />
      <div class="auth-art-copy"><span class="auth-art-kicker">NUKA · BOTANICAL SKINCARE</span><h3>Begin with a little care.</h3><p>Create an account to be part of the Nuka concept experience.</p></div>
    </div>
    <div class="form-card auth-form-card">
      <span class="eyebrow">Your Nuka account</span>
      <h2>Create an account</h2>
      <p class="auth-form-intro">A few details to get started.</p>
      <asp:Label ID="lblMsg" runat="server" role="status" aria-live="polite" />
      <div class="auth-fields">
      <div class="field auth-field-wide"><label for="<%= txtName.ClientID %>">Full name</label><asp:TextBox ID="txtName" runat="server" MaxLength="100" autocomplete="name" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" /></div>
      <div class="field auth-field-wide"><label for="<%= txtEmail.ClientID %>">Email address</label><asp:TextBox ID="txtEmail" runat="server" MaxLength="150" TextMode="Email" autocomplete="email" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="err" Display="Dynamic" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Enter a valid email" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label for="<%= txtPhone.ClientID %>">Phone</label><asp:TextBox ID="txtPhone" runat="server" MaxLength="10" autocomplete="tel" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit mobile number" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label for="<%= ddlSkin.ClientID %>">Skin type</label>
        <asp:DropDownList ID="ddlSkin" runat="server">
          <asp:ListItem Text="Select skin type" Value="" /><asp:ListItem>Oily</asp:ListItem><asp:ListItem>Dry</asp:ListItem>
          <asp:ListItem>Combination</asp:ListItem><asp:ListItem>Sensitive</asp:ListItem><asp:ListItem>Normal</asp:ListItem>
        </asp:DropDownList></div>
      <div class="field"><label for="<%= txtPass.ClientID %>">Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" autocomplete="new-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" CssClass="err" Display="Dynamic" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPass" ValidationExpression="^.{6,}$" ErrorMessage="Minimum 6 characters" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label for="<%= txtConfirm.ClientID %>">Confirm password</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" autocomplete="new-password" />
        <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPass" ErrorMessage="Passwords do not match" CssClass="err" Display="Dynamic" /></div>
      </div>
      <asp:Button ID="btnReg" runat="server" Text="Create account" CssClass="btn btn-pink block auth-submit" OnClick="btnReg_Click" />
      <p class="alt-link">Already have an account? <a href="Login.aspx">Sign in <span aria-hidden="true">&rarr;</span></a></p>
    </div>
  </div>
</section>
</asp:Content>
