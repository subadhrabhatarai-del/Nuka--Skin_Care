<%@ Page Title="Nuka | Sign in" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Nuka__Skincare.Login" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="auth" aria-labelledby="login-title">
  <div class="container auth-grid">
    <div class="auth-art" data-reveal-img>
      <img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume on black silk" />
      <div class="auth-art-copy"><p>A moment for your routine.</p></div>
    </div>
    <div class="auth-form">
      <h1 id="login-title" class="auth-title" data-hero-title>Welcome back.</h1>
      <p class="auth-intro" data-hero-fade>Sign in to pick up where you left off.</p>
      <asp:Label ID="lblMsg" runat="server" role="status" aria-live="polite" />
      <div class="field"><label for="<%= txtEmail.ClientID %>">Email address</label><asp:TextBox ID="txtEmail" runat="server" TextMode="Email" autocomplete="email" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label for="<%= txtPass.ClientID %>">Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" autocomplete="current-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" CssClass="err" Display="Dynamic" /></div>
      <asp:Button ID="btnLogin" runat="server" Text="Sign in" CssClass="btn btn-solid btn-block" OnClick="btnLogin_Click" />
      <p class="alt-link">New to Nuka? <a class="link" href="Registration.aspx">Create an account</a></p>
    </div>
  </div>
</section>
</asp:Content>
