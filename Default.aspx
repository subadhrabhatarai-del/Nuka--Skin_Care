<%@ Page Title="Nuka | Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Nuka__Skincare._Default" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<section class="hero">
  <div class="container hero-grid">
    <div class="hero-text">
      <span class="eyebrow">New Collection</span>
      <h1>Radiant <em>Glow</em> for<br />Every Girl's Skin</h1>
      <p>Discover our premium collection of skincare and cosmetics, crafted with natural ingredients and cutting-edge science. Experience the transformation to healthier, more radiant skin.</p>
      <div class="btn-row">
        <a href="#products" class="btn btn-pink">Shop Now</a>
        <a href="About.aspx" class="btn btn-outline">Learn More</a>
      </div>
    </div>
    <div class="hero-img"><img src="Images/hero.svg" alt="Nuka skincare products" /><div class="badge">â­ 4.9 / 5<br /><small>12k+ happy girls</small></div></div>
  </div>
</section>

<section class="strip docs-strip" id="doctors"><div class="container strip-grid"><a href="#consult" class="strip-item" data-doc="Dr. Ananya Sharma"><img class="dp" src="Images/doc1.jpg" alt="Dr. Ananya Sharma" /><b>Dr. Ananya Sharma</b><small>Dermatologist Â· 12 yrs</small></a><a href="#consult" class="strip-item" data-doc="Dr. Riya Mehta"><img class="dp" src="Images/doc2.jpg" alt="Dr. Riya Mehta" /><b>Dr. Riya Mehta</b><small>Cosmetologist Â· 9 yrs</small></a><a href="#consult" class="strip-item" data-doc="Dr. Priya Lama"><img class="dp" src="Images/doc3.jpg" alt="Dr. Priya Lama" /><b>Dr. Priya Lama</b><small>Sensitive Skin Expert Â· 10 yrs</small></a><a href="#consult" class="strip-item" data-doc="Dr. Ananya Sharma"><span class="ic">ðŸ’¬</span><b>Ask a Doctor</b><small>Free skin consultation</small></a></div></section>
<section class="section docs"><div class="container">

<div class="consult" id="consult"><div class="consult-info"><h3>Book a free skin consultation</h3><p>Tell us about your skin and a Nuka doctor will reply within 24 hours.</p>
<ul class="ticks"><li>Personalised skincare advice</li><li>Product and routine suggestions</li><li>100% private and confidential</li></ul><button type="button" class="consult-close">âœ• Close</button></div>
<div class="form-card"><asp:Label ID="lblConsult" runat="server" />
<div class="field"><label>Your name</label><asp:TextBox ID="txtCName" runat="server" MaxLength="100" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<div class="field"><label>Phone / Email</label><asp:TextBox ID="txtCContact" runat="server" MaxLength="150" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCContact" ErrorMessage="Contact is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<div class="field"><label>Choose doctor</label><asp:DropDownList ID="ddlDoctor" runat="server" ClientIDMode="Static"><asp:ListItem>Dr. Ananya Sharma</asp:ListItem><asp:ListItem>Dr. Riya Mehta</asp:ListItem><asp:ListItem>Dr. Priya Lama</asp:ListItem></asp:DropDownList></div>
<div class="field"><label>Skin concern</label><asp:DropDownList ID="ddlConcern" runat="server"><asp:ListItem>Acne &amp; pimples</asp:ListItem><asp:ListItem>Pigmentation / dark spots</asp:ListItem><asp:ListItem>Dry or oily skin</asp:ListItem><asp:ListItem>Sensitive skin / rashes</asp:ListItem><asp:ListItem>Anti-ageing</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
<div class="field"><label>Tell us about your skin</label><asp:TextBox ID="txtCMsg" runat="server" TextMode="MultiLine" Rows="4" MaxLength="800" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCMsg" ErrorMessage="Please describe your problem" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<asp:Button ID="btnConsult" runat="server" Text="Send to Doctor" CssClass="btn btn-pink block" ValidationGroup="doc" OnClick="btnConsult_Click" /></div></div></div></section>
<script>(function(){
  var sec=document.querySelector('.section.docs'),d=document.getElementById('ddlDoctor');
  function open_(){sec.classList.add('open');setTimeout(function(){document.getElementById('consult').scrollIntoView({behavior:'smooth',block:'center'});},60);}
  var l=document.querySelectorAll('[data-doc]');
  for(var i=0;i<l.length;i++)l[i].onclick=function(e){e.preventDefault();if(d)d.value=this.getAttribute('data-doc');open_();};
  document.querySelector('.consult-close').onclick=function(){sec.classList.remove('open');document.getElementById('doctors').scrollIntoView({behavior:'smooth',block:'center'});};
  if(<%= Request.Form[btnConsult.UniqueID] != null ? "true" : "false" %>){sec.classList.add('open');}
})();</script>

<section class="section">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Shop by concern</span><h2>Skin goals, sorted</h2></div>
    <div class="cat-grid">
      <a class="cat" style="--c:#fbd5d8"><img src="Images/n5.jpg" alt="" /><b>Glow &amp; Brightening</b></a>
      <a class="cat" style="--c:#fbe9cf"><img src="Images/n3.jpg" alt="" /><b>Deep Hydration</b></a>
      <a class="cat" style="--c:#e3efe2"><img src="Images/n8.jpg" alt="" /><b>Acne Care</b></a>
      <a class="cat" style="--c:#e6e3f5"><img src="Images/n1.jpg" alt="" /><b>Anti-Ageing</b></a>
    </div>
  </div>
</section>

<section class="section alt" id="products">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Best sellers</span><h2>Loved by girls everywhere</h2><asp:Label ID="lblSearch" runat="server" CssClass="search-note" EnableViewState="false" /></div>
    <asp:Repeater ID="rptProducts" runat="server">
      <HeaderTemplate><div class="prod-grid"></HeaderTemplate>
      <ItemTemplate>
        <article class="prod">
          <div class="prod-img"><img src='Images/<%# Eval("Image") %>' alt='<%# Eval("Name") %>' /><span class="tag"><%# Eval("Category") %></span></div>
          <div class="prod-body">
            <h3><%# Eval("Name") %></h3>
            <p><%# Eval("Description") %></p>
            <div class="price-row"><b>â‚¹<%# Convert.ToDecimal(Eval("Price")).ToString("0") %></b><a href="Login.aspx" class="btn btn-pink sm">Add to bag</a></div>
          </div>
        </article>
      </ItemTemplate>
      <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Your daily ritual</span><h2>A simple 4-step routine</h2></div>
    <div class="steps">
      <div class="step"><i>1</i><h4>Cleanse</h4><p>Remove dirt and oil gently.</p></div>
      <div class="step"><i>2</i><h4>Treat</h4><p>Apply serum for your concern.</p></div>
      <div class="step"><i>3</i><h4>Moisturize</h4><p>Lock in hydration all day.</p></div>
      <div class="step"><i>4</i><h4>Protect</h4><p>Finish with SPF 50 every morning.</p></div>
    </div>
  </div>
</section>

<section class="section alt">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Reviews</span><h2>What our girls say</h2></div>
    <div class="testi-grid">
      <div class="testi"><div class="stars">â˜…â˜…â˜…â˜…â˜…</div><p>My skin has never looked so fresh. The Vitamin C serum is my daily must-have!</p><div class="who"><img src="Images/avatar1.svg" alt="" /><b>Anisha R.</b></div></div>
      <div class="testi"><div class="stars">â˜…â˜…â˜…â˜…â˜…</div><p>Lightweight sunscreen with zero white cast. I bought three already.</p><div class="who"><img src="Images/avatar2.svg" alt="" /><b>Pema L.</b></div></div>
      <div class="testi"><div class="stars">â˜…â˜…â˜…â˜…â˜†</div><p>Gentle on my sensitive skin and smells amazing. Fast delivery too.</p><div class="who"><img src="Images/avatar3.svg" alt="" /><b>Sneha T.</b></div></div>
    </div>
  </div>
</section>

<section class="cta">
  <div class="container">
    <h2>Get 15% off your first order</h2>
    <p>Join the Nuka family for skincare tips, launches and exclusive offers.</p>
    <div class="news">
      <asp:TextBox ID="txtNews" runat="server" placeholder="Enter your email" TextMode="Email" />
      <asp:Button ID="btnNews" runat="server" Text="Subscribe" CssClass="btn btn-dark" OnClick="btnNews_Click" CausesValidation="false" />
    </div>
    <asp:Label ID="lblNews" runat="server" CssClass="msg-ok" />
  </div>
</section>
</asp:Content>

