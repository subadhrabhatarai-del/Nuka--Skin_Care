/* NUKA — site behaviour and motion.
   Part 1 (UI) needs no libraries: menu, search, filters, lightbox, FAQ all work on their own.
   Part 2 (motion) needs GSAP, ScrollTrigger, SplitText, Flip and Lenis (self-hosted in /Scripts/vendor).
   If any of them is missing, or the visitor prefers reduced motion, Part 2 is skipped and the page
   stays fully usable (<html> gets .no-gsap, which also removes the intro curtain). */
(function () {
  'use strict';
  if (window.__nukaInit) return;
  window.__nukaInit = true;

  var root = document.documentElement;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };
  var reduced = root.classList.contains('reduced');
  var fine = !!(window.matchMedia && window.matchMedia('(hover:hover) and (pointer:fine)').matches);
  var hasLibs = !!(window.gsap && window.ScrollTrigger && window.SplitText && window.Flip);
  var motion = !reduced && hasLibs;
  var lenis = null;

  /* =====================================================================
     PART 1 — UI (no libraries required)
     ===================================================================== */
  var nav = $('#nav'), pill = $('#navPill');
  var burger = $('#burger'), menu = $('#menu');
  var searchBox = $('#search'), searchToggle = $('#searchToggle');
  var q = $('#q'), mq = $('#mq'), sug = $('#sug');
  var toTop = $('#toTop');
  var menuLinkSpans = [];

  function toast(msg, type) {
    var t = $('#toast'); if (!t) return;
    t.textContent = msg;
    t.classList.remove('is-ok', 'is-error');
    t.classList.add(type === 'error' ? 'is-error' : 'is-ok', 'show');
    clearTimeout(toast._t); toast._t = setTimeout(function () { t.classList.remove('show'); }, type === 'error' ? 4500 : 3000);
  }
  window.nukaToast = toast;
  window.nukaScrollTo = function (el) {
    if (!el) return;
    if (lenis) lenis.scrollTo(el, { offset: -90 });
    else el.scrollIntoView({ behavior: 'smooth', block: 'start' });
  };

  /* --- active nav link --- */
  (function () {
    var cur = (location.pathname.split('/').pop() || 'default').toLowerCase().replace('.aspx', '') || 'default';
    $$('.nav-links a').forEach(function (a) {
      var href = (a.getAttribute('href') || '').toLowerCase();
      var page = href.split('#')[0].split('?')[0].replace('.aspx', '');
      var isShop = href.indexOf('#products') > -1;
      var active = isShop ? (cur === 'default' && location.hash === '#products') : page === cur;
      if (active) { a.classList.add('active'); a.setAttribute('aria-current', 'page'); }
    });
  })();

  /* --- full-screen menu --- */
  function setMenu(open) {
    if (!menu || !burger) return;
    menu.classList.toggle('open', open);
    menu.setAttribute('aria-hidden', open ? 'false' : 'true');
    burger.setAttribute('aria-expanded', open ? 'true' : 'false');
    burger.setAttribute('aria-label', open ? 'Close navigation menu' : 'Open navigation menu');
    root.classList.toggle('menu-open', open);
    if (lenis) { open ? lenis.stop() : lenis.start(); }
    if (open && motion && menuLinkSpans.length) {
      gsap.fromTo(menuLinkSpans, { yPercent: 110 }, { yPercent: 0, duration: .9, stagger: .06, ease: 'expo.out', delay: .25, overwrite: true });
      gsap.fromTo('.overlay-search, .overlay-foot', { opacity: 0 }, { opacity: 1, duration: .8, delay: .5, overwrite: true });
    }
  }
  if (burger && menu) {
    burger.addEventListener('click', function () { setMenu(!menu.classList.contains('open')); });
    menu.addEventListener('click', function (e) { if (e.target.closest && e.target.closest('a')) setMenu(false); });
    window.addEventListener('resize', function () { if (window.innerWidth > 960) setMenu(false); });
  }

  /* --- search: toggle (desktop), enter / button -> Default.aspx?q=, suggestions --- */
  var SUGGEST = [
    ['Glow Boost Serum', 'Serum'], ['Essence Gel Mask', 'Mask'], ['Velvet Red Lipstick', 'Lipstick'],
    ['Noble Essence Perfume', 'Perfume'], ['AHA + BHA Peel', 'Peel'], ['Red Ritual Set', 'Set'], ['Botanical Leaf Extract', 'Botanical']
  ];
  function goSearch(v) {
    v = (v || '').trim();
    if (!v) { toast('Type something to search'); return; }
    location.href = 'Default.aspx?q=' + encodeURIComponent(v) + '#products';
  }
  function setSearch(open) {
    if (!searchBox || !searchToggle) return;
    searchBox.classList.toggle('open', open);
    searchToggle.setAttribute('aria-expanded', open ? 'true' : 'false');
    if (open && q) setTimeout(function () { q.focus(); }, 60);
    if (!open && sug) sug.classList.remove('show');
  }
  if (searchToggle) searchToggle.addEventListener('click', function () { setSearch(!searchBox.classList.contains('open')); });
  document.addEventListener('click', function (e) {
    if (searchBox && searchBox.classList.contains('open') && !searchBox.contains(e.target)) setSearch(false);
  });
  if (q) {
    q.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); goSearch(q.value); } });
    var qb = $('#qBtn'); if (qb) qb.addEventListener('click', function () { goSearch(q.value); });
    q.addEventListener('input', function () {
      var v = q.value.trim().toLowerCase();
      if (!sug) return;
      if (!v) { sug.classList.remove('show'); sug.innerHTML = ''; return; }
      var hits = SUGGEST.filter(function (s) { return s[0].toLowerCase().indexOf(v) > -1 || s[1].toLowerCase().indexOf(v) > -1; }).slice(0, 5);
      if (!hits.length) { sug.classList.remove('show'); return; }
      sug.innerHTML = hits.map(function (s) {
        return '<a href="Default.aspx?q=' + encodeURIComponent(s[1]) + '#products">' + s[0] + '<small>' + s[1] + '</small></a>';
      }).join('');
      sug.classList.add('show');
    });
  }
  if (mq) mq.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); goSearch(mq.value); } });
  (function () {
    var m = /[?&]q=([^&#]*)/.exec(location.search);
    if (!m) return;
    var val = ''; try { val = decodeURIComponent(m[1].replace(/\+/g, ' ')); } catch (ignore) {}
    if (q) q.value = val; if (mq) mq.value = val;
  })();

  document.addEventListener('keydown', function (e) {
    if (e.key !== 'Escape') return;
    if (menu && menu.classList.contains('open')) { setMenu(false); if (burger) burger.focus(); }
    if (searchBox && searchBox.classList.contains('open')) { setSearch(false); if (searchToggle) searchToggle.focus(); }
  });

  /* --- back to top, nav hide/show --- */
  var lastY = window.pageYOffset;
  function onScroll() {
    var y = window.pageYOffset || root.scrollTop;
    if (toTop) toTop.classList.toggle('show', y > 600);
    if (nav) {
      var down = y > lastY + 4, up = y < lastY - 4;
      var locked = (menu && menu.classList.contains('open')) || (searchBox && searchBox.classList.contains('open'));
      var hide = null;
      if (y < 160 || up || locked) hide = false; else if (down) hide = true;
      if (hide !== null && nav.classList.contains('is-hidden') !== hide) {
        nav.classList.toggle('is-hidden', hide);
        if (motion && window.__nukaReady && pill) gsap.to(pill, { yPercent: hide ? -170 : 0, duration: .6, ease: 'power3.out', overwrite: 'auto' });
      }
    }
    if (Math.abs(y - lastY) > 4) lastY = y;
  }
  window.addEventListener('scroll', onScroll, { passive: true }); onScroll();
  if (toTop) toTop.addEventListener('click', function () {
    if (lenis) lenis.scrollTo(0, { duration: 1.4 }); else window.scrollTo({ top: 0, behavior: reduced ? 'auto' : 'smooth' });
  });

  /* --- product filter chips (Home) --- */
  var grid = $('#productGrid');
  var chipWrap = $('#productChips');
  var products = grid ? $$('.product', grid) : [];
  function groupOf(cat) {
    cat = (cat || '').toLowerCase();
    if (/perfume|fragrance|scent/.test(cat)) return 'fragrance';
    if (/lip|colour|color|makeup/.test(cat)) return 'colour';
    return 'skincare';
  }
  function layoutProducts(filter, animate) {
    var visible = [];
    var state = (animate && motion) ? Flip.getState(products) : null;
    products.forEach(function (p) {
      var show = filter === 'all' || groupOf(p.getAttribute('data-cat')) === filter;
      p.style.display = show ? '' : 'none';
      if (show) visible.push(p);
    });
    visible.forEach(function (p, i) { p.classList.toggle('lift', i % 2 === 1); });
    if (state) {
      Flip.from(state, {
        duration: .85, ease: 'power3.inOut', absolute: true, stagger: .03,
        onEnter: function (els) { return gsap.fromTo(els, { opacity: 0, scale: .92 }, { opacity: 1, scale: 1, duration: .6, delay: .25 }); },
        onLeave: function (els) { return gsap.to(els, { opacity: 0, scale: .92, duration: .35 }); }
      });
      setTimeout(function () { if (window.ScrollTrigger) ScrollTrigger.refresh(); }, 950);
    }
  }
  if (grid && chipWrap) {
    layoutProducts('all', false);
    $$('.chip', chipWrap).forEach(function (chip) {
      chip.addEventListener('click', function () {
        $$('.chip', chipWrap).forEach(function (c) { var on = c === chip; c.classList.toggle('is-on', on); c.setAttribute('aria-pressed', on ? 'true' : 'false'); });
        layoutProducts(chip.getAttribute('data-filter'), true);
      });
    });
  }

  /* --- gallery: filter + lightbox --- */
  var gallery = $('#gallery');
  var gItems = gallery ? $$('.g-item', gallery) : [];
  var lb = $('#lightbox'), lbImg = $('#lbImg'), lbCap = $('#lbCap');
  var lbIndex = 0, lbReturn = null;
  function visibleItems() { return gItems.filter(function (g) { return !g.classList.contains('hide'); }); }
  function applyGalleryFilter(f, chips) {
    var state = motion ? Flip.getState(gItems) : null;
    gItems.forEach(function (g) {
      var show = f === 'all' || (' ' + g.getAttribute('data-c') + ' ').indexOf(' ' + f + ' ') > -1;
      g.classList.toggle('hide', !show);
    });
    chips.forEach(function (c) { var on = c.getAttribute('data-f') === f; c.classList.toggle('is-on', on); c.setAttribute('aria-pressed', on ? 'true' : 'false'); });
    var n = visibleItems().length, st = $('#galleryStatus');
    if (st) st.textContent = n + (n === 1 ? ' image shown.' : ' images shown.');
    if (state) {
      Flip.from(state, {
        duration: .85, ease: 'power3.inOut', absolute: true, stagger: .03,
        onEnter: function (els) { return gsap.fromTo(els, { opacity: 0, scale: .92 }, { opacity: 1, scale: 1, duration: .6, delay: .25 }); },
        onLeave: function (els) { return gsap.to(els, { opacity: 0, scale: .92, duration: .35 }); }
      });
      setTimeout(function () { ScrollTrigger.refresh(); }, 950);
    }
  }
  function showLb(i, dir) {
    var list = visibleItems(); if (!list.length) return;
    lbIndex = (i + list.length) % list.length;
    var g = list[lbIndex], img = $('img', g);
    lbImg.src = img.currentSrc || img.src; lbImg.alt = img.alt;
    if (lbCap) lbCap.textContent = ($('figcaption', g) || {}).textContent || '';
    if (motion && dir) gsap.fromTo('.lb-fig', { opacity: 0, x: dir * 50 }, { opacity: 1, x: 0, duration: .6, ease: 'power3.out' });
  }
  function openLb(g) {
    if (!lb) return;
    lbReturn = g;
    showLb(visibleItems().indexOf(g), 0);
    lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false');
    if (lenis) lenis.stop(); else root.classList.add('menu-open');
    var close = $('#lbClose'); if (close) close.focus();
    if (motion) {
      var from = $('img', g).getBoundingClientRect();
      var go = function () {
        var to = lbImg.getBoundingClientRect(); if (!to.width) return;
        gsap.fromTo(lbImg, { x: (from.left + from.width / 2) - (to.left + to.width / 2), y: (from.top + from.height / 2) - (to.top + to.height / 2), scale: from.width / to.width }, { x: 0, y: 0, scale: 1, duration: .9, ease: 'expo.out', clearProps: 'transform' });
        gsap.from('#lbCap, .lb-btn', { opacity: 0, duration: .6, delay: .25 });
      };
      if (lbImg.complete && lbImg.naturalWidth) go(); else lbImg.onload = go;
    }
  }
  function closeLb() {
    if (!lb || !lb.classList.contains('open')) return;
    lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true');
    if (lenis) lenis.start(); else root.classList.remove('menu-open');
    if (lbReturn) lbReturn.focus(); lbReturn = null;
  }
  if (gallery) {
    var gChips = $$('.gallery-filters .chip');
    gChips.forEach(function (c) { c.addEventListener('click', function () { applyGalleryFilter(c.getAttribute('data-f'), gChips); }); });
    gItems.forEach(function (g) {
      g.addEventListener('click', function () { openLb(g); });
      g.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); openLb(g); } });
    });
    if (lb) {
      $('#lbClose').addEventListener('click', closeLb);
      $('#lbPrev').addEventListener('click', function () { showLb(lbIndex - 1, -1); });
      $('#lbNext').addEventListener('click', function () { showLb(lbIndex + 1, 1); });
      lb.addEventListener('click', function (e) { if (e.target === lb) closeLb(); });
      document.addEventListener('keydown', function (e) {
        if (!lb.classList.contains('open')) return;
        if (e.key === 'Escape') { e.preventDefault(); closeLb(); }
        else if (e.key === 'ArrowLeft') showLb(lbIndex - 1, -1);
        else if (e.key === 'ArrowRight') showLb(lbIndex + 1, 1);
        else if (e.key === 'Tab') {
          var btns = $$('.lb-btn', lb), i = btns.indexOf(document.activeElement);
          e.preventDefault();
          btns[(i + (e.shiftKey ? -1 : 1) + btns.length) % btns.length].focus();
        }
      });
    }
  }

  /* --- ingredient panels: state only; GSAP adds the easing below --- */
  var panels = $$('#panels .panel');
  function setPanel(p, animate) {
    panels.forEach(function (x) {
      var open = x === p;
      x.classList.toggle('is-open', open);
      if (animate && motion && window.innerWidth > 960) {
        gsap.to(x, { flexGrow: open ? 3.4 : 1, duration: .9, ease: 'power3.inOut', overwrite: true });
        gsap.to($('p', x), { opacity: open ? 1 : 0, maxHeight: open ? 128 : 0, duration: .6, delay: open ? .2 : 0, ease: 'power2.out', overwrite: true });
        gsap.to($('img', x), { scale: open ? 1 : 1.08, duration: 1.2, ease: 'power3.out', overwrite: true });
      }
    });
  }
  panels.forEach(function (p) {
    p.addEventListener('click', function () { setPanel(p, true); });
    p.addEventListener('focus', function () { setPanel(p, true); });
    if (fine) p.addEventListener('mouseenter', function () { setPanel(p, true); });
  });

  /* --- FAQ: native <details> unless GSAP is running (see below) --- */

  if (!motion) {
    root.classList.add('no-gsap');
    return;
  }

  /* =====================================================================
     PART 2 — MOTION
     ===================================================================== */
  window.__nukaReady = true;
  gsap.registerPlugin(ScrollTrigger, SplitText, Flip);
  gsap.defaults({ ease: 'power3.out' });
  ScrollTrigger.config({ ignoreMobileResize: true });

  var curtain = $('#curtain');
  var seen = false;
  try { seen = sessionStorage.getItem('nuka-seen') === '1'; sessionStorage.setItem('nuka-seen', '1'); } catch (ignore) {}

  function splitChars(el) {
    if (!el) return [];
    var logo = el.querySelector('img');
    if (logo) return [logo];
    var txt = el.textContent; el.textContent = '';
    return txt.split('').map(function (c) {
      var s = document.createElement('span'); s.className = 'ch'; s.textContent = c; el.appendChild(s); return s;
    });
  }
  function safe(fn) { try { fn(); } catch (err) { if (window.console) console.warn('[nuka] motion step skipped:', err); } }

  /* --- smooth scroll (desktop pointers only; touch keeps native momentum) --- */
  if (fine && window.Lenis) {
    safe(function () {
      lenis = new Lenis({ duration: 1.15, easing: function (t) { return Math.min(1, 1.001 - Math.pow(2, -10 * t)); } });
      lenis.on('scroll', ScrollTrigger.update);
      gsap.ticker.add(function (t) { lenis.raf(t * 1000); });
      gsap.ticker.lagSmoothing(0);
      root.classList.add('lenis', 'lenis-smooth');
    });
  }
  function scrollToTarget(el, immediate) {
    var off = -88;
    if (lenis) lenis.scrollTo(el, { offset: off, immediate: !!immediate, duration: 1.5 });
    else window.scrollTo({ top: el.getBoundingClientRect().top + window.pageYOffset + off, behavior: immediate ? 'auto' : 'smooth' });
  }
  function samePage(u) {
    var norm = function (p) { return p.toLowerCase().replace(/default\.aspx$/, '').replace(/\/+$/, ''); };
    return u.origin === location.origin && norm(u.pathname) === norm(location.pathname) && u.search === location.search;
  }

  /* --- link handling: in-page anchors scroll smoothly; page links get the curtain wipe --- */
  var leaving = false;
  document.addEventListener('click', function (e) {
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a || e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    if (a.target && a.target !== '_self') return;
    var raw = a.getAttribute('href');
    if (/^(mailto:|tel:|javascript:)/i.test(raw) || raw === '#') return;
    var u; try { u = new URL(a.href, location.href); } catch (ignore) { return; }
    if (u.origin !== location.origin) return;
    if (u.hash && samePage(u)) {
      var t = document.getElementById(u.hash.slice(1));
      if (t) { e.preventDefault(); scrollToTarget(t); history.replaceState(null, '', u.hash); }
      return;
    }
    if (a.hasAttribute('download') || leaving || !curtain) return;
    e.preventDefault(); leaving = true;
    gsap.set(curtain, { display: 'grid', yPercent: 100 });
    gsap.to(curtain, { yPercent: 0, duration: .75, ease: 'expo.inOut', onComplete: function () { location.href = a.href; } });
  });
  window.addEventListener('pageshow', function (e) {
    if (e.persisted && curtain) { leaving = false; gsap.set(curtain, { display: 'none' }); }
  });

  /* --- progress bar --- */
  safe(function () {
    var bar = $('#progress');
    if (bar) gsap.to(bar, { scaleX: 1, ease: 'none', scrollTrigger: { start: 0, end: 'max', scrub: .2 } });
  });

  /* --- cursor + magnetic buttons (fine pointers) --- */
  if (fine) safe(function () {
    var cur = $('#cursor'), label = $('span', cur);
    var cx = gsap.quickTo(cur, 'x', { duration: .4, ease: 'power3' }), cy = gsap.quickTo(cur, 'y', { duration: .4, ease: 'power3' });
    var shown = false;
    window.addEventListener('mousemove', function (e) {
      if (!shown) { shown = true; gsap.set(cur, { x: e.clientX, y: e.clientY }); gsap.to(cur, { opacity: 1, duration: .4 }); }
      cx(e.clientX); cy(e.clientY);
    }, { passive: true });
    document.addEventListener('mouseleave', function () { gsap.to(cur, { opacity: 0, duration: .3 }); shown = false; });
    document.addEventListener('mouseover', function (e) {
      var view = e.target.closest && e.target.closest('[data-cursor]');
      var link = e.target.closest && e.target.closest('a, button, summary, .panel, input, select, textarea, label');
      if (view) {
        label.textContent = view.getAttribute('data-cursor');
        gsap.to(cur, { scale: 1.9, duration: .45, overwrite: 'auto' });
        gsap.to(label, { opacity: 1, scale: 1 / 1.9, duration: .3, overwrite: 'auto' });
      } else {
        gsap.to(cur, { scale: link ? 1.45 : 1, duration: .4, overwrite: 'auto' });
        gsap.to(label, { opacity: 0, duration: .2, overwrite: 'auto' });
      }
    });
    $$('[data-magnetic]').forEach(function (el) {
      el.addEventListener('mousemove', function (e) {
        var r = el.getBoundingClientRect();
        gsap.to(el, { x: (e.clientX - r.left - r.width / 2) * .28, y: (e.clientY - r.top - r.height / 2) * .38, duration: .5, ease: 'power3.out' });
      });
      el.addEventListener('mouseleave', function () { gsap.to(el, { x: 0, y: 0, duration: 1, ease: 'elastic.out(1,.45)' }); });
    });
  });

  /* --- menu link masks --- */
  $$('.overlay-links a').forEach(function (a) {
    var s = document.createElement('span'); s.textContent = a.textContent; a.textContent = ''; a.appendChild(s); menuLinkSpans.push(s);
  });

  /* --- FAQ accordion with eased height --- */
  safe(function () {
    var list = $('#faqList'); if (!list) return;
    var busy = false;
    $$('details', list).forEach(function (d) {
      var sum = $('summary', d), ans = $('.faq-a', d);
      sum.addEventListener('click', function (e) {
        e.preventDefault(); if (busy) return;
        busy = true;
        var done = function () { busy = false; ScrollTrigger.refresh(); };
        if (d.open) {
          gsap.to(ans, { height: 0, duration: .55, ease: 'power3.inOut', onComplete: function () { d.open = false; gsap.set(ans, { clearProps: 'height' }); done(); } });
        } else {
          $$('details[open]', list).forEach(function (o) {
            if (o === d) return;
            var oa = $('.faq-a', o);
            gsap.to(oa, { height: 0, duration: .5, ease: 'power3.inOut', onComplete: function () { o.open = false; gsap.set(oa, { clearProps: 'height' }); } });
          });
          d.open = true;
          gsap.fromTo(ans, { height: 0 }, { height: 'auto', duration: .7, ease: 'power3.out', onComplete: function () { gsap.set(ans, { clearProps: 'height' }); done(); } });
        }
      });
    });
  });

  /* --- build everything once fonts are ready, then play the intro --- */
  function build() {
    var heroTl = gsap.timeline({ paused: true });

    /* hero / page-title sequence (starts as the curtain lifts) */
    safe(function () {
      var media = $('[data-hero-media]');
      if (media) {
        var img = $('img', media);
        gsap.set(img, { scale: 1.12 });
        heroTl.fromTo(media, { clipPath: 'inset(8% 5% 8% 5% round 44px)' }, { clipPath: 'inset(0% 0% 0% 0% round 0px)', duration: 1.7, ease: 'expo.inOut' }, 0);
        heroTl.from(img, { scale: 1.4, duration: 2.2, ease: 'expo.out' }, 0);
      }
      var title = $('[data-hero-title]');
      if (title) {
        var sp = SplitText.create(title, { type: 'lines', mask: 'lines' });
        heroTl.from(sp.lines, { yPercent: 115, duration: 1.4, ease: 'expo.out', stagger: .11 }, .5);
      }
      var fades = $$('[data-hero-fade]');
      if (fades.length) heroTl.from(fades, { y: 30, opacity: 0, duration: 1.1, ease: 'power3.out', stagger: .12 }, .9);
      var heroImg = $('[data-hero-img]');
      if (heroImg) heroTl.fromTo(heroImg, { clipPath: 'inset(0 0 100% 0)' }, { clipPath: 'inset(0 0 0% 0)', duration: 1.5, ease: 'expo.out' }, .55);
      var items = $$('.cart-item, .cart-summary, .cart-empty, .auth-form .field, .auth-form .btn, .auth-form .alt-link, .auth-art');
      if (items.length) heroTl.from(items, { y: 28, opacity: 0, duration: .9, stagger: .08, ease: 'power3.out' }, .8);
      heroTl.from('.nav-pill', { yPercent: -170, duration: 1.2, ease: 'expo.out' }, .7);
    });

    /* hero scroll: slow drift, content eases away */
    safe(function () {
      var hero = $('.hero'); if (!hero) return;
      var tl = gsap.timeline({ defaults: { ease: 'none' }, scrollTrigger: { trigger: hero, start: 'top top', end: 'bottom top', scrub: true } });
      tl.to($('.hero-media img'), { yPercent: 5 }, 0);
      tl.to($('.hero-inner'), { yPercent: -14, opacity: 0 }, 0);
    });

    /* statement: words light up as you read */
    safe(function () {
      var p = $('[data-statement]'); if (!p) return;
      var nodes = Array.prototype.slice.call(p.childNodes); p.textContent = '';
      var words = [];
      nodes.forEach(function (n) {
        if (n.nodeType === 3) {
          n.textContent.split(/(\s+)/).forEach(function (tok) {
            if (!tok) return;
            if (/^\s+$/.test(tok)) { p.appendChild(document.createTextNode(' ')); return; }
            var s = document.createElement('span'); s.className = 'w'; s.textContent = tok; p.appendChild(s); words.push(s);
          });
        } else { n.classList.add('w'); p.appendChild(n); words.push(n); }
      });
      gsap.fromTo(words, { opacity: .16 }, { opacity: 1, ease: 'none', stagger: .12, scrollTrigger: { trigger: p, start: 'top 82%', end: 'bottom 52%', scrub: .6 } });
    });

    /* headings: lines rise out of a mask */
    safe(function () {
      $$('[data-lines]').forEach(function (h) {
        SplitText.create(h, {
          type: 'lines', mask: 'lines', autoSplit: true,
          onSplit: function (self) {
            return gsap.from(self.lines, { yPercent: 115, duration: 1.2, ease: 'expo.out', stagger: .09, scrollTrigger: { trigger: h, start: 'top 88%', once: true } });
          }
        });
      });
    });

    /* shop-by-concern list: hover preview follows the cursor */
    safe(function () {
      var list = $('#concernList'); if (!list) return;
      var lis = $$('li', list);
      gsap.set(lis, { clipPath: 'inset(0 0 100% 0)' });
      ScrollTrigger.create({ trigger: list, start: 'top 85%', once: true, onEnter: function () {
        gsap.to(lis, { clipPath: 'inset(0 0 0% 0)', duration: 1.1, stagger: .1, ease: 'expo.out', clearProps: 'clipPath' });
        gsap.from($$('.concern-name', list), { yPercent: 50, duration: 1.1, stagger: .1, ease: 'expo.out' });
      } });
      var prev = $('#concernPreview'); if (!prev || !fine || window.innerWidth <= 960) return;
      var pimg = $('img', prev);
      gsap.set(prev, { xPercent: -50, yPercent: -50, scale: .8, rotation: 0 });
      var xTo = gsap.quickTo(prev, 'x', { duration: .55, ease: 'power3' }), yTo = gsap.quickTo(prev, 'y', { duration: .55, ease: 'power3' });
      var rTo = gsap.quickTo(prev, 'rotation', { duration: .6, ease: 'power3' });
      list.addEventListener('mousemove', function (e) { xTo(e.clientX + 40); yTo(e.clientY); rTo(Math.max(-9, Math.min(9, e.movementX * .35))); }, { passive: true });
      $$('a', list).forEach(function (a) {
        a.addEventListener('mouseenter', function () {
          pimg.src = a.getAttribute('data-img'); list.classList.add('hovering'); a.classList.add('is-hover');
          gsap.to(prev, { autoAlpha: 1, scale: 1, duration: .5, ease: 'power3.out', overwrite: 'auto' });
        });
        a.addEventListener('mouseleave', function () { a.classList.remove('is-hover'); });
      });
      list.addEventListener('mouseleave', function () {
        list.classList.remove('hovering');
        gsap.to(prev, { autoAlpha: 0, scale: .8, duration: .4, overwrite: 'auto' });
      });
    });

    /* product tiles unveil in batches */
    safe(function () {
      if (!products.length) return;
      var medias = products.map(function (p) { return $('.product-media', p); });
      var texts = products.map(function (p) { return $$('.product-top, .product-desc, .add-btn', p); });
      gsap.set(medias, { clipPath: 'inset(0 0 100% 0)' });
      gsap.set(texts, { opacity: 0, y: 18 });
      ScrollTrigger.batch(products, {
        start: 'top 92%', once: true, interval: .1, batchMax: 4,
        onEnter: function (batch) {
          var m = batch.map(function (p) { return $('.product-media', p); });
          var t = batch.map(function (p) { return $$('.product-top, .product-desc, .add-btn', p); });
          gsap.to(m, { clipPath: 'inset(0 0 0% 0)', duration: 1.2, stagger: .09, ease: 'expo.out', clearProps: 'clipPath' });
          gsap.to(t, { opacity: 1, y: 0, duration: .9, stagger: .09, delay: .25, ease: 'power3.out', clearProps: 'opacity,transform' });
        }
      });
    });

    /* generic image unveil + parallax */
    safe(function () {
      $$('[data-reveal-img]').forEach(function (box) {
        if (box.hasAttribute('data-hero-img') || box.classList.contains('auth-art')) return;
        gsap.fromTo(box, { clipPath: 'inset(100% 0 0 0)' }, { clipPath: 'inset(0% 0 0 0)', duration: 1.4, ease: 'expo.out', clearProps: 'clipPath', scrollTrigger: { trigger: box, start: 'top 88%', once: true } });
      });
      var small = window.innerWidth < 760;
      $$('[data-parallax]').forEach(function (img) {
        var a = parseFloat(img.getAttribute('data-parallax')) * (small ? .6 : 1);
        var frame = img.parentElement;
        gsap.fromTo(img, { yPercent: -a, scale: 1 + a * 2 / 100 + .03 }, { yPercent: a, scale: 1 + a * 2 / 100 + .03, ease: 'none', scrollTrigger: { trigger: frame, start: 'top bottom', end: 'bottom top', scrub: true } });
      });
    });

    /* gallery tiles */
    safe(function () {
      if (!gItems.length) return;
      gsap.set(gItems, { clipPath: 'inset(0 0 100% 0)' });
      ScrollTrigger.batch(gItems, { start: 'top 94%', once: true, interval: .1, batchMax: 4,
        onEnter: function (b) { gsap.to(b, { clipPath: 'inset(0 0 0% 0)', duration: 1.2, stagger: .08, ease: 'expo.out', clearProps: 'clipPath' }); } });
    });

    /* ingredient panels: slide up together, then respond to hover */
    safe(function () {
      if (!panels.length) return;
      var mm = gsap.matchMedia();
      mm.add('(min-width: 961px)', function () {
        gsap.set(panels, { flexGrow: 1 });
        gsap.set(panels[0], { flexGrow: 3.4 });
        panels.forEach(function (p, i) {
          gsap.set($('p', p), { opacity: i === 0 ? 1 : 0, maxHeight: i === 0 ? 128 : 0 });
          gsap.set($('img', p), { scale: i === 0 ? 1 : 1.08 });
        });
        return function () { gsap.set(panels, { clearProps: 'flexGrow' }); gsap.set(panels.map(function (p) { return $('p', p); }), { clearProps: 'opacity,maxHeight' }); gsap.set(panels.map(function (p) { return $('img', p); }), { clearProps: 'scale' }); };
      });
      gsap.set(panels, { clipPath: 'inset(100% 0 0 0)' });
      ScrollTrigger.create({ trigger: '#panels', start: 'top 85%', once: true, onEnter: function () {
        gsap.to(panels, { clipPath: 'inset(0% 0 0 0)', duration: 1.3, stagger: .1, ease: 'expo.out', clearProps: 'clipPath' });
      } });
    });

    /* ritual: pinned scene on large screens, quiet reveals elsewhere */
    safe(function () {
      var ritual = $('#ritual'); if (!ritual) return;
      var steps = $$('.step', ritual), imgs = $$('.ritual-frame img', ritual), bar = $('.ritual-bar span', ritual);
      var mm = gsap.matchMedia();
      mm.add('(min-width: 961px) and (min-height: 600px)', function () {
        gsap.set(imgs.slice(1), { opacity: 1, clipPath: 'inset(100% 0 0 0)' });
        var set = function (i) { steps.forEach(function (s, k) { s.classList.toggle('is-on', k === i); }); };
        var tl = gsap.timeline({
          defaults: { ease: 'none' },
          scrollTrigger: { trigger: ritual, start: 'top top', end: '+=320%', pin: true, scrub: .7, anticipatePin: 1,
            onUpdate: function (self) { set(Math.min(steps.length - 1, Math.floor(self.progress * steps.length * .999))); } }
        });
        imgs.slice(1).forEach(function (img, k) { tl.to(img, { clipPath: 'inset(0% 0 0 0)', duration: .55 }, k + 1 - .4); });
        if (bar) tl.fromTo(bar, { scaleX: .25 }, { scaleX: 1, duration: steps.length }, 0);
        return function () { set(0); gsap.set(imgs.slice(1), { clearProps: 'opacity,clipPath' }); };
      });
      mm.add('(max-width: 960px), (max-height: 599px)', function () {
        $$('.step-img', ritual).forEach(function (im) {
          gsap.fromTo(im, { clipPath: 'inset(0 0 100% 0)' }, { clipPath: 'inset(0 0 0% 0)', duration: 1.2, ease: 'expo.out', clearProps: 'clipPath', scrollTrigger: { trigger: im, start: 'top 90%', once: true } });
        });
        steps.forEach(function (s) { ScrollTrigger.create({ trigger: s, start: 'top 60%', end: 'bottom 60%', onToggle: function (self) { if (self.isActive) { steps.forEach(function (o) { o.classList.toggle('is-on', o === s); }); } } }); });
      });
    });

    /* about: value words fill as they arrive */
    safe(function () {
      $$('.value-word').forEach(function (w) {
        w.classList.add('is-outline');
        gsap.fromTo(w, { color: 'rgba(232,175,171,0)' }, { color: 'rgba(232,175,171,1)', ease: 'none', scrollTrigger: { trigger: w, start: 'top 78%', end: 'top 38%', scrub: true } });
      });
    });

    /* footer wordmark */
    safe(function () {
      var fw = $('#footWord'); if (!fw) return;
      var chars = splitChars(fw);
      gsap.from(chars, { yPercent: 110, duration: 1.4, stagger: .08, ease: 'expo.out', scrollTrigger: { trigger: '.foot-word', start: 'top 98%', once: true } });
    });

    return heroTl;
  }

  /* --- intro: wordmark, then the curtain lifts and the page sequence starts --- */
  function start() {
    var heroTl = build();
    var mark = $('.curtain-mark');
    var chars = (!seen && mark) ? splitChars(mark) : [];
    var ct = gsap.timeline({
      onComplete: function () {
        gsap.set(curtain, { display: 'none' });
        root.classList.add('is-ready');
        ScrollTrigger.refresh();
        if (location.hash.length > 1) { var t = document.getElementById(location.hash.slice(1)); if (t) scrollToTarget(t, true); }
      }
    });
    if (chars.length) {
      ct.from(chars, { yPercent: 24, opacity: 0, scale: .94, duration: 1, stagger: .07, ease: 'expo.out' });
      ct.to({}, { duration: .35 });
    } else { ct.to({}, { duration: .12 }); }
    ct.addLabel('lift');
    ct.to(curtain, { yPercent: -100, duration: chars.length ? 1.2 : .9, ease: 'expo.inOut' }, 'lift');
    ct.add(function () { if (heroTl) heroTl.play(0); }, 'lift+=.15');
    window.addEventListener('load', function () { ScrollTrigger.refresh(); });
  }

  var fontsReady = (document.fonts && document.fonts.ready) ? document.fonts.ready : Promise.resolve();
  Promise.race([fontsReady, new Promise(function (r) { setTimeout(r, 1500); })]).then(function () {
    try { start(); }
    catch (err) {
      if (window.console) console.error('[nuka] motion failed, falling back to static page:', err);
      root.classList.add('no-gsap');
      if (curtain) curtain.style.display = 'none';
    }
  });
})();
