<%@ Page Title="Nuka | Contact" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Nuka__Skincare.Contact" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="contact-page">

  <section class="page-hero page-hero-compact" aria-labelledby="contact-title">
    <div class="container">
      <h1 id="contact-title" class="page-title" data-hero-title>Say hello.</h1>
      <p class="page-lede" data-hero-fade>Questions about the range, an order, or the shop? Send a note and we will write back. This is a demo form for project evaluation.</p>
    </div>
  </section>

  <section class="contact-section" aria-label="Contact Nuka">
    <div class="container contact-layout">
      <aside class="contact-side">
        <figure class="contact-img" data-reveal-img><img src="Images/n3.jpg" alt="Hands holding a jar of Nuka Essence Gel Mask" loading="lazy" data-parallax="8" /></figure>
        <div class="contact-info">
          <h2>Get in touch</h2>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-pin"/></svg><div><b>Visit</b><span>Siliguri, West Bengal, India</span></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-mail"/></svg><div><b>Email</b><a href="mailto:hello@nuka.com">hello@nuka.com</a></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-phone"/></svg><div><b>Call</b><a href="tel:+919876543210">+91 98765 43210</a></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-clock"/></svg><div><b>Hours</b><span>Mon to Sat, 9 am to 7 pm</span></div></div>
          <p class="info-note">Need skin advice instead? <a class="link" href="Default.aspx#consult">Ask about your skin</a>.</p>
        </div>
      </aside>

      <div class="form-panel" id="contact-form">
        <h2>Send a message</h2>
        <asp:Label ID="lblMsg" runat="server" role="status" aria-live="polite" />
        <asp:ValidationSummary ID="vs" runat="server" CssClass="msg-err" ValidationGroup="c" HeaderText="Please fix:" role="alert" />
        <div class="form-grid">
          <div class="field"><label for="<%= txtName.ClientID %>">Full name</label><asp:TextBox ID="txtName" runat="server" MaxLength="100" autocomplete="name" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" Display="None" ValidationGroup="c" /></div>
          <div class="field"><label for="<%= txtEmail.ClientID %>">Email</label><asp:TextBox ID="txtEmail" runat="server" MaxLength="150" TextMode="Email" autocomplete="email" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" Display="None" ValidationGroup="c" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email" Display="None" ValidationGroup="c" /></div>
          <div class="field field-wide"><label for="<%= txtSubject.ClientID %>">Subject</label><asp:TextBox ID="txtSubject" runat="server" MaxLength="150" autocomplete="off" /></div>
          <div class="field field-wide"><label for="<%= txtMessage.ClientID %>">Message</label><asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" MaxLength="1000" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" Display="None" ValidationGroup="c" /></div>
        </div>
        <asp:Button ID="btnSend" runat="server" Text="Send message" CssClass="btn btn-solid" ValidationGroup="c" OnClick="btnSend_Click" />
      </div>
    </div>
  </section>

</div>
</asp:Content>
