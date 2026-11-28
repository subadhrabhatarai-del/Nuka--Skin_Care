<%@ Page Title="Nuka | About" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Nuka__Skincare.About" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="about-page">
  <section class="page-hero about-hero">
    <div class="container about-hero-inner">
      <div class="about-hero-copy">
        <span class="eyebrow" data-hero>Our story</span>
        <h1><span class="line"><span data-hero-line>About Nuka</span></span></h1>
        <p data-hero>Skincare that feels like self-love.</p>
        <span class="about-concept-note">A skincare and beauty shop concept</span>
      </div>
      <figure class="about-hero-image" data-clip>
        <img src="Images/n3.jpg" alt="Nuka Essence Gel Mask from the concept collection" />
        <figcaption>Skincare and beauty, thoughtfully presented.</figcaption>
      </figure>
    </div>
  </section>

  <section class="section about-intro" aria-labelledby="about-intro-title">
    <div class="container about-intro-grid">
      <span class="eyebrow">Who we are</span>
      <div>
        <h2 id="about-intro-title" data-lines>A skincare brand concept</h2>
        <p>Nuka is a student project exploring how a skincare and beauty shop can present a collection, brand story and simple daily routines.</p>
        <p>Product details, ingredient descriptions and brand statements on this site are illustrative sample content, not verified product or medical claims.</p>
        <ul class="ticks about-ticks">
          <li>Product details are example content</li>
          <li>Brand claims need supporting evidence</li>
          <li>Consult qualified professionals for personal advice</li>
        </ul>
        <a class="btn btn-pink" href="Default.aspx#products">Explore the collection <span aria-hidden="true">&rarr;</span></a>
      </div>
    </div>
  </section>

  <section class="section alt about-values" aria-labelledby="about-values-title">
    <div class="container">
      <div class="sec-head"><span class="eyebrow">A considered approach</span><h2 id="about-values-title" data-lines>Our values</h2><p>Example values shown for the brand concept.</p></div>
      <div class="val-grid about-value-grid" data-stagger>
        <article class="val"><svg class="ico" aria-hidden="true"><use href="#i-rose"/></svg><h3>Natural</h3><p>An example ingredient sourcing principle.</p></article>
        <article class="val"><svg class="ico" aria-hidden="true"><use href="#i-flask"/></svg><h3>Science</h3><p>Product science statements would need supporting evidence.</p></article>
        <article class="val"><svg class="ico" aria-hidden="true"><use href="#i-recycle"/></svg><h3>Sustainable</h3><p>An example packaging goal for the concept.</p></article>
        <article class="val"><svg class="ico" aria-hidden="true"><use href="#i-heart"/></svg><h3>Inclusive</h3><p>An example inclusivity goal for the concept.</p></article>
      </div>
      <p class="about-disclaimer">These are illustrative concept values and are not claims about verified sourcing, packaging or product performance.</p>
    </div>
  </section>

  <section class="section about-journey" aria-labelledby="about-journey-title">
    <div class="container">
      <div class="sec-head"><span class="eyebrow">Project concept</span><h2 id="about-journey-title" data-lines>Illustrative brand journey</h2><p>These dates are sample content created for the project.</p></div>
      <div class="timeline about-timeline" id="timeline">
        <span class="t-line" aria-hidden="true"></span>
        <div><b>2021</b><p>Sample milestone: Nuka is introduced as a skincare brand concept.</p></div>
        <div><b>2023</b><p>Sample milestone: consultation feature added to the site concept.</p></div>
        <div><b>2025</b><p>Sample milestone: the concept collection expands.</p></div>
        <div><b>2026</b><p>Sample milestone: new products are added to the concept collection.</p></div>
      </div>
    </div>
  </section>

  <section class="section alt about-advisers" aria-labelledby="about-advisers-title">
    <div class="container">
      <div class="sec-head"><span class="eyebrow">Consultation feature preview</span><h2 id="about-advisers-title" data-lines>Sample adviser profiles</h2><p>The names and credentials below are illustrative. This student project does not provide medical advice or real consultations.</p></div>
      <div class="team about-team" data-stagger>
        <article class="member"><img src="Images/doc1.jpg" alt="Illustrative sample adviser profile: Dr. Ananya Sharma" loading="lazy" /><b>Dr. Ananya Sharma</b><small>Sample profile - demo only</small></article>
        <article class="member"><img src="Images/doc2.jpg" alt="Illustrative sample adviser profile: Dr. Riya Mehta" loading="lazy" /><b>Dr. Riya Mehta</b><small>Sample profile - demo only</small></article>
        <article class="member"><img src="Images/doc3.jpg" alt="Illustrative sample adviser profile: Dr. Priya Lama" loading="lazy" /><b>Dr. Priya Lama</b><small>Sample profile - demo only</small></article>
      </div>
      <div class="btn-row about-closing-cta"><a href="Default.aspx#consult" class="btn btn-outline">View consultation demo</a><a href="Default.aspx#products" class="about-text-link">Continue to the collection <span aria-hidden="true">&rarr;</span></a></div>
    </div>
  </section>
</div>
</asp:Content>
