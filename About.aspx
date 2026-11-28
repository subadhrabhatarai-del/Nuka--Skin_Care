<%@ Page Title="Nuka | About" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Nuka__Skincare.About" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="about-page">
  <section class="page-hero about-hero">
    <div class="container about-hero-inner">
      <div class="about-hero-copy">
        <span class="eyebrow" data-hero>A quieter kind of beauty</span>
        <h1><span class="line"><span data-hero-line>About Nuka</span></span></h1>
        <p data-hero>A skincare and beauty shop concept, shaped around simple routines and a thoughtful point of view.</p>
        <a class="btn btn-pink about-hero-cta" href="Default.aspx#products">Explore the collection <span aria-hidden="true">&rarr;</span></a>
        <span class="about-concept-note">A student project · Concept content</span>
      </div>
      <figure class="about-hero-image" data-clip>
        <img src="Images/n1.jpg" alt="Nuka Red Ritual Set from the illustrative concept collection" />
        <figcaption>A collection presented with room to breathe.</figcaption>
      </figure>
    </div>
  </section>

  <section class="section about-intro" aria-labelledby="about-intro-title">
    <div class="container about-intro-grid">
      <div class="about-intro-aside"><span class="eyebrow">The idea</span><span class="about-index" aria-hidden="true">01 / 03</span></div>
      <div class="about-intro-copy">
        <h2 id="about-intro-title" data-lines>Beauty, thoughtfully presented.</h2>
        <p>Nuka is a student project exploring how a skincare and beauty shop can bring a product collection, daily rituals and helpful information together in one calm, considered place.</p>
        <p>The site’s sage and ivory palette, generous imagery and clear product pages are part of that concept. Product details and brand statements are illustrative sample content, not verified product or medical claims.</p>
        <a class="about-text-link" href="Default.aspx#products">See the concept collection <span aria-hidden="true">&rarr;</span></a>
      </div>
    </div>
  </section>

  <section class="section alt about-philosophy" aria-labelledby="about-philosophy-title">
    <div class="container about-philosophy-layout">
      <div class="about-philosophy-heading">
        <span class="eyebrow">Our point of view</span>
        <h2 id="about-philosophy-title" data-lines>Simple routines.<br />Considered choices.</h2>
        <p>A design direction for the Nuka concept: make space for the products, keep information easy to follow and let the daily ritual feel personal.</p>
      </div>
      <div class="about-principles" data-stagger>
        <article class="about-principle"><span>01</span><div><h3>Clarity</h3><p>Present the collection and its example details in a way that is easy to browse.</p></div></article>
        <article class="about-principle"><span>02</span><div><h3>Calm</h3><p>Use a restrained palette, generous space and an editorial rhythm across the experience.</p></div></article>
        <article class="about-principle"><span>03</span><div><h3>Care</h3><p>Keep the experience welcoming while being clear that this project is a concept.</p></div></article>
      </div>
    </div>
  </section>

  <section class="section about-collection" aria-labelledby="about-collection-title">
    <div class="container">
      <div class="about-collection-head"><div><span class="eyebrow">A few from the concept collection</span><h2 id="about-collection-title" data-lines>Made to be explored.</h2></div><a class="about-text-link" href="Default.aspx#products">View all products <span aria-hidden="true">&rarr;</span></a></div>
      <div class="about-product-stories" data-stagger>
        <figure class="about-product-story about-product-story-tall"><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask, shown as illustrative concept product imagery" loading="lazy" /><figcaption><span>01 · Skincare</span><strong>Essence Gel Mask</strong></figcaption></figure>
        <figure class="about-product-story about-product-story-offset"><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum, shown as illustrative concept product imagery" loading="lazy" /><figcaption><span>02 · Skincare</span><strong>Glow Boost Serum</strong></figcaption></figure>
        <figure class="about-product-story"><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume, shown as illustrative concept product imagery" loading="lazy" /><figcaption><span>03 · Fragrance</span><strong>Noble Essence Perfume</strong></figcaption></figure>
      </div>
      <p class="about-disclaimer">Product imagery and descriptions on this site are illustrative sample content for a student project.</p>
    </div>
  </section>

  <section class="about-closing" aria-labelledby="about-closing-title">
    <div class="container about-closing-inner"><span class="eyebrow">Continue exploring</span><h2 id="about-closing-title">Find your way into the Nuka concept.</h2><a class="btn btn-outline" href="Default.aspx#products">Discover the collection <span aria-hidden="true">&rarr;</span></a></div>
  </section>
</div>
</asp:Content>
