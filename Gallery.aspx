<%@ Page Title="Nuka | Gallery" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="Nuka__Skincare.Gallery" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<div class="gallery-page">

  <section class="page-hero page-hero-compact" aria-labelledby="gallery-title">
    <div class="container">
      <h1 id="gallery-title" class="page-title" data-hero-title>Gallery</h1>
      <p class="page-lede" data-hero-fade>A closer look at the Nuka range: bottles, textures and a little colour. Choose a view, or open any image.</p>
    </div>
  </section>

  <section class="gallery-section" aria-label="Nuka image gallery">
    <div class="container">
      <div class="chips gallery-filters" role="group" aria-label="Filter gallery">
        <button type="button" class="chip is-on" data-f="all" aria-pressed="true">All</button>
        <button type="button" class="chip" data-f="products" aria-pressed="false">Products</button>
        <button type="button" class="chip" data-f="textures" aria-pressed="false">Textures</button>
        <button type="button" class="chip" data-f="lifestyle" aria-pressed="false">Lifestyle</button>
      </div>
      <p class="sr-only" id="galleryStatus" role="status" aria-live="polite"></p>
      <div class="gallery-grid" id="gallery">
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Red Ritual Set image" tabindex="0" data-c="products lifestyle" data-cursor="View"><img src="Images/n1.jpg" alt="Nuka Red Ritual Set" width="720" height="1278" loading="lazy" /><figcaption>Red Ritual Set</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Noble Essence Perfume image" tabindex="0" data-c="products" data-cursor="View"><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume" width="457" height="800" loading="lazy" /><figcaption>Noble Essence Perfume</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Essence Gel Mask image" tabindex="0" data-c="textures products" data-cursor="View"><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask" width="592" height="1024" loading="lazy" /><figcaption>Essence Gel Mask</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Botanical Leaf Extract image" tabindex="0" data-c="lifestyle" data-cursor="View"><img src="Images/n4.jpg" alt="Nuka Botanical Leaf Extract" width="720" height="1280" loading="lazy" /><figcaption>Botanical Leaf Extract</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Glow Boost Serum image" tabindex="0" data-c="textures products" data-cursor="View"><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum" width="720" height="1080" loading="lazy" /><figcaption>Glow Boost Serum</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Noir Rouge Perfume image" tabindex="0" data-c="products" data-cursor="View"><img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume" width="720" height="1080" loading="lazy" /><figcaption>Noir Rouge Perfume</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka Velvet Red Lipstick image" tabindex="0" data-c="lifestyle products" data-cursor="View"><img src="Images/n7.jpg" alt="Nuka Velvet Red Lipstick" width="720" height="1080" loading="lazy" /><figcaption>Velvet Red Lipstick</figcaption></figure>
        <figure class="g-item" role="button" aria-haspopup="dialog" aria-label="View Nuka AHA 30% + BHA 2% Peel image" tabindex="0" data-c="textures products" data-cursor="View"><img src="Images/n8.jpg" alt="Nuka AHA 30% + BHA 2% Peel" width="720" height="1082" loading="lazy" /><figcaption>AHA 30% + BHA 2% Peel</figcaption></figure>
      </div>
      <p class="fine">Project imagery is illustrative.</p>
    </div>
  </section>

  <div id="lightbox" class="lightbox" role="dialog" aria-modal="true" aria-label="Gallery image preview" aria-hidden="true" tabindex="-1">
    <button type="button" id="lbClose" class="lb-btn lb-close" aria-label="Close image preview"><svg class="ico" aria-hidden="true"><use href="#i-close"/></svg></button>
    <button type="button" id="lbPrev" class="lb-btn lb-prev" aria-label="Previous image"><svg class="ico" aria-hidden="true"><use href="#i-left"/></svg></button>
    <button type="button" id="lbNext" class="lb-btn lb-next" aria-label="Next image"><svg class="ico" aria-hidden="true"><use href="#i-right"/></svg></button>
    <figure class="lb-fig"><img id="lbImg" alt="" /><figcaption id="lbCap"></figcaption></figure>
  </div>
</div>
</asp:Content>
