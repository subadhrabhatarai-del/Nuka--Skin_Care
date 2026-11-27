<%@ Page Title="Nuka | Register" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Nuka__Skincare.Registration" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="auth">
  <div class="container auth-grid">
    <div class="auth-art"><img src="Images/n6.jpg" alt="" /><h3>Join the glow family</h3><p>Get 15% off your first order and personalised skincare tips.</p></div>
    <div class="form-card">
      <h2>Create account</h2>
      <asp:Label ID="lblMsg" runat="server" />
      <div class="field"><label>Full name</label><asp:TextBox ID="txtName" runat="server" MaxLength="100" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label>Email</label><asp:TextBox ID="txtEmail" runat="server" MaxLength="150" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="err" Display="Dynamic" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Enter a valid email" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label>Phone</label><asp:TextBox ID="txtPhone" runat="server" MaxLength="10" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit mobile number" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label>Skin type</label>
        <asp:DropDownList ID="ddlSkin" runat="server">
          <asp:ListItem Text="Select skin type" Value="" /><asp:ListItem>Oily</asp:ListItem><asp:ListItem>Dry</asp:ListItem>
          <asp:ListItem>Combination</asp:ListItem><asp:ListItem>Sensitive</asp:ListItem><asp:ListItem>Normal</asp:ListItem>
        </asp:DropDownList></div>
      <div class="field"><label>Password</label><asp:TextBox ID="txtPass" runat="server" TextMode="Password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required" CssClass="err" Display="Dynamic" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPass" ValidationExpression="^.{6,}$" ErrorMessage="Minimum 6 characters" CssClass="err" Display="Dynamic" /></div>
      <div class="field"><label>Confirm password</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" />
        <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPass" ErrorMessage="Passwords do not match" CssClass="err" Display="Dynamic" /></div>
      <asp:Button ID="btnReg" runat="server" Text="Register" CssClass="btn btn-pink block" OnClick="btnReg_Click" />
      <p class="alt-link">Already a member? <a href="Login.aspx">Login</a></p>
    </div>
  </div>
</section>
</asp:Content>

