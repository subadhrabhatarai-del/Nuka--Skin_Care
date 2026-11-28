<%@ Page Title="Nuka | Gallery" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="Nuka__Skincare.Gallery" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero"><div class="container">
  <span class="eyebrow" data-hero>Inspiration</span>
  <h1><span class="line"><span data-hero-line>Nuka Gallery</span></span></h1>
  <p data-hero>Products, textures and glow moments.</p>
</div></section>
<section class="section">
  <div class="container">
    <div class="filters" role="group" aria-label="Filter gallery">
      <button type="button" class="chip active" data-f="all">All</button>
      <button type="button" class="chip" data-f="products">Products</button>
      <button type="button" class="chip" data-f="textures">Textures</button>
      <button type="button" class="chip" data-f="lifestyle">Lifestyle</button>
    </div>
    <div class="gallery" id="gallery">
      <figure class="g-item" tabindex="0" data-c="products lifestyle"><img src="Images/n1.jpg" alt="Nuka Red Ritual Set" loading="lazy" /><figcaption>Red Ritual Set</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="products"><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume" loading="lazy" /><figcaption>Noble Essence Perfume</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="textures products"><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask" loading="lazy" /><figcaption>Essence Gel Mask</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="lifestyle"><img src="Images/n4.jpg" alt="Nuka Botanical Leaf Extract" loading="lazy" /><figcaption>Botanical Leaf Extract</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="textures products"><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum" loading="lazy" /><figcaption>Glow Boost Serum</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="products"><img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume" loading="lazy" /><figcaption>Noir Rouge Perfume</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="lifestyle products"><img src="Images/n7.jpg" alt="Nuka Velvet Red Lipstick" loading="lazy" /><figcaption>Velvet Red Lipstick</figcaption></figure>
      <figure class="g-item" tabindex="0" data-c="textures products"><img src="Images/n8.jpg" alt="Nuka AHA 30% + BHA 2% Peel" loading="lazy" /><figcaption>AHA 30% + BHA 2% Peel</figcaption></figure>
    </div>
  </div>
</section>
<div id="lightbox" class="lightbox" role="dialog" aria-label="Image preview"><button type="button" id="lbClose" aria-label="Close preview">&times;</button><img id="lbImg" alt="" /></div>
</asp:Content>
