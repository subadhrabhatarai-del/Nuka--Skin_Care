/* Nuka Skincare - site behaviour + GSAP / ScrollTrigger motion.
   GSAP is loaded from the CDN in Site.master. If it is blocked (offline) or the visitor
   prefers reduced motion, every page still works: nothing is hidden by CSS, and
   the <html> element gets the "no-gsap" class so static fallbacks apply. */
(function () {
  'use strict';
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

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
  if (toTop) toTop.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: 'smooth' }); });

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
      setTimeout(function () { var p = $('#products'); if (p) p.scrollIntoView({ behavior: 'smooth' }); }, 400);
    }
  }

  // gallery filter + lightbox
  var chips = $$('.chip'), items = $$('.g-item'), lb = $('#lightbox');
  function applyFilter(f) {
    items.forEach(function (g) {
      g.classList.toggle('hide', f !== 'all' && g.getAttribute('data-c').indexOf(f) < 0);
    });
    if (window.gsap && !noMotion) {
      var vis = items.filter(function (g) { return !g.classList.contains('hide'); });
      gsap.fromTo(vis, { autoAlpha: 0, y: 24, scale: .96 }, { autoAlpha: 1, y: 0, scale: 1, duration: .6, stagger: .06, ease: 'power3.out', overwrite: true });
    }
    if (window.ScrollTrigger) setTimeout(function () { ScrollTrigger.refresh(); }, 80);
  }
  function openLb(g) {
    var img = $('img', g), lbImg = $('#lbImg'); if (!lb || !img || !lbImg) return;
    lbImg.src = img.src; lbImg.alt = img.alt; lb.classList.add('open');
  }
  function closeLb() { if (lb) lb.classList.remove('open'); }

  var noMotion = !!(window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);
  chips.forEach(function (c) {
    c.addEventListener('click', function () {
      chips.forEach(function (x) { x.classList.remove('active'); });
      c.classList.add('active'); applyFilter(c.getAttribute('data-f'));
    });
  });
  if (lb) {
    items.forEach(function (g) {
      g.addEventListener('click', function () { openLb(g); });
      g.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); openLb(g); } });
    });
    lb.addEventListener('click', closeLb);
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') closeLb(); });
  }

  /* ---------- motion ---------- */
  var counters = $$('[data-count]');
  function setCountersFinal() { counters.forEach(function (el) { el.textContent = el.getAttribute('data-count'); }); }

  if (noMotion || !window.gsap || !window.ScrollTrigger) {
    document.documentElement.classList.add('no-gsap');
    setCountersFinal();
    return;
  }

  gsap.registerPlugin(ScrollTrigger);
  gsap.defaults({ ease: 'power3.out' });
  ScrollTrigger.config({ ignoreMobileResize: true });

  /* 1. Hero / page-hero entrance: one orchestrated sequence */
  var heroLines = $$('[data-hero-line]');
  if (heroLines.length) {
    var tl = gsap.timeline({ delay: .15 });
    var frame = $('[data-hero-frame]');
    if (frame) {
      tl.from(frame, { clipPath: 'inset(100% 0% 0% 0%)', duration: 1.5, ease: 'power4.inOut' }, 0)
        .from($('img', frame), { scale: 1.3, duration: 1.8, ease: 'power3.out' }, 0);
    }
    tl.from(heroLines, { yPercent: 115, duration: 1.1, stagger: .14, ease: 'power4.out' }, .2)
      .from($$('[data-hero]'), { autoAlpha: 0, y: 22, duration: .8, stagger: .1 }, .55);
    var cards = $$('[data-hero-card]');
    if (cards.length) tl.from(cards, { autoAlpha: 0, scale: .6, y: 20, duration: .9, stagger: .2, ease: 'back.out(1.6)' }, 1.1);
  }

  /* 2. Counters (start when visible) */
  counters.forEach(function (el) {
    var end = parseFloat(el.getAttribute('data-count')) || 0, o = { v: 0 };
    ScrollTrigger.create({
      trigger: el, start: 'top 92%', once: true,
      onEnter: function () {
        gsap.to(o, { v: end, duration: 1.8, ease: 'power2.out', onUpdate: function () { el.textContent = Math.round(o.v); } });
      }
    });
  });

  /* 3. Headings: masked line reveal */
  $$('[data-lines]').forEach(function (h) {
    h.innerHTML = '<span class="line"><span>' + h.innerHTML + '</span></span>';
    gsap.from($('.line > span', h), {
      yPercent: 115, duration: 1, ease: 'power4.out',
      scrollTrigger: { trigger: h, start: 'top 88%', once: true }
    });
  });

  /* 4. Image reveal: clip-path wipe + settle */
  $$('[data-clip]').forEach(function (box) {
    var img = $('img', box);
    var t = gsap.timeline({ scrollTrigger: { trigger: box, start: 'top 82%', once: true } });
    t.from(box, { clipPath: 'inset(0% 0% 100% 0%)', duration: 1.3, ease: 'power4.inOut' })
     .from(img, { scale: 1.25, duration: 1.6 }, 0);
  });

  /* 5. Parallax: images taller than their frame drift as you scroll (scrubbed) */
  $$('[data-parallax]').forEach(function (img) {
    var box = img.parentElement;
    gsap.fromTo(img, { yPercent: 0 }, {
      yPercent: function () {
        var h = img.offsetHeight, b = box.offsetHeight;
        return h > b ? -((h - b) / h) * 100 : 0;
      },
      ease: 'none',
      scrollTrigger: { trigger: box, start: 'top bottom', end: 'bottom top', scrub: true, invalidateOnRefresh: true }
    });
  });

  /* 6. Card grids: staggered batch entrance */
  $$('[data-stagger]').forEach(function (grid) {
    var kids = Array.prototype.slice.call(grid.children);
    gsap.set(kids, { autoAlpha: 0, y: 48 });
    ScrollTrigger.batch(kids, {
      start: 'top 90%', once: true, interval: .1, batchMax: 4,
      onEnter: function (b) { gsap.to(b, { autoAlpha: 1, y: 0, duration: .9, stagger: .12, overwrite: true }); }
    });
  });
  var gItems = $$('.g-item');
  if (gItems.length) {
    gsap.set(gItems, { autoAlpha: 0, y: 40 });
    ScrollTrigger.batch(gItems, {
      start: 'top 94%', once: true, interval: .1,
      onEnter: function (b) { gsap.to(b, { autoAlpha: 1, y: 0, duration: .8, stagger: .08, overwrite: true }); }
    });
  }

  /* 7. Marquee: constant drift that speeds up with scroll velocity */
  var track = $('#marquee');
  if (track) {
    var drift = gsap.to(track, { xPercent: -50, duration: 38, ease: 'none', repeat: -1 });
    ScrollTrigger.create({
      start: 0, end: 'max',
      onUpdate: function (self) {
        var v = Math.min(5, 1 + Math.abs(self.getVelocity()) / 350);
        gsap.to(drift, { timeScale: v, duration: .2, overwrite: true });
        gsap.to(drift, { timeScale: 1, duration: 1, delay: .2 });
      }
    });
  }

  /* 8. Page scroll progress bar */
  var bar = $('#progress');
  if (bar) gsap.to(bar, { scaleX: 1, ease: 'none', scrollTrigger: { start: 0, end: 'max', scrub: .2 } });

  /* 9. About timeline: line draws as you scroll, entries slide in */
  var tlEl = $('#timeline');
  if (tlEl) {
    gsap.to($('.t-line', tlEl), { scaleY: 1, ease: 'none', scrollTrigger: { trigger: tlEl, start: 'top 70%', end: 'bottom 70%', scrub: true } });
    $$('#timeline > div').forEach(function (d) {
      gsap.from(d, { autoAlpha: 0, x: -30, duration: .9, scrollTrigger: { trigger: d, start: 'top 85%', once: true } });
    });
  }

  /* 10. Ritual: pinned, scrubbed four-step sequence (desktop). Static list on small screens. */
  var ritual = $('#ritual');
  if (ritual) {
    var mm = gsap.matchMedia();
    mm.add('(min-width: 881px) and (min-height: 600px)', function () {
      var steps = $$('.r-step', ritual), imgs = $$('.ritual-visual img', ritual), rbar = $('.ritual-bar', ritual);
      var tlr = gsap.timeline({
        defaults: { ease: 'none' },
        scrollTrigger: {
          trigger: ritual, start: 'top top', end: '+=260%', pin: true, scrub: .6, anticipatePin: 1,
          onUpdate: function (self) {
            var i = Math.min(steps.length - 1, Math.floor(self.progress * steps.length));
            steps.forEach(function (s, n) { s.classList.toggle('on', n === i); });
          }
        }
      });
      imgs.slice(1).forEach(function (img, n) {
        gsap.set(img, { autoAlpha: 0, scale: 1.12 });
        tlr.to(img, { autoAlpha: 1, scale: 1, duration: .6 }, (n + 1) * 1 - .3);
      });
      tlr.to(rbar, { scaleX: 1, duration: 4 }, 0);
      return function () { steps.forEach(function (s, n) { s.classList.toggle('on', n === 0); }); };
    });
    mm.add('(max-width: 880px), (max-height: 599px)', function () {
      ritual.classList.add('ritual-static');
      return function () { ritual.classList.remove('ritual-static'); };
    });
  }

  /* 11. Keep trigger positions right when layout changes */
  var docs = $('.section.docs');
  if (docs && window.MutationObserver) {
    new MutationObserver(function () { setTimeout(function () { ScrollTrigger.refresh(); }, 800); })
      .observe(docs, { attributes: true, attributeFilter: ['class'] });
  }
  window.addEventListener('load', function () { ScrollTrigger.refresh(); });
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(function () { ScrollTrigger.refresh(); });
})();
