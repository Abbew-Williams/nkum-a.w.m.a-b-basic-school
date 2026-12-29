/**
 * NKUM A.W.M.A 'B' Basic School — Premium Homepage Behaviors
 * Vanilla JS, no build step. Depends on Bootstrap 5.3's JS bundle
 * (already loaded via CDN in index.php) for modal/offcanvas/toast/
 * tooltip/carousel/accordion primitives.
 */
(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', function () {

    /* ---- Page loader ------------------------------------------------ */
    const loader = document.getElementById('pageLoader');
    window.addEventListener('load', function () {
      loader?.classList.add('hide');
    });

    /* ---- Sticky navbar shadow on scroll ------------------------------ */
    const navbar = document.getElementById('mainNavbar');
    function onScrollNavbar() {
      if (!navbar) return;
      navbar.classList.toggle('scrolled', window.scrollY > 12);
    }
    document.addEventListener('scroll', onScrollNavbar, { passive: true });
    onScrollNavbar();

    const mobileMenu = document.getElementById('mobileMenu');
    if (mobileMenu) {
      mobileMenu.addEventListener('show.bs.modal', function () {
        document.body.classList.add('mobile-menu-modal-open');
      });
      mobileMenu.addEventListener('hidden.bs.modal', function () {
        document.body.classList.remove('mobile-menu-modal-open');
        document.body.style.paddingRight = '';
      });
    }

    /* ---- Active nav-link indicator (based on current section) ------- */
    const navLinks = document.querySelectorAll('.navbar-gss .nav-link[data-section]');
    const sections = Array.from(navLinks)
      .map(a => document.getElementById(a.dataset.section))
      .filter(Boolean);
    function onScrollActive() {
      let currentId = sections[0]?.id;
      const scrollPos = window.scrollY + 140;
      sections.forEach(sec => { if (sec.offsetTop <= scrollPos) currentId = sec.id; });
      navLinks.forEach(a => a.classList.toggle('active', a.dataset.section === currentId));
    }
    document.addEventListener('scroll', onScrollActive, { passive: true });
    onScrollActive();

    /* ---- Back to top button ------------------------------------------ */
    const backToTop = document.getElementById('backToTop');
    document.addEventListener('scroll', function () {
      backToTop?.classList.toggle('show', window.scrollY > 500);
    }, { passive: true });
    backToTop?.addEventListener('click', function () {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });

    /* ---- Scroll reveal animations (data-animate) ---------------------- */
    const animatedEls = document.querySelectorAll('[data-animate]');
    if ('IntersectionObserver' in window) {
      const io = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.classList.add('in-view');
            io.unobserve(entry.target);
          }
        });
      }, { threshold: 0.15 });
      animatedEls.forEach(el => io.observe(el));
    } else {
      animatedEls.forEach(el => el.classList.add('in-view'));
    }

    /* ---- Bootstrap tooltips & popovers -------------------------------- */
    document.querySelectorAll('[data-bs-toggle="tooltip"]').forEach(el => new bootstrap.Tooltip(el));
    document.querySelectorAll('[data-bs-toggle="popover"]').forEach(el => new bootstrap.Popover(el));

    /* ---- Button ripple effect ------------------------------------------ */
    document.querySelectorAll('.btn-ripple').forEach(btn => {
      btn.addEventListener('click', function (e) {
        const rect = btn.getBoundingClientRect();
        const ripple = document.createElement('span');
        const size = Math.max(rect.width, rect.height);
        ripple.className = 'ripple-el';
        ripple.style.width = ripple.style.height = size + 'px';
        ripple.style.left = (e.clientX - rect.left - size / 2) + 'px';
        ripple.style.top = (e.clientY - rect.top - size / 2) + 'px';
        btn.appendChild(ripple);
        setTimeout(() => ripple.remove(), 650);
      });
    });

    /* ---- Password visibility toggle ------------------------------------ */
    document.querySelectorAll('.password-toggle-btn').forEach(btn => {
      btn.addEventListener('click', function () {
        const input = document.querySelector(btn.dataset.target);
        if (!input) return;
        const showing = input.type === 'text';
        input.type = showing ? 'password' : 'text';
        btn.querySelector('i')?.classList.toggle('bi-eye', showing);
        btn.querySelector('i')?.classList.toggle('bi-eye-slash', !showing);
      });
    });

    /* ---- Bootstrap-style client-side validation ------------------------ */
    document.querySelectorAll('form.needs-validation').forEach(form => {
      form.addEventListener('submit', function (e) {
        if (!form.checkValidity()) {
          e.preventDefault();
          e.stopPropagation();
        }
        form.classList.add('was-validated');
      }, false);
    });

    /* ---- Loading-button state on any form submit ------------------------ */
    document.querySelectorAll('form').forEach(form => {
      form.addEventListener('submit', function () {
        if (form.classList.contains('cart-action-form') || form.classList.contains('paystack-checkout-form')) return;
        if (!form.checkValidity || form.checkValidity()) {
          const btn = form.querySelector('[type="submit"]');
          if (btn && !btn.classList.contains('btn-loading')) {
            btn.classList.add('btn-loading');
            btn.disabled = true;
          }
        }
      });
    });

    /* ---- Shop: live search + category filter --------------------------- */
    const searchInput = document.getElementById('shopSearchInput');
    const productCards = document.querySelectorAll('[data-product-card]');
    const emptyState = document.getElementById('shopEmptyState');

    function applyFilters() {
      const term = (searchInput?.value || '').trim().toLowerCase();
      let visibleCount = 0;
      productCards.forEach(card => {
        const name = (card.dataset.name || '').toLowerCase();
        const matchesSearch = !term || name.includes(term);
        const matchesCategory = !card.dataset.filteredOut;
        const visible = matchesSearch && matchesCategory;
        card.closest('.product-col').style.display = visible ? '' : 'none';
        if (visible) visibleCount++;
      });
      if (emptyState) emptyState.style.display = visibleCount === 0 ? 'block' : 'none';
    }
    searchInput?.addEventListener('input', applyFilters);

    document.querySelectorAll('.category-pills [data-category]').forEach(pill => {
      pill.addEventListener('click', function () {
        document.querySelectorAll('.category-pills [data-category]').forEach(p => p.classList.remove('active'));
        pill.classList.add('active');
        const cat = pill.dataset.category;
        productCards.forEach(card => {
          const matches = cat === 'all' || card.dataset.category === cat;
          if (matches) delete card.dataset.filteredOut; else card.dataset.filteredOut = '1';
        });
        applyFilters();
      });
    });

    /* ---- Toast helper ----------------------------------------------------- */
    window.showGssToast = function (message, variant) {
      variant = variant || 'primary';
      const container = document.getElementById('toastContainer');
      if (!container) return;
      const toastEl = document.createElement('div');
      toastEl.className = 'toast gss-toast align-items-center text-bg-' + variant + ' border-0';
      toastEl.setAttribute('role', 'alert');
      toastEl.innerHTML =
        '<div class="d-flex">' +
          '<div class="toast-body">' + message + '</div>' +
          '<button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>' +
        '</div>';
      container.appendChild(toastEl);
      const toast = new bootstrap.Toast(toastEl, { delay: 2600 });
      toast.show();
      toastEl.addEventListener('hidden.bs.toast', () => toastEl.remove());
    };

    /* ---- Add to cart: little zoom flash + toast (actual cart POST below) - */
    document.querySelectorAll('.add-to-cart-btn').forEach(btn => {
      btn.addEventListener('click', function () {
        const card = btn.closest('.product-card-gss');
        card?.classList.add('add-to-cart-flash');
        setTimeout(() => card?.classList.remove('add-to-cart-flash'), 350);
      });
    });

    /* ---- Buy Now: add to cart via AJAX, then jump straight to checkout ---- */
    document.querySelectorAll('.buy-now-btn').forEach(btn => {
      btn.addEventListener('click', function () {
        const id = btn.dataset.productId;
        const body = new URLSearchParams({ action: 'add_to_cart', product_id: id, ajax: '1' });
        fetch('index.php', { method: 'POST', body }).then(r => r.json()).then(res => {
          if (res.success) {
            const countEl = document.getElementById('cartCount');
            if (countEl) countEl.textContent = res.cart_count;
            if (typeof window.refreshGssCart === 'function') window.refreshGssCart(res);
            const modal = new bootstrap.Modal('#checkoutModal');
            modal.show();
          }
        });
      });
    });

  });
})();
