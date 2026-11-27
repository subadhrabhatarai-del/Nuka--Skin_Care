<%@ Page Title="Nuka | Gallery" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Gallery.aspx.cs" Inherits="Nuka__Skincare.Gallery" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
<section class="page-hero"><div class="container"><span class="eyebrow">Inspiration</span><h1>Nuka <em>Gallery</em></h1><p>Products, textures and glow moments.</p></div></section>
<section class="section">
  <div class="container">
    <div class="filters">
      <button type="button" class="chip active" data-f="all">All</button>
      <button type="button" class="chip" data-f="products">Products</button>
      <button type="button" class="chip" data-f="textures">Textures</button>
      <button type="button" class="chip" data-f="lifestyle">Lifestyle</button>
    </div>
    <div class="gallery"><div class="g-item" data-c="products lifestyle"><img src="Images/n1.jpg" alt="Nuka Red Ritual Set" /></div>
<div class="g-item" data-c="products"><img src="Images/n2.jpg" alt="Nuka Noble Essence Perfume" /></div>
<div class="g-item" data-c="textures products"><img src="Images/n3.jpg" alt="Nuka Essence Gel Mask" /></div>
<div class="g-item" data-c="lifestyle"><img src="Images/n4.jpg" alt="Nuka Botanical Leaf Extract" /></div>
<div class="g-item" data-c="textures products"><img src="Images/n5.jpg" alt="Nuka Glow Boost Serum" /></div>
<div class="g-item" data-c="products"><img src="Images/n6.jpg" alt="Nuka Noir Rouge Perfume" /></div>
<div class="g-item" data-c="lifestyle products"><img src="Images/n7.jpg" alt="Nuka Velvet Red Lipstick" /></div>
<div class="g-item" data-c="textures products"><img src="Images/n8.jpg" alt="Nuka AHA 30% + BHA 2% Peel" /></div>

    </div>
  </div>
</section>
<div id="lightbox" class="lightbox"><span id="lbClose">Ã—</span><img id="lbImg" alt="" /></div>
</asp:Content>

