/* Nuka Skincare - site behaviour + GSAP / ScrollTrigger motion.
   GSAP is loaded from the CDN in Site.master. If it is blocked (offline) or the visitor
   prefers reduced motion, every page still works: nothing is hidden by CSS, and
   the <html> element gets the "no-gsap" class so static fallbacks apply. */
(function () {
  'use strict';
  if (window.__nukaSiteInitialized) return;
  window.__nukaSiteInitialized = true;

  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };
  var noMotion = !!(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);

  /* ---------- basic UI (no GSAP needed) ---------- */
  var burger = $('#burger'), menu = $('#menu');
  if (burger && menu) {
    function setMenuOpen(open) {
      menu.classList.toggle('open', open);
      burger.setAttribute('aria-expanded', open ? 'true' : 'false');
      burger.setAttribute('aria-label', open ? 'Close navigation menu' : 'Open navigation menu');
    }
    burger.addEventListener('click', function () {
      setMenuOpen(!menu.classList.contains('open'));
    });
    menu.addEventListener('click', function (e) {
      var link = e.target.closest && e.target.closest('a');
      if (link && window.matchMedia && window.matchMedia('(max-width: 880px)').matches) setMenuOpen(false);
    });
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && menu.classList.contains('open')) {
        setMenuOpen(false);
        burger.focus();
      }
    });
    document.addEventListener('click', function (e) {
      if (menu.classList.contains('open') && !menu.contains(e.target) && !burger.contains(e.target)) setMenuOpen(false);
    });
    window.addEventListener('resize', function () {
      if (!window.matchMedia || !window.matchMedia('(max-width: 880px)').matches) setMenuOpen(false);
    });
  }

  // active nav link (works with and without friendly URLs)
  var cur = (location.pathname.split('/').pop() || 'default').toLowerCase().replace('.aspx', '');
  if (cur === '') cur = 'default';
  $$('#menu > a').forEach(function (a) {
    var h = (a.getAttribute('href') || '').toLowerCase().split('#')[0].split('?')[0].replace('.aspx', '');
    var isShop = (a.getAttribute('href') || '').toLowerCase().indexOf('#products') > -1;
    var isHome = cur === 'default' && h === 'default' && !isShop;
    var active = (h === cur && !(cur === 'default' && isShop)) || (cur === 'default' && isShop && location.hash === '#products');
    if (isHome && location.hash === '#products') active = false;
    if (active) {
      a.classList.add('active');
      a.setAttribute('aria-current', 'page');
    }
  });

  var nav = $('#nav'), toTop = $('#toTop');
  function onScroll() {
    var y = window.pageYOffset || document.documentElement.scrollTop;
    if (nav) nav.classList.toggle('scrolled', y > 10);
    if (toTop) toTop.classList.toggle('show', y > 500);
  }
  window.addEventListener('scroll', onScroll, { passive: true }); onScroll();
  if (toTop) toTop.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: noMotion ? 'auto' : 'smooth' }); });

  // toast
  var _t;
  function toast(m) {
    var t = $('#toast'); if (!t) return;
    t.textContent = m; t.classList.add('show');
    clearTimeout(_t); _t = setTimeout(function () { t.classList.remove('show'); }, 2800);
  }

  // gifts panel
  var gb = $('#giftBtn'), gp = $('#giftPanel');
  if (gb && gp) {
    var gpClose = $('#gpClose');
    gb.addEventListener('click', function () {
      var o = gp.classList.toggle('open'); gb.setAttribute('aria-expanded', o ? 'true' : 'false');
    });
    if (gpClose) gpClose.addEventListener('click', function () { gp.classList.remove('open'); gb.setAttribute('aria-expanded', 'false'); });
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') gp.classList.remove('open'); });
  }

  // search: Enter / button -> Default.aspx?q=..., plus quick suggestions
  var q = $('#q'), sug = $('#sug');
  var SUGGEST = [
    ['Glow Boost Serum', 'Serum'], ['Essence Gel Mask', 'Mask'], ['Velvet Red Lipstick', 'Lipstick'],
    ['Noble Essence Perfume', 'Perfume'], ['AHA + BHA Peel', 'Peel'], ['Red Ritual Set', 'Set'], ['Botanical Leaf Extract', 'Botanical']
  ];
  function goSearch(v) {
    v = (v || (q && q.value) || '').trim();
    if (!v) { toast('Type something to search'); return; }
    location.href = 'Default.aspx?q=' + encodeURIComponent(v) + '#products';
  }
  if (q) {
    q.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); goSearch(); } });
    var qb = $('#qBtn'); if (qb) qb.addEventListener('click', function () { goSearch(); });
    q.addEventListener('input', function () {
      var v = q.value.trim().toLowerCase();
      if (!sug) return;
      if (v.length < 1) { sug.classList.remove('show'); sug.innerHTML = ''; return; }
      var hits = SUGGEST.filter(function (s) { return s[0].toLowerCase().indexOf(v) > -1 || s[1].toLowerCase().indexOf(v) > -1; }).slice(0, 5);
      if (!hits.length) { sug.classList.remove('show'); return; }
      sug.innerHTML = hits.map(function (s) {
        return '<a href="Default.aspx?q=' + encodeURIComponent(s[1]) + '#products">' + s[0] + '<small>' + s[1] + '</small></a>';
      }).join('');
      sug.classList.add('show');
    });
    document.addEventListener('click', function (e) { if (sug && (!e.target.closest || !e.target.closest('.search'))) sug.classList.remove('show'); });
    var m = /[?&]q=([^&#]*)/.exec(location.search);
    if (m) {
      try { q.value = decodeURIComponent(m[1].replace(/\+/g, ' ')); } catch (ignore) { q.value = ''; }
      setTimeout(function () { var p = $('#products'); if (p) p.scrollIntoView({ behavior: noMotion ? 'auto' : 'smooth' }); }, 400);
    }
  }

  // gallery filter + lightbox
  var gallery = $('#gallery');
  var chips = gallery ? $$('.gallery-filters .chip') : [];
  var items = gallery ? $$('.g-item', gallery) : [];
  var galleryStatus = $('#galleryStatus'), lb = $('#lightbox');
  var lbClose = $('#lbClose'), galleryReturnFocus = null;
  function applyFilter(f) {
    var visibleCount = 0;
    items.forEach(function (g) {
      var visible = f === 'all' || (' ' + g.getAttribute('data-c') + ' ').indexOf(' ' + f + ' ') > -1;
      g.classList.toggle('hide', !visible);
      if (visible) visibleCount++;
    });
    if (galleryStatus) galleryStatus.textContent = visibleCount + (visibleCount === 1 ? ' image shown.' : ' images shown.');
    chips.forEach(function (chip) {
      var selected = chip.getAttribute('data-f') === f;
      chip.classList.toggle('active', selected);
      chip.setAttribute('aria-pressed', selected ? 'true' : 'false');
    });
    if (window.gsap && !noMotion) {
      var vis = items.filter(function (g) { return !g.classList.contains('hide'); });
      gsap.fromTo(vis, { opacity: .9, y: 10, scale: .995 }, { opacity: 1, y: 0, scale: 1, duration: .42, stagger: .04, ease: 'power2.out', overwrite: 'auto' });
    }
    if (window.ScrollTrigger) setTimeout(function () { ScrollTrigger.refresh(); }, 80);
  }
  function openLb(g) {
    var img = $('img', g), lbImg = $('#lbImg'); if (!lb || !img || !lbImg) return;
    galleryReturnFocus = g;
    lbImg.src = img.src; lbImg.alt = img.alt; lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false');
    if (lbClose) lbClose.focus(); else lb.focus();
  }
  function closeLb() {
    if (!lb || !lb.classList.contains('open')) return;
    lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true');
    if (galleryReturnFocus && document.documentElement.contains(galleryReturnFocus)) galleryReturnFocus.focus();
    galleryReturnFocus = null;
  }

  chips.forEach(function (c) {
    c.addEventListener('click', function () {
      applyFilter(c.getAttribute('data-f'));
    });
  });
  if (gallery) applyFilter('all');
  if (lb) {
    items.forEach(function (g) {
      g.addEventListener('click', function () { openLb(g); });
      g.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); openLb(g); } });
    });
    if (lbClose) lbClose.addEventListener('click', closeLb);
    lb.addEventListener('click', function (e) { if (e.target === lb) closeLb(); });
    document.addEventListener('keydown', function (e) {
      if (!lb.classList.contains('open')) return;
      if (e.key === 'Escape') { e.preventDefault(); closeLb(); return; }
      if (e.key === 'Tab' && lbClose) {
        e.preventDefault();
        lbClose.focus();
      }
    });
  }

  /* ---------- motion ---------- */
  var counters = $$('[data-count]');
  function setCountersFinal() { counters.forEach(function (el) { el.textContent = el.getAttribute('data-count'); }); }

  if (noMotion || !window.gsap || !window.ScrollTrigger) {
    document.documentElement.classList.add('no-gsap');
    setCountersFinal();
    return;
  }

  var motionContext = null;
  var refreshTimer = null;
  var compactMotion = window.innerWidth < 761;
  var homeHeroRise = compactMotion ? 8 : 14;
  var sectionRise = compactMotion ? 7 : 12;
  var cardRise = compactMotion ? 8 : 14;
  function requestScrollRefresh() {
    if (!window.ScrollTrigger) return;
    clearTimeout(refreshTimer);
    refreshTimer = setTimeout(function () { ScrollTrigger.refresh(); }, 120);
  }

  try {
    gsap.registerPlugin(ScrollTrigger);
    gsap.defaults({ ease: 'power2.out' });
    ScrollTrigger.config({ ignoreMobileResize: true });

    motionContext = gsap.context(function () {
      /* Home hero: visible throughout; movement starts from a readable state. */
      var homeHero = $('.home-hero');
      if (homeHero) {
        var heroTitle = $('.home-hero h1', homeHero);
        var heroCopy = $('.home-hero-copy > p:not(.home-disclaimer)', homeHero);
        var heroActions = $$('.home-hero-actions > a', homeHero);
        var heroImage = $('.home-hero-image', homeHero);
        var heroTimeline = gsap.timeline({ defaults: { duration: .72, ease: 'power2.out' } });
        if (heroTitle) heroTimeline.fromTo(heroTitle, { y: homeHeroRise, opacity: .86 }, { y: 0, opacity: 1 }, 0);
        if (heroCopy) heroTimeline.fromTo(heroCopy, { y: compactMotion ? 6 : 10, opacity: .88 }, { y: 0, opacity: 1 }, .14);
        if (heroActions.length) heroTimeline.fromTo(heroActions, { y: compactMotion ? 5 : 8, opacity: .9 }, { y: 0, opacity: 1, stagger: .09 }, .25);
        if (heroImage) heroTimeline.fromTo(heroImage, { scale: .99, opacity: .92 }, { scale: 1, opacity: 1, duration: 1 }, .08);
      }

      /* Older page hero hooks remain supported without hiding their contents. */
      var heroLines = $$('[data-hero-line]');
      if (heroLines.length) {
        gsap.fromTo(heroLines, { y: 12, opacity: .88 }, {
          y: 0, opacity: 1, duration: .72, stagger: .08, delay: .08, ease: 'power2.out'
        });
        var heroDetails = $$('[data-hero]');
        if (heroDetails.length) gsap.fromTo(heroDetails, { y: 8, opacity: .9 }, {
          y: 0, opacity: 1, duration: .62, stagger: .07, delay: .2, ease: 'power2.out'
        });
      }

      /* Existing count-up content. */
      counters.forEach(function (el) {
        var end = parseFloat(el.getAttribute('data-count')) || 0;
        var value = { current: 0 };
        ScrollTrigger.create({
          trigger: el, start: 'top 92%', once: true,
          onEnter: function () {
            gsap.to(value, { current: end, duration: .9, ease: 'power1.out', onUpdate: function () {
              el.textContent = Math.round(value.current);
            } });
          }
        });
      });

      /* Home section headings and previous data-lines headings. */
      var sectionHeadings = $$('.home-section-heading h2, .brand-story h2, .home-consultation h2, .home-faq-heading h2, .home-newsletter h2, [data-lines]');
      sectionHeadings.forEach(function (heading) {
        gsap.fromTo(heading, { y: sectionRise, opacity: .88 }, {
          y: 0, opacity: 1, duration: .65,
          scrollTrigger: { trigger: heading, start: 'top 88%', once: true }
        });
      });

      /* Brand story and section imagery: a restrained scale settle, no clip-path hiding. */
      var storyImage = $('.brand-story-image img');
      if (storyImage) gsap.fromTo(storyImage, { scale: 1.015, opacity: .92 }, {
        scale: 1, opacity: 1, duration: .9,
        scrollTrigger: { trigger: storyImage, start: 'top 84%', once: true }
      });
      var storyDetails = $$('.brand-story-copy > p, .brand-story-copy .home-text-link');
      if (storyDetails.length) gsap.fromTo(storyDetails, { y: 8, opacity: .9 }, {
        y: 0, opacity: 1, duration: .58, stagger: .08,
        scrollTrigger: { trigger: '.brand-story-copy', start: 'top 82%', once: true }
      });
      var ingredientCards = $$('.ingredient-card');
      if (ingredientCards.length && typeof ScrollTrigger.batch === 'function') {
        ScrollTrigger.batch(ingredientCards, {
          start: 'top 88%', once: true, interval: .08,
          onEnter: function (batch) {
            gsap.fromTo(batch, { y: 10, opacity: .9 }, {
              y: 0, opacity: 1, duration: .55, stagger: .07, overwrite: 'auto'
            });
          }
        });
      }
      $$('[data-clip]').forEach(function (box) {
        gsap.fromTo(box, { y: 10, opacity: .92 }, {
          y: 0, opacity: 1, duration: .7,
          scrollTrigger: { trigger: box, start: 'top 84%', once: true }
        });
      });

      /* Product grid: modest, one-time stagger; cards are never set to hidden. */
      var productCards = $$('.product-card');
      if (productCards.length && typeof ScrollTrigger.batch === 'function') {
        ScrollTrigger.batch(productCards, {
          start: 'top 90%', once: true, interval: .08, batchMax: 4,
          onEnter: function (batch) {
            gsap.fromTo(batch, { y: cardRise, opacity: .88 }, {
              y: 0, opacity: 1, duration: .58, stagger: .07, overwrite: 'auto'
            });
          }
        });
      }

      /* Preserve other existing staggered grids and gallery entrances safely. */
      $$('[data-stagger]').forEach(function (grid) {
        var children = Array.prototype.slice.call(grid.children);
        if (!children.length || typeof ScrollTrigger.batch !== 'function') return;
        ScrollTrigger.batch(children, {
          start: 'top 90%', once: true, interval: .08, batchMax: 4,
          onEnter: function (batch) {
            gsap.fromTo(batch, { y: cardRise, opacity: .88 }, {
              y: 0, opacity: 1, duration: .58, stagger: .07, overwrite: 'auto'
            });
          }
        });
      });
      var galleryItems = $$('.g-item');
      if (galleryItems.length && typeof ScrollTrigger.batch === 'function') {
        ScrollTrigger.batch(galleryItems, {
          start: 'top 94%', once: true, interval: .08,
          onEnter: function (batch) {
            gsap.fromTo(batch, { y: 12, opacity: .9 }, {
              y: 0, opacity: 1, duration: .52, stagger: .06, overwrite: 'auto'
            });
          }
        });
      }

      /* Low-amplitude parallax is reserved for larger viewports. */
      if (window.innerWidth >= 881) {
        $$('[data-parallax]').forEach(function (img) {
          var box = img.parentElement;
          if (!box) return;
          gsap.fromTo(img, { yPercent: 0 }, {
            yPercent: function () {
              var imageHeight = img.offsetHeight, boxHeight = box.offsetHeight;
              return imageHeight > boxHeight ? -Math.min(5, ((imageHeight - boxHeight) / imageHeight) * 100) : 0;
            },
            ease: 'none',
            scrollTrigger: { trigger: box, start: 'top bottom', end: 'bottom top', scrub: .5, invalidateOnRefresh: true }
          });
        });
      }

      /* Retain the existing page marquee and progress indicator when present. */
      var track = $('#marquee');
      if (track) gsap.to(track, { xPercent: -50, duration: 60, ease: 'none', repeat: -1 });
      var bar = $('#progress');
      if (bar) gsap.to(bar, { scaleX: 1, ease: 'none', scrollTrigger: { start: 0, end: 'max', scrub: .25 } });

      /* About timeline reveal. */
      var timeline = $('#timeline');
      if (timeline) {
        var line = $('.t-line', timeline);
        if (line) gsap.fromTo(line, { scaleY: 0 }, { scaleY: 1, ease: 'none', scrollTrigger: {
          trigger: timeline, start: 'top 70%', end: 'bottom 70%', scrub: true
        } });
        $$('#timeline > div').forEach(function (entry) {
          gsap.fromTo(entry, { x: -10, opacity: .9 }, {
            x: 0, opacity: 1, duration: .62,
            scrollTrigger: { trigger: entry, start: 'top 85%', once: true }
          });
        });
      }

      /* Consultation, FAQ, and newsletter entrances. */
      ['.home-consultation-copy', '.home-consultation-form', '.home-faq-list', '.home-newsletter-form'].forEach(function (selector) {
        var sectionPart = $(selector);
        if (!sectionPart) return;
        gsap.fromTo(sectionPart, { y: 12, opacity: .9 }, {
          y: 0, opacity: 1, duration: .65,
          scrollTrigger: { trigger: sectionPart, start: 'top 88%', once: true }
        });
      });

      /* Keep the existing desktop ritual sequence; small screens use the static list. */
      var ritual = $('#ritual');
      if (ritual && typeof gsap.matchMedia === 'function') {
        var media = gsap.matchMedia();
        media.add('(min-width: 881px) and (min-height: 600px)', function () {
          var steps = $$('.r-step', ritual);
          var images = $$('.ritual-visual img', ritual);
          var ritualBar = $('.ritual-bar', ritual);
          images.slice(1).forEach(function (img) {
            gsap.set(img, { display: 'block', autoAlpha: 0, scale: 1.01 });
          });
          var sequence = gsap.timeline({
            defaults: { ease: 'none' },
            scrollTrigger: {
              trigger: ritual, start: 'top top', end: '+=260%', pin: true, scrub: .65, anticipatePin: 1,
              onUpdate: function (self) {
                var active = Math.min(steps.length - 1, Math.floor(self.progress * steps.length));
                steps.forEach(function (step, index) { step.classList.toggle('on', index === active); });
              }
            }
          });
          images.slice(1).forEach(function (img, index) {
            sequence.to(img, { autoAlpha: 1, scale: 1, duration: .55 }, (index + 1) - .25);
          });
          if (ritualBar) sequence.to(ritualBar, { scaleX: 1, duration: 4 }, 0);
          return function () {
            steps.forEach(function (step, index) { step.classList.toggle('on', index === 0); });
          };
        });
        media.add('(max-width: 880px), (max-height: 599px)', function () {
          ritual.classList.add('ritual-static');
          return function () { ritual.classList.remove('ritual-static'); };
        });
      }

      /* Existing hero cards remain available on pages that still use these hooks. */
      var heroCards = $$('[data-hero-card]');
      if (heroCards.length) gsap.fromTo(heroCards, { y: 10, opacity: .92 }, {
        y: 0, opacity: 1, duration: .58, stagger: .08, delay: .18
      });
    });

    document.documentElement.classList.add('gsap-ready');
    window.addEventListener('load', requestScrollRefresh);
    document.addEventListener('load', function (event) {
      if (event.target && event.target.tagName === 'IMG') requestScrollRefresh();
    }, true);
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(requestScrollRefresh);

    var consultForm = $('.home-consultation-form');
    if (consultForm && window.MutationObserver) {
      new MutationObserver(requestScrollRefresh).observe(consultForm, {
        childList: true, subtree: true, characterData: true
      });
    }
  } catch (animationError) {
    if (motionContext) motionContext.revert();
    document.documentElement.classList.remove('gsap-ready');
    document.documentElement.classList.add('no-gsap');
    setCountersFinal();
  }
})();
