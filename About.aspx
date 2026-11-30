<%@ Page Title="Nuka | About" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Nuka__Skincare.About" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="about-page">

  <section class="page-hero" aria-labelledby="about-title">
    <div class="container page-hero-grid">
      <div class="page-hero-copy">
        <h1 id="about-title" class="page-title" data-hero-title>A small range, made easy to read.</h1>
        <p class="page-lede" data-hero-fade>Nuka is a skincare and beauty shop concept shaped around simple routines and a clear point of view.</p>
        <a class="btn btn-solid" href="Default.aspx#products" data-hero-fade data-magnetic><span>Explore the collection</span></a>
      </div>
      <figure class="page-hero-img" data-reveal-img data-hero-img>
        <img src="Images/n1.jpg" alt="The Nuka Red Ritual Set on stone plinths" width="720" height="1278" data-parallax="10" />
      </figure>
    </div>
  </section>

  <section class="about-intro" aria-labelledby="about-intro-title">
    <div class="container about-intro-grid">
      <h2 id="about-intro-title" data-lines>Beauty, thoughtfully presented.</h2>
      <div class="about-intro-copy">
        <p>Nuka explores how a skincare and beauty shop can bring a product range, daily rituals and helpful information together in one calm place.</p>
        <p>The deep red palette, large photography and plain product pages are all part of that idea. Product details and brand statements are sample content for a demo store, not verified product or medical claims.</p>
        <a class="link" href="Default.aspx#products">See the collection</a>
      </div>
    </div>
  </section>

  <section class="values" aria-labelledby="values-title">
    <div class="container">
      <h2 id="values-title" class="sr-only">What we care about</h2>
      <ul class="value-list" id="valueList">
        <li><span class="value-word">Clarity.</span><p>Present the range and its details in a way that is easy to browse.</p></li>
        <li><span class="value-word">Calm.</span><p>Use a restrained palette, generous space and an unhurried rhythm.</p></li>
        <li><span class="value-word">Care.</span><p>Stay welcoming, and be honest that this project is a concept.</p></li>
      </ul>
    </div>
  </section>

  <section class="about-products" aria-labelledby="about-collection-title">
    <div class="container">
      <div class="sec-head sec-head-row">
        <h2 id="about-collection-title" data-lines>Made to be explored.</h2>
        <a class="link" href="Default.aspx#products">View all products</a>
      </div>
      <div class="about-trio">
        <figure class="trio trio-a"><div class="trio-img" data-reveal-img><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask" loading="lazy" data-parallax="8" /></div><figcaption><strong>Essence Gel Mask</strong><span>Skincare</span></figcaption></figure>
        <figure class="trio trio-b"><div class="trio-img" data-reveal-img><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum" loading="lazy" data-parallax="8" /></div><figcaption><strong>Glow Boost Serum</strong><span>Skincare</span></figcaption></figure>
        <figure class="trio trio-c"><div class="trio-img" data-reveal-img><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume" loading="lazy" data-parallax="8" /></div><figcaption><strong>Noble Essence Perfume</strong><span>Fragrance</span></figcaption></figure>
      </div>
      <p class="fine">Product imagery and descriptions on this site are sample content for a demo store.</p>
    </div>
  </section>

  <section class="cta-band" aria-labelledby="about-closing-title">
    <div class="container cta-inner">
      <h2 id="about-closing-title" data-lines>Find your routine.</h2>
      <a class="btn btn-light" href="Default.aspx#ritual" data-magnetic><span>See the routine</span></a>
    </div>
  </section>

</div>
</asp:Content>
