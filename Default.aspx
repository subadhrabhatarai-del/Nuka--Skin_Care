<%@ Page Title="Nuka | Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Nuka__Skincare._Default" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<!-- HERO -->
<section class="hero" id="top">
  <div class="hero-grid">
    <div class="hero-text">
      <span class="eyebrow" data-hero>New collection, now in store</span>
      <h1 aria-label="Radiant glow for every girl's skin">
        <span class="line"><span data-hero-line>Radiant glow for</span></span>
        <span class="line"><span data-hero-line>feel-good skin, every day</span></span>
      </h1>
      <p data-hero>Explore skincare and beauty for simple daily rituals. Find a product that suits your routine, then learn what it is designed to do.</p>
      <div class="btn-row" data-hero>
        <a href="#products" class="btn btn-pink">Explore the collection</a>
        <a href="#consult" class="btn btn-outline" data-doc="Dr. Ananya Sharma">View consultation demo</a>
      </div>
      <div class="hero-meta" data-hero>
        <div><b>8</b><small>sample products</small></div>
        <div><b>4</b><small>routine steps</small></div>
        <div><b>1</b><small>simple daily ritual</small></div>
      </div>
    </div>
    <div class="hero-visual">
      <div class="hero-ring" aria-hidden="true"></div>
      <div class="hero-frame" data-hero-frame><img src="Images/hero-bg.jpg" alt="Model holding the Nuka Vitamin C serum" data-parallax /></div>
      <div class="hero-card a" data-hero-card><svg class="ico"><use href="#i-shield"/></svg><div><b>Choose with care</b><small>Check ingredients and directions</small></div></div>
      <div class="hero-card b" data-hero-card><svg class="ico"><use href="#i-heart"/></svg><div><b>Your routine, your pace</b><small>Keep it simple and comfortable</small></div></div>
    </div>
  </div>
</section>

<!-- MARQUEE -->
<div class="marquee" aria-hidden="true"><div class="marquee-track" id="marquee">
  <span>Vitamin C glow</span><span>Rose and aloe</span><span>Barrier care</span><span>Free from parabens</span><span>Made in small batches</span><span>Recyclable packaging</span>
  <span>Vitamin C glow</span><span>Rose and aloe</span><span>Barrier care</span><span>Free from parabens</span><span>Made in small batches</span><span>Recyclable packaging</span>
</div></div>

<!-- DOCTORS -->
<section class="strip docs-strip" id="doctors"><div class="container strip-grid">
  <a href="#consult" class="strip-item" data-doc="Dr. Ananya Sharma"><img class="dp" src="Images/doc1.jpg" alt="Dr. Ananya Sharma" /><div><b>Dr. Ananya Sharma</b><small>Sample profile - demo only</small></div></a>
  <a href="#consult" class="strip-item" data-doc="Dr. Riya Mehta"><img class="dp" src="Images/doc2.jpg" alt="Dr. Riya Mehta" /><div><b>Dr. Riya Mehta</b><small>Sample profile - demo only</small></div></a>
  <a href="#consult" class="strip-item" data-doc="Dr. Priya Lama"><img class="dp" src="Images/doc3.jpg" alt="Dr. Priya Lama" /><div><b>Dr. Priya Lama</b><small>Sample profile - demo only</small></div></a>
  <a href="#consult" class="strip-item" data-doc="Dr. Ananya Sharma"><span class="ic"><svg class="ico"><use href="#i-chat"/></svg></span><div><b>View consultation demo</b><small>Sample request form</small></div></a>
</div></section>
<section class="section docs"><div class="container">
<div class="consult" id="consult"><div class="consult-info"><h3>View consultation demo</h3><p>This form demonstrates a consultation request. This student project does not provide real consultations or medical advice.</p>
<ul class="ticks"><li>Describe a skincare question</li><li>Submit a sample request</li><li>No medical advice is provided</li></ul><button type="button" class="consult-close">Close</button></div>
<div class="form-card"><asp:Label ID="lblConsult" runat="server" />
<div class="field"><label>Your name</label><asp:TextBox ID="txtCName" runat="server" MaxLength="100" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<div class="field"><label>Phone / Email</label><asp:TextBox ID="txtCContact" runat="server" MaxLength="150" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCContact" ErrorMessage="Contact is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<div class="field"><label>Choose sample adviser</label><asp:DropDownList ID="ddlDoctor" runat="server" ClientIDMode="Static"><asp:ListItem>Dr. Ananya Sharma</asp:ListItem><asp:ListItem>Dr. Riya Mehta</asp:ListItem><asp:ListItem>Dr. Priya Lama</asp:ListItem></asp:DropDownList></div>
<div class="field"><label>Skin concern</label><asp:DropDownList ID="ddlConcern" runat="server"><asp:ListItem>Acne &amp; pimples</asp:ListItem><asp:ListItem>Pigmentation / dark spots</asp:ListItem><asp:ListItem>Dry or oily skin</asp:ListItem><asp:ListItem>Sensitive skin / rashes</asp:ListItem><asp:ListItem>Anti-ageing</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
<div class="field"><label>Tell us about your skin</label><asp:TextBox ID="txtCMsg" runat="server" TextMode="MultiLine" Rows="4" MaxLength="800" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCMsg" ErrorMessage="Please describe your problem" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
<asp:Button ID="btnConsult" runat="server" Text="Submit demo request" CssClass="btn btn-pink block" ValidationGroup="doc" OnClick="btnConsult_Click" /></div></div></div></section>
<script>(function(){
  var sec=document.querySelector('.section.docs'),d=document.getElementById('ddlDoctor');
  function open_(){sec.classList.add('open');setTimeout(function(){document.getElementById('consult').scrollIntoView({behavior:'smooth',block:'center'});},120);}
  var l=document.querySelectorAll('[data-doc]');
  for(var i=0;i<l.length;i++)l[i].onclick=function(e){e.preventDefault();if(d)d.value=this.getAttribute('data-doc');open_();};
  document.querySelector('.consult-close').onclick=function(){sec.classList.remove('open');document.getElementById('doctors').scrollIntoView({behavior:'smooth',block:'center'});};
  if(<%= Request.Form[btnConsult.UniqueID] != null ? "true" : "false" %>){sec.classList.add('open');}
})();</script>

<!-- SHOP BY CONCERN -->
<section class="section">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Shop by concern</span><h2 data-lines>Skin goals, sorted</h2><p>Start with what your skin is asking for and we will point you to the right formula.</p></div>
    <div class="cat-grid" data-stagger>
      <a class="cat" href="Default.aspx?q=Serum#products"><img src="Images/n5.jpg" alt="" /><div><b>Glow and brightening</b><small>Vitamin C and more</small></div></a>
      <a class="cat" href="Default.aspx?q=Mask#products"><img src="Images/n3.jpg" alt="" data-parallax /><div><b>Deep hydration</b><small>Gel masks and creams</small></div></a>
      <a class="cat" href="Default.aspx?q=Treatment#products"><img src="Images/n8.jpg" alt="" data-parallax /><div><b>Acne and texture</b><small>AHA and BHA care</small></div></a>
      <a class="cat" href="Default.aspx?q=Set#products"><img src="Images/n1.jpg" alt="" data-parallax /><div><b>Complete rituals</b><small>Full-routine sets</small></div></a>
    </div>
  </div>
</section>

<!-- BEST SELLERS (data-bound) -->
<section class="section alt" id="products">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Sample collection</span><h2 data-lines>Skincare and beauty essentials</h2><asp:Label ID="lblSearch" runat="server" CssClass="search-note" EnableViewState="false" /></div>
    <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
      <HeaderTemplate><div class="prod-grid" data-stagger></HeaderTemplate>
      <ItemTemplate>
        <article class="prod">
          <div class="prod-img"><img src='Images/<%# Eval("Image") %>' alt='<%# Eval("Name") %>' loading="lazy" /><span class="tag"><%# Eval("Category") %></span></div>
          <div class="prod-body">
            <h3><%# Eval("Name") %></h3>
            <p><%# Eval("Description") %></p>
            <div class="price-row"><b>&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0") %></b><asp:LinkButton runat="server" CssClass="btn btn-pink sm" CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false">Add to bag</asp:LinkButton></div>
          </div>
        </article>
      </ItemTemplate>
      <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>
  </div>
</section>

<!-- BRAND STORY -->
<section class="section">
  <div class="container split">
    <div class="split-img" data-clip><img src="Images/n4.jpg" alt="Nuka botanical leaf extract" data-parallax /></div>
    <div>
      <span class="eyebrow">Why Nuka</span>
      <h2 data-lines>Thoughtful routines, clear information</h2>
      <p>This brand concept explores how a skincare shop can present products, ingredients and simple routines in one place.</p>
      <p>Product descriptions, prices and brand statements on this evaluation site are illustrative. Check real product labels and consult a qualified professional for personal skin concerns.</p>
      <div class="stats">
        <div><b><span data-count="8">0</span></b><small>sample products</small></div>
        <div><b><span data-count="0">0</span></b><small>payments processed</small></div>
        <div><b><span data-count="1">0</span></b><small>session-based demo cart</small></div>
        <div><b><span data-count="1">0</span></b><small>student project</small></div>
      </div>
      <div class="btn-row"><a href="About.aspx" class="btn btn-outline">Read our story</a></div>
    </div>
  </div>
</section>

<!-- RITUAL: pinned, scroll-driven sequence -->
<section class="ritual" id="ritual">
  <div class="container ritual-pin">
    <div>
      <span class="eyebrow">Your daily ritual</span>
      <h2>A simple four-step routine</h2>
      <div class="ritual-list">
        <div class="r-step on"><i>1</i><div><h4>Cleanse</h4><p>Lift away dirt and oil gently, without stripping your skin.</p></div></div>
        <div class="r-step"><i>2</i><div><h4>Treat</h4><p>Apply a serum chosen for your main concern.</p></div></div>
        <div class="r-step"><i>3</i><div><h4>Moisturise</h4><p>Lock in hydration so skin stays soft all day.</p></div></div>
        <div class="r-step"><i>4</i><div><h4>Protect</h4><p>Finish with SPF 50 every morning, rain or shine.</p></div></div>
      </div>
    </div>
    <div class="ritual-visual" aria-hidden="true">
      <img src="Images/n1.jpg" alt="" /><img src="Images/n5.jpg" alt="" /><img src="Images/n3.jpg" alt="" /><img src="Images/n4.jpg" alt="" />
      <div class="ritual-bar"></div>
    </div>
  </div>
</section>

<!-- INGREDIENTS -->
<section class="section alt">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">What goes in</span><h2 data-lines>Ingredients we believe in</h2><p>Short lists, clear purpose. Here are four we use again and again.</p></div>
    <div class="ing-grid" data-stagger>
      <div class="ing"><svg class="ico"><use href="#i-rose"/></svg><h4>Rose extract</h4><p>Softens and soothes, with a delicate natural scent.</p></div>
      <div class="ing"><svg class="ico"><use href="#i-leaf"/></svg><h4>Aloe vera</h4><p>Lightweight moisture that calms tight, tired skin.</p></div>
      <div class="ing"><svg class="ico"><use href="#i-sun"/></svg><h4>Vitamin C</h4><p>Helps skin look brighter and more even over time.</p></div>
      <div class="ing"><svg class="ico"><use href="#i-drop"/></svg><h4>Hyaluronic acid</h4><p>Draws in water for a plump, cushioned feel.</p></div>
    </div>
  </div>
</section>

<!-- REVIEWS -->
<section class="section">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Review layout preview</span><h2 data-lines>Sample customer feedback</h2><p>Examples below are placeholders, not verified customer reviews.</p></div>
    <div class="testi-grid" data-stagger>
      <div class="testi"><div class="stars" aria-label="5 out of 5 stars"><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg></div><p>Placeholder copy: add a customer quote here only after receiving permission to publish it.</p><div class="who"><img src="Images/avatar1.svg" alt="" /><div><b>Anisha R.</b><small>Illustrative example</small></div></div></div>
      <div class="testi"><div class="stars" aria-label="5 out of 5 stars"><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg></div><p>Placeholder copy: describe a real customer experience only when you have one to share.</p><div class="who"><img src="Images/avatar2.svg" alt="" /><div><b>Pema L.</b><small>Illustrative example</small></div></div></div>
      <div class="testi"><div class="stars" aria-label="4 out of 5 stars"><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico"><use href="#i-star"/></svg><svg class="ico off"><use href="#i-star"/></svg></div><p>Placeholder copy: do not present this example as a verified review.</p><div class="who"><img src="Images/avatar3.svg" alt="" /><div><b>Sneha T.</b><small>Illustrative example</small></div></div></div>
    </div>
  </div>
</section>

<!-- FAQ -->
<section class="section alt">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Good to know</span><h2 data-lines>Questions, answered</h2></div>
    <div class="faq" id="faq">
      <details><summary>Are Nuka products suitable for sensitive skin?</summary><p>This project has no verified product safety data. Read the product label, patch-test when appropriate, and seek advice from a qualified professional if you have concerns.</p></details>
      <details><summary>How long until I see a difference?</summary><p>Hydration often feels better right away. Brightness and texture usually need a few weeks of steady use. Everyone's skin is different.</p></details>
      <details><summary>Are your products vegan and cruelty-free?</summary><p>Those statements are placeholders for this concept. Check a real product's packaging and supporting information before relying on such a claim.</p></details>
      <details><summary>How does the consultation demo work?</summary><p>Choose a sample adviser, describe your concern and send the form. It records a sample request but does not connect you with a doctor.</p></details>
    </div>
  </div>
</section>

<!-- NEWSLETTER -->
<section class="cta" id="newsletter">
  <div class="container">
    <h2 data-lines>Get skincare notes in your inbox</h2>
    <p>Newsletter subscription is a visual demo and does not store email addresses.</p>
    <div class="news">
      <asp:TextBox ID="txtNews" runat="server" placeholder="Enter your email" TextMode="Email" />
      <asp:Button ID="btnNews" runat="server" Text="Subscribe" CssClass="btn btn-dark" OnClick="btnNews_Click" CausesValidation="false" />
    </div>
    <asp:Label ID="lblNews" runat="server" CssClass="msg-ok" />
  </div>
</section>
</asp:Content>
