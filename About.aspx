<%@ Page Title="Nuka | About" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Nuka__Skincare.About" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero"><div class="container">
  <span class="eyebrow" data-hero>Our story</span>
  <h1><span class="line"><span data-hero-line>About Nuka</span></span></h1>
  <p data-hero>Skincare that feels like self-love.</p>
</div></section>

<section class="section">
  <div class="container split">
    <div class="split-img" data-clip><img src="Images/n3.jpg" alt="Hands holding the Nuka essence gel mask" data-parallax /></div>
    <div>
      <span class="eyebrow">Who we are</span>
      <h2 data-lines>A skincare brand concept</h2>
      <p>Nuka is a student project exploring how a skincare and beauty shop can present a collection, brand story and simple daily routines.</p>
      <p>Product details, ingredient descriptions and brand statements on this site are illustrative sample content, not verified product or medical claims.</p>
      <ul class="ticks"><li>Product details are example content</li><li>Brand claims need supporting evidence</li><li>Consult qualified professionals for personal advice</li></ul>
    </div>
  </div>
</section>

<section class="section alt">
  <div class="container">
    <div class="sec-head"><h2 data-lines>Our values</h2><p>Example values shown for the brand concept.</p></div>
    <div class="val-grid" data-stagger>
      <div class="val"><svg class="ico"><use href="#i-rose"/></svg><h4>Natural</h4><p>An example ingredient sourcing principle.</p></div>
      <div class="val"><svg class="ico"><use href="#i-flask"/></svg><h4>Science</h4><p>Product science statements would need supporting evidence.</p></div>
      <div class="val"><svg class="ico"><use href="#i-recycle"/></svg><h4>Sustainable</h4><p>An example packaging goal for the concept.</p></div>
      <div class="val"><svg class="ico"><use href="#i-heart"/></svg><h4>Inclusive</h4><p>An example inclusivity goal for the concept.</p></div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="sec-head"><h2 data-lines>Illustrative brand journey</h2><p>These dates are sample content created for the project.</p></div>
    <div class="timeline" id="timeline">
      <span class="t-line" aria-hidden="true"></span>
      <div><b>2021</b><p>Sample milestone: Nuka is introduced as a skincare brand concept.</p></div>
      <div><b>2023</b><p>Sample milestone: consultation feature added to the site concept.</p></div>
      <div><b>2025</b><p>Sample milestone: the concept collection expands.</p></div>
      <div><b>2026</b><p>Sample milestone: new products are added to the concept collection.</p></div>
    </div>
  </div>
</section>

<section class="section alt">
  <div class="container">
    <div class="sec-head"><span class="eyebrow">Consultation feature preview</span><h2 data-lines>Sample adviser profiles</h2><p>The names and credentials below are illustrative. This student project does not provide medical advice or real consultations.</p></div>
    <div class="team" data-stagger>
      <div class="member"><img src="Images/doc1.jpg" alt="Dr. Ananya Sharma" loading="lazy" /><b>Dr. Ananya Sharma</b><small>Sample profile - demo only</small></div>
      <div class="member"><img src="Images/doc2.jpg" alt="Dr. Riya Mehta" loading="lazy" /><b>Dr. Riya Mehta</b><small>Sample profile - demo only</small></div>
      <div class="member"><img src="Images/doc3.jpg" alt="Dr. Priya Lama" loading="lazy" /><b>Dr. Priya Lama</b><small>Sample profile - demo only</small></div>
    </div>
    <div class="btn-row" style="justify-content:center"><a href="Default.aspx#consult" class="btn btn-pink">View consultation demo</a></div>
  </div>
</section>
</asp:Content>
