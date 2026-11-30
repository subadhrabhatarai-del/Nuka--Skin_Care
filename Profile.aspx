<%@ Page Title="Nuka | Your account" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Nuka__Skincare.Profile" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero page-hero-compact"><div class="container"><h1>Your account</h1></div></section>
<section class="container" style="padding-bottom:var(--sec)">
  <div id="details" class="form-panel">
    <h2>Your details</h2>
    <asp:Label ID="lblDetails" runat="server" role="alert" aria-live="assertive" />
    <div class="form-grid">
      <div class="field field-wide"><label for="<%= txtFullName.ClientID %>">Full name</label><asp:TextBox ID="txtFullName" runat="server" MaxLength="100" autocomplete="name" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" ValidationGroup="details" /></div>
      <div class="field field-wide"><label for="<%= txtEmail.ClientID %>">Email</label><asp:TextBox ID="txtEmail" runat="server" ReadOnly="true" MaxLength="150" TextMode="Email" autocomplete="email" /></div>
      <div class="field"><label for="<%= txtPhone.ClientID %>">Phone</label><asp:TextBox ID="txtPhone" runat="server" MaxLength="10" autocomplete="tel" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPhone" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit mobile number" CssClass="err" Display="Dynamic" ValidationGroup="details" /></div>
      <div class="field"><label for="<%= ddlSkin.ClientID %>">Skin type</label><asp:DropDownList ID="ddlSkin" runat="server"><asp:ListItem Text="Select skin type" Value="" /><asp:ListItem>Oily</asp:ListItem><asp:ListItem>Dry</asp:ListItem><asp:ListItem>Combination</asp:ListItem><asp:ListItem>Sensitive</asp:ListItem><asp:ListItem>Normal</asp:ListItem></asp:DropDownList></div>
    </div>
    <asp:Button ID="btnSaveDetails" runat="server" Text="Save details" CssClass="btn btn-solid" ValidationGroup="details" OnClick="btnSaveDetails_Click" />
  </div>
  <div id="password" class="form-panel" style="margin-top:var(--sec)">
    <h2>Change password</h2>
    <asp:Label ID="lblPassword" runat="server" role="alert" aria-live="assertive" />
    <div class="form-grid">
      <div class="field field-wide"><label for="<%= txtCurrentPassword.ClientID %>">Current password</label><asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" autocomplete="current-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCurrentPassword" ErrorMessage="Current password is required" CssClass="err" Display="Dynamic" ValidationGroup="pwd" /></div>
      <div class="field"><label for="<%= txtNewPassword.ClientID %>">New password</label><asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" autocomplete="new-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewPassword" ErrorMessage="New password is required" CssClass="err" Display="Dynamic" ValidationGroup="pwd" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtNewPassword" ValidationExpression="^.{6,}$" ErrorMessage="Minimum 6 characters" CssClass="err" Display="Dynamic" ValidationGroup="pwd" /></div>
      <div class="field"><label for="<%= txtConfirmPassword.ClientID %>">Confirm new password</label><asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" autocomplete="new-password" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Please confirm your password" CssClass="err" Display="Dynamic" ValidationGroup="pwd" />
        <asp:CompareValidator runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" CssClass="err" Display="Dynamic" ValidationGroup="pwd" /></div>
    </div>
    <asp:Button ID="btnChangePassword" runat="server" Text="Change password" CssClass="btn btn-solid" ValidationGroup="pwd" OnClick="btnChangePassword_Click" />
  </div>
</section>
</asp:Content>
