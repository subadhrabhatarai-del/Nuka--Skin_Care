<%@ Page Title="NUKA Botanical Skincare | Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Nuka__Skincare._Default" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<section class="home-hero" id="top" aria-labelledby="home-title">
  <div class="home-hero-inner">
    <div class="home-hero-copy">
      <span class="home-kicker">NUKA &nbsp; / &nbsp; BOTANICAL SKINCARE</span>
      <h1 id="home-title">Thoughtful routines.<br /><em>Clear information.</em></h1>
      <p>Explore Nuka’s sample collection of skincare and beauty essentials, presented with considered details for your daily ritual.</p>
      <div class="home-hero-actions">
        <a href="#products" class="home-button home-button-dark">Shop the collection <span aria-hidden="true">&rarr;</span></a>
        <a href="#brand-story" class="home-button home-button-text">Discover Nuka</a>
      </div>
      <p class="home-disclaimer">A skincare and beauty concept collection. Product details and prices are illustrative.</p>
    </div>
    <div class="home-hero-image">
      <img src="Images/hero-bg.jpg" alt="Skincare model with a Nuka serum bottle" fetchpriority="high" />
      <span class="home-image-caption">A moment for your daily ritual</span>
    </div>
  </div>
</section>

<section class="home-benefits" aria-label="About the collection">
  <div class="home-benefits-inner">
    <div><span class="home-benefit-index">01</span><p><strong>Eight products</strong><span>Skincare and beauty essentials</span></p></div>
    <div><span class="home-benefit-index">02</span><p><strong>Clear product details</strong><span>Categories, descriptions and prices</span></p></div>
    <div><span class="home-benefit-index">03</span><p><strong>A sample shopping bag</strong><span>Keep your selection in this session</span></p></div>
  </div>
</section>

<section class="featured-products" id="products" aria-labelledby="products-title">
  <div class="home-section-heading">
    <div>
      <span class="home-kicker">THE COLLECTION</span>
      <h2 id="products-title">Considered essentials</h2>
    </div>
    <p>Explore the sample Nuka range, from skincare rituals to beauty favorites.</p>
  </div>
  <nav class="home-category-links" aria-label="Browse product categories">
    <a href="Default.aspx?q=Serum#products">Glow and brightening <span aria-hidden="true">&rarr;</span></a>
    <a href="Default.aspx?q=Mask#products">Deep hydration <span aria-hidden="true">&rarr;</span></a>
    <a href="Default.aspx?q=Treatment#products">Acne and texture <span aria-hidden="true">&rarr;</span></a>
    <a href="Default.aspx?q=Set#products">Complete rituals <span aria-hidden="true">&rarr;</span></a>
  </nav>
  <asp:Label ID="lblSearch" runat="server" CssClass="search-note home-search-note" EnableViewState="false" />
  <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
    <HeaderTemplate><div class="product-grid"></HeaderTemplate>
    <ItemTemplate>
      <article class="product-card">
        <div class="product-card-image">
          <img src='Images/<%# Eval("Image") %>' alt='<%# Eval("Name") %>' loading="lazy" />
          <span class="product-category"><%# Eval("Category") %></span>
        </div>
        <div class="product-card-body">
          <h3><%# Eval("Name") %></h3>
          <p class="product-description"><%# Eval("Description") %></p>
          <div class="product-card-bottom">
            <span class="product-price">&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0") %></span>
            <asp:LinkButton runat="server" CssClass="product-add-button" CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label='<%# "Add " + Eval("Name") + " to shopping bag" %>'>Add to bag <span aria-hidden="true">+</span></asp:LinkButton>
          </div>
        </div>
      </article>
    </ItemTemplate>
    <FooterTemplate></div></FooterTemplate>
  </asp:Repeater>
</section>

<section class="brand-story" id="brand-story" aria-labelledby="story-title">
  <div class="brand-story-image"><img src="Images/n4.jpg" alt="Nuka Botanical Leaf Extract sample product" loading="lazy" /></div>
  <div class="brand-story-copy">
    <span class="home-kicker">THE IDEA BEHIND NUKA</span>
    <h2 id="story-title">A skincare brand concept, built around clarity.</h2>
    <p>Nuka is a student project exploring how a skincare and beauty shop can present a collection, brand story and simple daily routines.</p>
    <p>Product details, ingredient descriptions and brand statements are illustrative sample content, not verified product or medical claims.</p>
    <a class="home-text-link" href="About.aspx">Read about the Nuka concept <span aria-hidden="true">&rarr;</span></a>
  </div>
</section>

<section class="ingredients-section" id="ingredients" aria-labelledby="ingredients-title">
  <div class="home-section-heading ingredients-heading">
    <div>
      <span class="home-kicker">FROM THE SAMPLE RANGE</span>
      <h2 id="ingredients-title">Details worth knowing</h2>
    </div>
    <p>Ingredient and formula notes below are drawn from the current product descriptions.</p>
  </div>
  <div class="ingredient-cards">
    <article class="ingredient-card"><span>01</span><h3>Mullein leaf</h3><p>Listed with astragalus and thyme in the description for Nuka Botanical Leaf Extract.</p></article>
    <article class="ingredient-card"><span>02</span><h3>Vitamin C + hyaluronic acid</h3><p>Named in the description for Nuka Glow Boost Serum.</p></article>
    <article class="ingredient-card"><span>03</span><h3>AHA 30% + BHA 2%</h3><p>The concentrations named in the Nuka AHA 30% + BHA 2% Peel product title.</p></article>
    <article class="ingredient-card"><span>04</span><h3>Rose, amber + wood</h3><p>Fragrance notes listed in the description for Nuka Noble Essence Perfume.</p></article>
  </div>
  <p class="ingredient-note">Refer to real product packaging for complete ingredient lists and directions.</p>
</section>

<section class="ritual home-ritual" id="ritual" aria-labelledby="ritual-title">
  <div class="container ritual-pin">
    <div>
      <span class="home-kicker">A ROUTINE GUIDE</span>
      <h2 id="ritual-title">A simple four-part ritual.</h2>
      <p class="home-ritual-note">A general way to think about routine categories, not product or medical advice. Follow real product packaging.</p>
      <div class="ritual-list">
        <div class="r-step on"><i>1</i><div><h4>Cleanse</h4><p>A cleanser is mentioned as part of the Nuka Red Ritual Set.</p></div></div>
        <div class="r-step"><i>2</i><div><h4>Treat</h4><p>Serums and treatments appear in the sample collection.</p></div></div>
        <div class="r-step"><i>3</i><div><h4>Moisturise</h4><p>The collection includes a gel mask and a cream in its ritual set description.</p></div></div>
        <div class="r-step"><i>4</i><div><h4>Check directions</h4><p>Use each real product according to its label. No sunscreen product is shown in this sample collection.</p></div></div>
      </div>
    </div>
    <div class="ritual-visual" aria-hidden="true">
      <img src="Images/n1.jpg" alt="" /><img src="Images/n5.jpg" alt="" /><img src="Images/n3.jpg" alt="" /><img src="Images/n4.jpg" alt="" />
      <div class="ritual-bar"></div>
    </div>
  </div>
</section>

<section class="home-consultation" id="consult" aria-labelledby="consult-title">
  <div class="home-consultation-copy">
    <span class="home-kicker">A FEATURE PREVIEW</span>
    <h2 id="consult-title">Send a sample consultation request.</h2>
    <p>This demo form records a sample request only. It does not connect you with an adviser or provide medical advice.</p>
  </div>
  <div class="home-consultation-form">
    <asp:Label ID="lblConsult" runat="server" />
    <div class="field"><label>Your name</label><asp:TextBox ID="txtCName" runat="server" MaxLength="100" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
    <div class="field"><label>Phone / Email</label><asp:TextBox ID="txtCContact" runat="server" MaxLength="150" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCContact" ErrorMessage="Contact is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
    <div class="field"><label>Choose sample adviser</label><asp:DropDownList ID="ddlDoctor" runat="server" ClientIDMode="Static"><asp:ListItem>Dr. Ananya Sharma</asp:ListItem><asp:ListItem>Dr. Riya Mehta</asp:ListItem><asp:ListItem>Dr. Priya Lama</asp:ListItem></asp:DropDownList></div>
    <div class="field"><label>Skin concern</label><asp:DropDownList ID="ddlConcern" runat="server"><asp:ListItem>Acne &amp; pimples</asp:ListItem><asp:ListItem>Pigmentation / dark spots</asp:ListItem><asp:ListItem>Dry or oily skin</asp:ListItem><asp:ListItem>Sensitive skin / rashes</asp:ListItem><asp:ListItem>Anti-ageing</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
    <div class="field"><label>Tell us about your skin</label><asp:TextBox ID="txtCMsg" runat="server" TextMode="MultiLine" Rows="4" MaxLength="800" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCMsg" ErrorMessage="Please describe your problem" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
    <asp:Button ID="btnConsult" runat="server" Text="Submit demo request" CssClass="btn btn-pink block" ValidationGroup="doc" OnClick="btnConsult_Click" />
  </div>
</section>

<section class="home-faq" id="faq" aria-labelledby="faq-title">
  <div class="home-faq-heading">
    <span class="home-kicker">GOOD TO KNOW</span>
    <h2 id="faq-title">Questions, answered</h2>
    <p>Information about this sample collection and consultation demo.</p>
  </div>
  <div class="faq home-faq-list">
    <details><summary>Are Nuka products suitable for sensitive skin?</summary><p>This project has no verified product safety data. Read the product label, patch-test when appropriate, and seek advice from a qualified professional if you have concerns.</p></details>
    <details><summary>How long until I see a difference?</summary><p>This project has no verified product efficacy or results timeline. Follow real product label directions and consult a qualified professional about personal skin concerns.</p></details>
    <details><summary>Are your products vegan and cruelty-free?</summary><p>Those statements are placeholders for this concept. Check a real product's packaging and supporting information before relying on such a claim.</p></details>
    <details><summary>How does the consultation demo work?</summary><p>Choose a sample adviser, describe your concern and send the form. It records a sample request but does not connect you with an adviser.</p></details>
  </div>
</section>

<section class="home-newsletter" id="newsletter" aria-labelledby="newsletter-title">
  <div class="home-newsletter-copy">
    <span class="home-kicker">NOTES FROM NUKA</span>
    <h2 id="newsletter-title">A little space for skincare notes.</h2>
    <p>Newsletter subscription is a visual demo and does not store email addresses.</p>
  </div>
  <div class="home-newsletter-form">
    <div class="news">
      <asp:TextBox ID="txtNews" runat="server" placeholder="Enter your email" TextMode="Email" />
      <asp:Button ID="btnNews" runat="server" Text="Subscribe" CssClass="btn btn-dark" OnClick="btnNews_Click" CausesValidation="false" />
    </div>
    <asp:Label ID="lblNews" runat="server" CssClass="msg-ok" />
  </div>
</section>

</asp:Content>
