<%@ Page Title="Nuka | Login" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Nuka__Skincare.Login" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="auth">
  <div class="container auth-grid">
    <div class="auth-art"><img src="Images/n6.jpg" alt="" /><h3>Welcome back, gorgeous</h3><p>Login to track your skincare routine and orders.</p></div>
    <div class="form-card">
      <h2>Login</h2>
      <asp:Label ID="lblMsg" runat="server" />
      <div class="field"><label>Email</label><asp:TextBox ID="txtEmail" runat="server" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label>Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" CssClass="err" Display="Dynamic" /></div>
      <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-pink block" OnClick="btnLogin_Click" />
      <p class="alt-link">New to Nuka? <a href="Registration.aspx">Create an account</a></p>
    </div>
  </div>
</section>
</asp:Content>

