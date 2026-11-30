<%@ Page Title="Nuka | Skin first, then the rest" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Nuka__Skincare._Default" %>
<asp:Content ID="c1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">

<!-- HERO -->
<section class="hero" id="top" aria-labelledby="home-title">
  <div class="hero-media" data-hero-media>
    <img src="Images/hero-bg.jpg" alt="A woman with glowing skin beside a red dropper bottle" width="1600" height="893" fetchpriority="high" />
  </div>
  <div class="hero-scrim" aria-hidden="true"></div>
  <div class="container hero-inner" data-hero-content>
    <h1 id="home-title" class="hero-title" data-hero-title>Skin first.<br />Then the rest.</h1>
    <p class="hero-lede" data-hero-fade>Serums, masks and peels with clear labels, plus colour and fragrance for after. A small range built around your daily routine.</p>
    <div class="hero-actions" data-hero-fade>
      <a href="#products" class="btn btn-light" data-magnetic><span>Shop the collection</span></a>
      <a href="#ritual" class="btn btn-line" data-magnetic><span>Build a routine</span></a>
    </div>
  </div>
</section>

<!-- STATEMENT -->
<section class="statement" aria-label="About Nuka">
  <div class="container">
    <p class="statement-text" data-statement>Nuka is a small range of <span class="pill" aria-hidden="true"><img src="Images/n5.jpg" alt="" /></span> serums, masks and peels, with <span class="pill" aria-hidden="true"><img src="Images/n7.jpg" alt="" /></span> colour and fragrance for after. Fewer steps, clearer labels, and a lot of red.</p>
    <a class="link" href="About.aspx">Read our story</a>
  </div>
</section>

<!-- SHOP BY CONCERN -->
<section class="concerns" aria-labelledby="concern-title">
  <div class="container">
    <div class="sec-head">
      <h2 id="concern-title" data-lines>Start with what your skin needs.</h2>
      <p>Pick a concern and we will show the matching products.</p>
    </div>
    <ul class="concern-list" id="concernList">
      <li><a href="Default.aspx?q=Serum#products" data-img="Images/n5.jpg"><span class="concern-name">Glow and brightening</span><span class="concern-type">Serums</span></a></li>
      <li><a href="Default.aspx?q=Mask#products" data-img="Images/n3.jpg"><span class="concern-name">Deep hydration</span><span class="concern-type">Masks</span></a></li>
      <li><a href="Default.aspx?q=Treatment#products" data-img="Images/n8.jpg"><span class="concern-name">Acne and texture</span><span class="concern-type">Treatments</span></a></li>
      <li><a href="Default.aspx?q=Set#products" data-img="Images/n1.jpg"><span class="concern-name">Complete rituals</span><span class="concern-type">Sets</span></a></li>
    </ul>
    <div class="concern-preview" id="concernPreview" aria-hidden="true"><img src="Images/n5.jpg" alt="" /></div>
  </div>
</section>

<!-- COLLECTION -->
<section class="collection" id="products" aria-labelledby="products-title">
  <div class="container">
    <div class="sec-head sec-head-row">
      <div>
        <h2 id="products-title" data-lines>The collection</h2>
        <p>From daily skincare to a red lip.</p>
      </div>
      <div class="chips" id="productChips" role="group" aria-label="Filter products">
        <button type="button" class="chip is-on" data-filter="all" aria-pressed="true">All</button>
        <button type="button" class="chip" data-filter="skincare" aria-pressed="false">Skincare</button>
        <button type="button" class="chip" data-filter="fragrance" aria-pressed="false">Fragrance</button>
        <button type="button" class="chip" data-filter="colour" aria-pressed="false">Colour</button>
      </div>
    </div>
    <asp:Label ID="lblSearch" runat="server" CssClass="search-note" EnableViewState="false" />
    <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
      <HeaderTemplate><div class="product-grid" id="productGrid"></HeaderTemplate>
      <ItemTemplate>
        <article class="product" data-cat='<%#: Eval("Category") %>'>
          <div class="product-media">
            <img src='Images/<%# Eval("Image") %>' alt='<%#: Eval("Name") %>' loading="lazy" />
            <span class="product-tag"><%#: Eval("Category") %></span>
          </div>
          <div class="product-top">
            <h3><%#: Convert.ToString(Eval("Name")).Replace("Nuka ", "") %></h3>
            <span class="product-price">&#8377;<%# Convert.ToDecimal(Eval("Price")).ToString("0") %></span>
          </div>
          <p class="product-desc"><%#: Eval("Description") %></p>
          <asp:LinkButton runat="server" CssClass="add-btn" CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false" aria-label='<%# "Add " + Eval("Name") + " to shopping bag" %>'><svg class="ico" aria-hidden="true"><use href="#i-plus"/></svg><span>Add to bag</span></asp:LinkButton>
        </article>
      </ItemTemplate>
      <FooterTemplate></div></FooterTemplate>
    </asp:Repeater>
  </div>
</section>

<!-- STORY -->
<section class="story" id="brand-story" aria-labelledby="story-title">
  <div class="container story-grid">
    <div class="story-media">
      <div class="story-img story-img-a" data-reveal-img><img src="Images/n1.jpg" alt="The Nuka Red Ritual Set on stone plinths" loading="lazy" data-parallax="8" /></div>
      <div class="story-img story-img-b" data-reveal-img><img src="Images/n3.jpg" alt="Hands holding a jar of Nuka Essence Gel Mask" loading="lazy" data-parallax="14" /></div>
    </div>
    <div class="story-copy">
      <h2 id="story-title" data-lines>A shorter shelf, a clearer label.</h2>
      <p>Nuka is a small skincare and beauty range. We keep the shelf short so each product has one clear job, and each page says plainly what it is.</p>
      <p>Product details here are sample content for a demo store, so always follow the label on a real product.</p>
      <a class="link" href="About.aspx">Read the story</a>
    </div>
  </div>
</section>

<!-- INGREDIENT NOTES -->
<section class="notes" id="ingredients" aria-labelledby="ingredients-title">
  <div class="container">
    <div class="sec-head sec-head-light">
      <h2 id="ingredients-title" data-lines>Details worth knowing.</h2>
      <p>Notes taken straight from the product descriptions.</p>
    </div>
    <div class="panels" id="panels">
      <article class="panel is-open" tabindex="0">
        <img src="Images/n4.jpg" alt="" loading="lazy" />
        <div class="panel-body"><h3>Mullein leaf</h3><p>Listed with astragalus and thyme in Nuka Botanical Leaf Extract, 30 ml.</p></div>
      </article>
      <article class="panel" tabindex="0">
        <img src="Images/n5.jpg" alt="" loading="lazy" />
        <div class="panel-body"><h3>Vitamin C + hyaluronic acid</h3><p>10% Vitamin C with hyaluronic acid in the Glow Boost Serum.</p></div>
      </article>
      <article class="panel" tabindex="0">
        <img src="Images/n8.jpg" alt="" loading="lazy" />
        <div class="panel-body"><h3>AHA 30% + BHA 2%</h3><p>The strengths in the name of the Nuka peel, a 10-minute exfoliating facial treatment.</p></div>
      </article>
      <article class="panel" tabindex="0">
        <img src="Images/n2.jpg" alt="" loading="lazy" />
        <div class="panel-body"><h3>Rose, amber + wood</h3><p>The notes listed for Nuka Noble Essence Perfume.</p></div>
      </article>
    </div>
    <p class="fine fine-light">For full ingredient lists and directions, always check the packaging of a real product.</p>
  </div>
</section>

<!-- RITUAL (pinned on desktop) -->
<section class="ritual" id="ritual" aria-labelledby="ritual-title">
  <div class="ritual-stage container">
    <div class="ritual-copy">
      <h2 id="ritual-title" data-lines>The routine, in order.</h2>
      <ol class="steps" id="steps">
        <li class="step is-on"><span class="step-n" aria-hidden="true">1</span><div><h3>Cleanse</h3><p>Start clean. The Red Ritual Set includes a cleanser alongside a serum, mist and cream.</p></div><img class="step-img" src="Images/n1.jpg" alt="" loading="lazy" /></li>
        <li class="step"><span class="step-n" aria-hidden="true">2</span><div><h3>Treat</h3><p>Serums and peels live here: Glow Boost Serum with vitamin C, or the AHA 30% + BHA 2% Peel.</p></div><img class="step-img" src="Images/n5.jpg" alt="" loading="lazy" /></li>
        <li class="step"><span class="step-n" aria-hidden="true">3</span><div><h3>Hydrate</h3><p>The Essence Gel Mask for soft, plump skin, or the cream from the Red Ritual Set.</p></div><img class="step-img" src="Images/n3.jpg" alt="" loading="lazy" /></li>
        <li class="step"><span class="step-n" aria-hidden="true">4</span><div><h3>Finish</h3><p>Colour and fragrance come last. Velvet Red Lipstick, then Noble Essence or Noir Rouge.</p></div><img class="step-img" src="Images/n7.jpg" alt="" loading="lazy" /></li>
      </ol>
      <p class="fine">A general guide, not medical advice. Follow the directions on every product label.</p>
    </div>
    <div class="ritual-frame" aria-hidden="true">
      <img src="Images/n1.jpg" alt="" loading="lazy" />
      <img src="Images/n5.jpg" alt="" loading="lazy" />
      <img src="Images/n3.jpg" alt="" loading="lazy" />
      <img src="Images/n7.jpg" alt="" loading="lazy" />
      <div class="ritual-bar"><span></span></div>
    </div>
  </div>
</section>

<!-- CONSULTATION -->
<section class="consult" id="consult" aria-labelledby="consult-title">
  <div class="container consult-grid">
    <div class="consult-copy">
      <h2 id="consult-title" data-lines>Ask about your skin.</h2>
      <p>Tell us your concern and pick an adviser. This is a demo form: it saves your request, but it does not connect you with a real adviser or give medical advice.</p>
      <div class="consult-img" data-reveal-img><img src="Images/n4.jpg" alt="A woman holding out a bottle of Nuka Botanical Leaf Extract" loading="lazy" data-parallax="8" /></div>
    </div>
    <div class="consult-form">
      <asp:Label ID="lblConsult" runat="server" />
      <div class="field"><label for="<%= txtCName.ClientID %>">Your name</label><asp:TextBox ID="txtCName" runat="server" MaxLength="100" autocomplete="name" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCName" ErrorMessage="Name is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
      <div class="field"><label for="<%= txtCContact.ClientID %>">Phone or email</label><asp:TextBox ID="txtCContact" runat="server" MaxLength="150" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCContact" ErrorMessage="Contact is required" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
      <div class="field"><label for="ddlDoctor">Sample adviser</label><asp:DropDownList ID="ddlDoctor" runat="server" ClientIDMode="Static"><asp:ListItem>Dr. Ananya Sharma</asp:ListItem><asp:ListItem>Dr. Riya Mehta</asp:ListItem><asp:ListItem>Dr. Priya Lama</asp:ListItem></asp:DropDownList></div>
      <div class="field"><label for="<%= ddlConcern.ClientID %>">Skin concern</label><asp:DropDownList ID="ddlConcern" runat="server"><asp:ListItem>Acne &amp; pimples</asp:ListItem><asp:ListItem>Pigmentation / dark spots</asp:ListItem><asp:ListItem>Dry or oily skin</asp:ListItem><asp:ListItem>Sensitive skin / rashes</asp:ListItem><asp:ListItem>Anti-ageing</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
      <div class="field field-wide"><label for="<%= txtCMsg.ClientID %>">Tell us about your skin</label><asp:TextBox ID="txtCMsg" runat="server" TextMode="MultiLine" Rows="4" MaxLength="800" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCMsg" ErrorMessage="Please describe your concern" CssClass="err" Display="Dynamic" ValidationGroup="doc" /></div>
      <asp:Button ID="btnConsult" runat="server" Text="Send request" CssClass="btn btn-solid field-wide" ValidationGroup="doc" OnClick="btnConsult_Click" />
    </div>
  </div>
</section>

<!-- FAQ -->
<section class="faq" id="faq" aria-labelledby="faq-title">
  <div class="container faq-grid">
    <div class="faq-head">
      <h2 id="faq-title" data-lines>Questions, answered.</h2>
      <p>About the range and the consultation form.</p>
    </div>
    <div class="faq-list" id="faqList">
      <details><summary>Are Nuka products suitable for sensitive skin?</summary><div class="faq-a"><p>This demo has no verified safety data. Read the label on any real product, patch-test when appropriate, and ask a qualified professional if you have concerns.</p></div></details>
      <details><summary>How long until I see a difference?</summary><div class="faq-a"><p>This demo has no verified results timeline. Follow the directions on a real product&rsquo;s label and talk to a qualified professional about personal skin concerns.</p></div></details>
      <details><summary>Are the products vegan and cruelty-free?</summary><div class="faq-a"><p>Those statements are placeholders in this demo. Check a real product&rsquo;s packaging and supporting information before relying on such a claim.</p></div></details>
      <details><summary>How does the consultation form work?</summary><div class="faq-a"><p>Choose a sample adviser, describe your concern and send the form. It saves a sample request but does not connect you with an adviser.</p></div></details>
    </div>
  </div>
</section>

<!-- NEWSLETTER -->
<section class="news" id="newsletter" aria-labelledby="newsletter-title">
  <div class="container news-inner">
    <h2 id="newsletter-title" data-lines>Notes from Nuka.</h2>
    <div class="news-form">
      <p>Occasional skincare notes. This sign-up is a demo and does not store email addresses.</p>
      <div class="news-row">
        <label for="<%= txtNews.ClientID %>" class="sr-only">Email address</label>
        <asp:TextBox ID="txtNews" runat="server" placeholder="Your email" TextMode="Email" />
        <asp:Button ID="btnNews" runat="server" Text="Subscribe" CssClass="btn btn-light" OnClick="btnNews_Click" CausesValidation="false" />
      </div>
      <asp:Label ID="lblNews" runat="server" CssClass="msg-ok" />
    </div>
  </div>
</section>

</asp:Content>
