<%@ Page Title="Nuka | Contact" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Nuka__Skincare.Contact" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero"><div class="container"><span class="eyebrow">We'd love to hear</span><h1>Contact <em>Us</em></h1><p>Questions about your skin or an order? Write to us.</p></div></section>
<section class="section">
  <div class="container contact-grid">
    <div class="info-card">
      <h3>Get in touch</h3>
      <p>ðŸ“ Siliguri, West Bengal, India</p>
      <p>âœ‰ï¸ hello@nuka.com</p>
      <p>ðŸ“ž +91 98765 43210</p>
      <p>ðŸ•˜ Mon - Sat, 9:00 AM - 7:00 PM</p>
    </div>
    <div class="form-card">
      <h3>Send a message</h3>
      <asp:Label ID="lblMsg" runat="server" />
      <asp:ValidationSummary ID="vs" runat="server" CssClass="msg-err" ValidationGroup="c" HeaderText="Please fix:" />
      <div class="field"><label>Full name</label><asp:TextBox ID="txtName" runat="server" MaxLength="100" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" Display="None" ValidationGroup="c" /></div>
      <div class="field"><label>Email</label><asp:TextBox ID="txtEmail" runat="server" MaxLength="150" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" Display="None" ValidationGroup="c" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email" Display="None" ValidationGroup="c" /></div>
      <div class="field"><label>Subject</label><asp:TextBox ID="txtSubject" runat="server" MaxLength="150" /></div>
      <div class="field"><label>Message</label><asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" MaxLength="1000" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" Display="None" ValidationGroup="c" /></div>
      <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn btn-pink" ValidationGroup="c" OnClick="btnSend_Click" />
    </div>
  </div>
</section>
</asp:Content>

