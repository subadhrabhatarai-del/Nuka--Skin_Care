<%@ Page Title="Nuka | Contact" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Nuka__Skincare.Contact" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="contact-page">
  <section class="page-hero contact-hero">
    <div class="container">
      <span class="eyebrow" data-hero>We'd love to hear from you</span>
      <h1><span class="line"><span data-hero-line>Contact us</span></span></h1>
      <p data-hero>Questions about the Nuka concept? Send a message using the form below.</p>
      <span class="contact-demo-note">Demo contact details and form for project evaluation.</span>
      <div class="contact-hero-action"><a class="about-text-link" href="#contact-form">Go to the message form <span aria-hidden="true">&darr;</span></a></div>
    </div>
  </section>
  <section class="section contact-section" aria-label="Contact Nuka">
    <div class="container contact-layout">
      <aside class="contact-side">
        <figure class="contact-image" data-clip><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask from the concept collection" loading="lazy" /></figure>
        <div class="info-card contact-info">
          <span class="eyebrow">Nuka concept project</span>
          <h2>Get in touch</h2>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-pin"/></svg><div><b>Visit</b><span>Siliguri, West Bengal, India</span></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-mail"/></svg><div><b>Email</b><a href="mailto:hello@nuka.com">hello@nuka.com</a></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-phone"/></svg><div><b>Call</b><a href="tel:+919876543210">+91 98765 43210</a></div></div>
          <div class="info-row"><svg class="ico" aria-hidden="true"><use href="#i-clock"/></svg><div><b>Hours</b><span>Mon - Sat, 9:00 AM - 7:00 PM</span></div></div>
          <div class="hours">Need skin advice instead? <a href="Default.aspx#consult">Book a free doctor consultation</a>.</div>
        </div>
      </aside>
      <div class="form-card contact-form-card" id="contact-form">
        <span class="eyebrow">Send us a note</span>
        <h2>Send a message</h2>
        <p class="contact-form-intro">Use this form to send a message about the Nuka concept project.</p>
        <asp:Label ID="lblMsg" runat="server" role="status" aria-live="polite" />
        <asp:ValidationSummary ID="vs" runat="server" CssClass="msg-err" ValidationGroup="c" HeaderText="Please fix:" role="alert" />
        <div class="field"><label for="<%= txtName.ClientID %>">Full name</label><asp:TextBox ID="txtName" runat="server" MaxLength="100" autocomplete="name" />
          <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" Display="None" ValidationGroup="c" /></div>
        <div class="field"><label for="<%= txtEmail.ClientID %>">Email</label><asp:TextBox ID="txtEmail" runat="server" MaxLength="150" TextMode="Email" autocomplete="email" />
          <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" Display="None" ValidationGroup="c" />
          <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email" Display="None" ValidationGroup="c" /></div>
        <div class="field"><label for="<%= txtSubject.ClientID %>">Subject</label><asp:TextBox ID="txtSubject" runat="server" MaxLength="150" autocomplete="off" /></div>
        <div class="field"><label for="<%= txtMessage.ClientID %>">Message</label><asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" MaxLength="1000" />
          <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" Display="None" ValidationGroup="c" /></div>
        <asp:Button ID="btnSend" runat="server" Text="Send message" CssClass="btn btn-pink contact-submit" ValidationGroup="c" OnClick="btnSend_Click" />
      </div>
    </div>
  </section>
</div>
</asp:Content>
