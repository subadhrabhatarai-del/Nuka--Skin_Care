<%@ Page Title="Nuka | Gallery" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="Nuka__Skincare.Gallery" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="gallery-page">
  <section class="page-hero gallery-hero">
    <div class="container gallery-hero-layout">
      <div class="gallery-hero-copy">
        <span class="eyebrow" data-hero>Inspiration</span>
        <h1><span class="line"><span data-hero-line>Nuka Gallery</span></span></h1>
        <p data-hero>A closer look at the products and imagery in the Nuka concept collection.</p>
        <span class="gallery-hero-note">Illustrative project imagery</span>
      </div>
      <figure class="gallery-hero-image" data-clip><img src="Images/n7.jpg" alt="Nuka Velvet Red Lipstick from the illustrative concept collection" /><figcaption>Colour, form and detail.</figcaption></figure>
    </div>
  </section>
  <section class="section gallery-section" aria-label="Nuka image gallery">
    <div class="container">
      <div class="gallery-intro"><span class="eyebrow">The collection, in focus</span><p>Select a view or open an image to see it in detail.</p></div>
      <div class="filters gallery-filters" role="group" aria-label="Filter gallery">
        <button type="button" class="chip active" data-f="all" aria-pressed="true">All</button>
        <button type="button" class="chip" data-f="products" aria-pressed="false">Products</button>
        <button type="button" class="chip" data-f="textures" aria-pressed="false">Textures</button>
        <button type="button" class="chip" data-f="lifestyle" aria-pressed="false">Lifestyle</button>
      </div>
      <p class="sr-only" id="galleryStatus" role="status" aria-live="polite"></p>
      <div class="gallery gallery-grid" id="gallery">
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Red Ritual Set image" tabindex="0" data-c="products lifestyle"><img src="Images/n1.jpg" alt="Nuka Red Ritual Set" loading="lazy" /><figcaption>Red Ritual Set</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Noble Essence Perfume image" tabindex="0" data-c="products"><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume" loading="lazy" /><figcaption>Noble Essence Perfume</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Essence Gel Mask image" tabindex="0" data-c="textures products"><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask" loading="lazy" /><figcaption>Essence Gel Mask</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Botanical Leaf Extract image" tabindex="0" data-c="lifestyle"><img src="Images/n4.jpg" alt="Nuka Botanical Leaf Extract" loading="lazy" /><figcaption>Botanical Leaf Extract</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Glow Boost Serum image" tabindex="0" data-c="textures products"><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum" loading="lazy" /><figcaption>Glow Boost Serum</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Noir Rouge Perfume image" tabindex="0" data-c="products"><img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume" loading="lazy" /><figcaption>Noir Rouge Perfume</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Velvet Red Lipstick image" tabindex="0" data-c="lifestyle products"><img src="Images/n7.jpg" alt="Nuka Velvet Red Lipstick" loading="lazy" /><figcaption>Velvet Red Lipstick</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka AHA 30% + BHA 2% Peel image" tabindex="0" data-c="textures products"><img src="Images/n8.jpg" alt="Nuka AHA 30% + BHA 2% Peel" loading="lazy" /><figcaption>AHA 30% + BHA 2% Peel</figcaption></figure>
      </div>
    </div>
  </section>
  <div id="lightbox" class="lightbox" role="dialog" aria-modal="true" aria-label="Gallery image preview" aria-hidden="true" tabindex="-1">
    <button type="button" id="lbClose" aria-label="Close image preview">&times;</button>
    <img id="lbImg" alt="" />
  </div>
</div>
</asp:Content>
