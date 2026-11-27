(function () {
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  // mobile menu
  $('#burger').addEventListener('click', function () { $('#menu').classList.toggle('open'); });

  // active nav link
  var page = (location.pathname.split('/').pop() || 'Default.aspx').toLowerCase();
  $$('#menu > a').forEach(function (a) {
    if (a.getAttribute('href').toLowerCase() === page) a.classList.add('active');
  });

  // back to top
  var top = $('#toTop');
  window.addEventListener('scroll', function () { top.classList.toggle('show', window.scrollY > 400); });
  top.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: 'smooth' }); });

  // Scroll reveals: use GSAP + ScrollTrigger when available, with a no-CDN fallback.
  var items = $$('.section .cat,.prod,.step,.testi,.val,.timeline>div,.g-item,.info-card,.auth-art,.page-hero .container,.sec-head,.contact-grid .form-card,.cta .container');
  var reducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var animatedWithGsap = false;

  if (!reducedMotion && window.gsap && window.ScrollTrigger) {
    try {
      gsap.registerPlugin(ScrollTrigger);
      gsap.fromTo('.hero-text > *',
        { autoAlpha: 0, y: 24 },
        { autoAlpha: 1, y: 0, duration: .75, stagger: .12, ease: 'power3.out', delay: .12 }
      );
      gsap.set(items, { autoAlpha: 0, y: 28 });
      ScrollTrigger.batch(items, {
        start: 'top 88%',
        once: true,
        interval: .12,
        batchMax: 4,
        onEnter: function (batch) {
          gsap.to(batch, { autoAlpha: 1, y: 0, duration: .7, stagger: .1, ease: 'power2.out', overwrite: true });
        }
      });
      animatedWithGsap = true;
    } catch (error) {
      if (window.console && console.warn) console.warn('GSAP scroll animation unavailable; using the fallback.', error);
    }
  }

  if (!animatedWithGsap) {
    if (reducedMotion) {
      items.forEach(function (el) { el.classList.add('in'); });
    } else {
      items.forEach(function (el) { el.classList.add('reveal'); });
      var io = 'IntersectionObserver' in window ? new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            entry.target.classList.add('in');
            io.unobserve(entry.target);
          }
        });
      }, { threshold: .12 }) : null;
      items.forEach(function (el) { io ? io.observe(el) : el.classList.add('in'); });
    }
  }

  // stat counters
  $$('[data-count]').forEach(function (el) {
    var end = +el.getAttribute('data-count'), n = 0, step = Math.max(1, Math.ceil(end / 60));
    var t = setInterval(function () { n += step; if (n >= end) { n = end; clearInterval(t); } el.textContent = n; }, 25);
  });

  // gallery filter + lightbox
  $$('.chip').forEach(function (c) {
    c.addEventListener('click', function () {
      $$('.chip').forEach(function (x) { x.classList.remove('active'); });
      c.classList.add('active');
      var f = c.getAttribute('data-f');
      $$('.g-item').forEach(function (g) {
        g.classList.toggle('hide', f !== 'all' && g.getAttribute('data-c').indexOf(f) < 0);
      });
    });
  });
  var lb = $('#lightbox');
  if (lb) {
    $$('.g-item').forEach(function (g) {
      g.addEventListener('click', function () { $('#lbImg').src = $('img', g).src; lb.classList.add('open'); });
    });
    lb.addEventListener('click', function () { lb.classList.remove('open'); });
  }

  // gifts popup
  var gb=$('#giftBtn'),gp=$('#giftPanel');
  if(gb){gb.addEventListener('click',function(){gp.classList.toggle('open');});
    $('#gpClose').addEventListener('click',function(){gp.classList.remove('open');});
    $$('.gp-add').forEach(function(a){a.addEventListener('click',function(){gp.classList.remove('open');});});}

  // ---- toast ----
  var _t;function toast(m){var t=$('#toast');if(!t)return;t.textContent=m;t.classList.add('show');clearTimeout(_t);_t=setTimeout(function(){t.classList.remove('show')},2800)}

  // ---- search (server-side filter on Default.aspx?q=) ----
  function goSearch(){var v=($('#q').value||'').trim();if(!v)return toast('Type something to search');location.href='Default.aspx?q='+encodeURIComponent(v)+'#products';}
  if($('#q')){
    $('#q').addEventListener('keydown',function(e){if(e.key==='Enter'){e.preventDefault();goSearch();}});
    $('#qBtn').addEventListener('click',goSearch);
    var m=/[?&]q=([^&#]*)/.exec(location.search);if(m){$('#q').value=decodeURIComponent(m[1].replace(/\+/g,' '));setTimeout(function(){var p=$('#products');if(p)p.scrollIntoView({behavior:'smooth'});},300);}
  }
})();
