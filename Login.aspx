<%@ Page Title="Nuka | Login" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Nuka__Skincare.Login" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="auth auth-page auth-login">
  <div class="container auth-grid">
    <div class="auth-art">
      <img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume from the illustrative concept collection" />
      <div class="auth-art-copy"><span class="auth-art-kicker">NUKA · BOTANICAL SKINCARE</span><h3>A moment for your ritual.</h3><p>Sign in to continue exploring the Nuka concept.</p></div>
    </div>
    <div class="form-card auth-form-card">
      <span class="eyebrow">Welcome back</span>
      <h2>Sign in to Nuka</h2>
      <p class="auth-form-intro">Enter your account details to continue.</p>
      <asp:Label ID="lblMsg" runat="server" role="status" aria-live="polite" />
      <div class="field"><label for="<%= txtEmail.ClientID %>">Email address</label><asp:TextBox ID="txtEmail" runat="server" TextMode="Email" autocomplete="email" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label for="<%= txtPass.ClientID %>">Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" autocomplete="current-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" CssClass="err" Display="Dynamic" /></div>
      <asp:Button ID="btnLogin" runat="server" Text="Sign in" CssClass="btn btn-pink block auth-submit" OnClick="btnLogin_Click" />
      <p class="alt-link">New to Nuka? <a href="Registration.aspx">Create an account <span aria-hidden="true">&rarr;</span></a></p>
    </div>
  </div>
</section>
</asp:Content>
