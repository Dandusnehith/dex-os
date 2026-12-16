// DEX OS Website JavaScript
// =========================

(function() {
  'use strict';

  // ============================================================
  // Configuration
  // ============================================================
  const CONFIG = {
    headerScrollThreshold: 50,
    scrollTopThreshold: 300,
    animationDelay: 100,
    copyTimeout: 2000
  };

  // ============================================================
  // Utility Functions
  // ============================================================
  const $ = (selector, context = document) => context.querySelector(selector);
  const $$ = (selector, context = document) => [...context.querySelectorAll(selector)];

  const debounce = (fn, delay) => {
    let timeoutId;
    return (...args) => {
      clearTimeout(timeoutId);
      timeoutId = setTimeout(() => fn.apply(this, args), delay);
    };
  };

  const throttle = (fn, limit) => {
    let inThrottle;
    return (...args) => {
      if (!inThrottle) {
        fn.apply(this, args);
        inThrottle = true;
        setTimeout(() => inThrottle = false, limit);
      }
    };
  };

  const createElement = (html) => {
    const template = document.createElement('template');
    template.innerHTML = html.trim();
    return template.content.firstChild;
  };

  // ============================================================
  // Header Scroll Effect
  // ============================================================
  function initHeaderScroll() {
    const header = $('.site-header');
    if (!header) return;

    const handleScroll = throttle(() => {
      if (window.scrollY > CONFIG.headerScrollThreshold) {
        header.classList.add('scrolled');
      } else {
        header.classList.remove('scrolled');
      }
    }, 16);

    window.addEventListener('scroll', handleScroll, { passive: true });
  }

  // ============================================================
  // Mobile Navigation
  // ============================================================
  function initMobileNav() {
    const toggle = $('.nav-toggle');
    const menu = $('#nav-menu');
    const backdrop = $('.nav-backdrop');
    if (!toggle || !menu) return;

    const openMenu = () => {
      menu.classList.add('is-open');
      toggle.setAttribute('aria-expanded', 'true');
      document.body.style.overflow = 'hidden';
      if (backdrop) backdrop.classList.add('is-visible');
    };

    const closeMenu = () => {
      menu.classList.remove('is-open');
      toggle.setAttribute('aria-expanded', 'false');
      document.body.style.overflow = '';
      if (backdrop) backdrop.classList.remove('is-visible');
    };

    const toggleMenu = () => {
      if (menu.classList.contains('is-open')) {
        closeMenu();
      } else {
        openMenu();
      }
    };

    toggle.addEventListener('click', toggleMenu);

    if (backdrop) {
      backdrop.addEventListener('click', closeMenu);
    }

    // Close on nav link click
    $$('.nav-link', menu).forEach(link => {
      link.addEventListener('click', closeMenu);
    });

    // Close on Escape
    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && menu.classList.contains('is-open')) {
        closeMenu();
      }
    });

    // Close on resize > mobile breakpoint
    window.addEventListener('resize', debounce(() => {
      if (window.innerWidth > 768 && menu.classList.contains('is-open')) {
        closeMenu();
      }
    }, 250));
  }

  // ============================================================
  // Smooth Scroll
  // ============================================================
  function initSmoothScroll() {
    $$('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', (e) => {
        const targetId = anchor.getAttribute('href');
        if (targetId === '#') return;

        const target = $(targetId);
        if (target) {
          e.preventDefault();
          const headerOffset = $('.site-header')?.offsetHeight || 0;
          const targetPosition = target.getBoundingClientRect().top + window.pageYOffset - headerOffset - 20;

          window.scrollTo({
            top: targetPosition,
            behavior: 'smooth'
          });

          // Update URL without scrolling
          history.pushState(null, '', targetId);

          // Focus for accessibility
          target.focus({ preventScroll: true });
        }
      });
    });
  }

  // ============================================================
  // Scroll to Top Button
  // ============================================================
  function initScrollTop() {
    const btn = createElement(`
      <button class="scroll-top" aria-label="Scroll to top" title="Back to top">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
          <path d="M18 15l-6-6-6 6"/>
        </svg>
      </button>
    `);

    document.body.appendChild(btn);

    const toggleVisibility = throttle(() => {
      if (window.scrollY > CONFIG.scrollTopThreshold) {
        btn.classList.add('is-visible');
      } else {
        btn.classList.remove('is-visible');
      }
    }, 100);

    window.addEventListener('scroll', toggleVisibility, { passive: true });

    btn.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  }

  // ============================================================
  // Mobile Navigation Toggle Animation
  // ============================================================
  function initNavToggleAnimation() {
    const toggle = $('.nav-toggle');
    if (!toggle) return;

    toggle.addEventListener('click', () => {
      const hamburger = $('.hamburger', toggle);
      if (hamburger) {
        hamburger.style.transition = 'background 0.2s, transform 0.2s';
        const isOpen = toggle.getAttribute('aria-expanded') === 'true';
        hamburger.style.background = 'transparent';

        if (!isOpen) {
          hamburger.style.transform = 'rotate(45deg)';
          hamburger.style.setProperty('--hamburger-before', 'rotate(90deg) translateX(-5px)');
          hamburger.style.setProperty('--hamburger-after', 'rotate(-90deg) translateX(5px)');
        } else {
          hamburger.style.transform = 'rotate(0)';
        }
      }
    });
  }

  // ============================================================
  // Copy Code Blocks
  // ============================================================
  function initCodeCopy() {
    $$('.code-copy').forEach(btn => {
      btn.addEventListener('click', async () => {
        const codeBlock = btn.closest('.code-block');
        if (!codeBlock) return;

        const code = codeBlock.querySelector('.code-content code');
        if (!code) return;

        try {
          await navigator.clipboard.writeText(code.textContent);
          btn.classList.add('copied');
          btn.textContent = 'Copied!';

          setTimeout(() => {
            btn.classList.remove('copied');
            btn.textContent = 'Copy';
          }, CONFIG.copyTimeout);
        } catch (err) {
          console.error('Copy failed:', err);
        }
      });
    });
  }

  // ============================================================
  // Intersection Observer Animations
  // ============================================================
  function initScrollAnimations() {
    const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (prefersReducedMotion) return;

    const observerOptions = {
      root: null,
      rootMargin: '0px 0px -50px 0px',
      threshold: 0.1
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          observer.unobserve(entry.target);
        }
      });
    }, observerOptions);

    // Observe elements with animation classes
    $$('[data-animate]').forEach(el => {
      observer.observe(el);
    });

    // Auto-observe common elements
    $$('.section-header, .feature-card, .app-card, .card, .step, .app-card').forEach((el, i) => {
      el.style.opacity = '0';
      el.style.transform = 'translateY(20px)';
      el.style.transition = 'opacity 0.6s ease-out, transform 0.6s ease-out';
      el.style.transitionDelay = `${i * 100}ms`;

      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
            observer.unobserve(entry.target);
          }
        });
      }, { rootMargin: '0px 0px -50px 0px', threshold: 0.1 });

      observer.observe(el);
    });
  }

  // ============================================================
  // Dropdown Menus
  // ============================================================
  function initDropdowns() {
    $$('.dropdown').forEach(dropdown => {
      const toggle = $('.dropdown-toggle', dropdown);
      const menu = $('.dropdown-menu', dropdown);
      if (!toggle || !menu) return;

      const close = () => {
        menu.classList.remove('is-open');
        toggle.setAttribute('aria-expanded', 'false');
      };

      const open = () => {
        menu.classList.add('is-open');
        toggle.setAttribute('aria-expanded', 'true');
      };

      toggle.addEventListener('click', (e) => {
        e.stopPropagation();
        if (menu.classList.contains('is-open')) {
          close();
        } else {
          open();
        }
      });

      // Close on outside click
      document.addEventListener('click', (e) => {
        if (!dropdown.contains(e.target)) {
          close();
        }
      });

      // Close on Escape
      document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') close();
      });

      // Keyboard navigation
      menu.addEventListener('keydown', (e) => {
        const items = $$('.dropdown-item', menu);
        const currentIndex = Array.from(items).findIndex(item => item === document.activeElement);

        if (e.key === 'ArrowDown') {
          e.preventDefault();
          const next = items[(currentIndex + 1) % items.length];
          next?.focus();
        } else if (e.key === 'ArrowUp') {
          e.preventDefault();
          const prev = items[(currentIndex - 1 + items.length) % items.length];
          prev?.focus();
        } else if (e.key === 'Escape') {
          close();
          toggle.focus();
        }
      });
    });
  }

  // ============================================================
  // Tabs
  // ============================================================
  function initTabs() {
    $$('.tabs').forEach(tabs => {
      const list = $('.tab-list', tabs);
      if (!list) return;

      $$('.tab', list).forEach(tab => {
        tab.addEventListener('click', () => {
          const targetId = tab.getAttribute('href') || tab.dataset.target;
          if (!targetId) return;

          // Update tabs
          $$('.tab', list).forEach(t => t.setAttribute('aria-selected', 'false'));
          tab.setAttribute('aria-selected', 'true');

          // Show/hide panels
          $$('[role="tabpanel"]', tabs).forEach(panel => {
            panel.hidden = panel.id !== targetId.replace('#', '');
          });
        });

        // Keyboard navigation
        tab.addEventListener('keydown', (e) => {
          const tabs_list = $$('.tab', list);
          const currentIndex = tabs_list.indexOf(tab);

          if (e.key === 'ArrowRight') {
            e.preventDefault();
            const next = tabs_list[(currentIndex + 1) % tabs_list.length];
            next?.focus();
          } else if (e.key === 'ArrowLeft') {
            e.preventDefault();
            const prev = tabs_list[(currentIndex - 1 + tabs_list.length) % tabs_list.length];
            prev?.focus();
          }
        });
      });
    });
  }

  // ============================================================
  // Accordion
  // ============================================================
  function initAccordion() {
    $$('.accordion-header').forEach(header => {
      header.addEventListener('click', () => {
        const item = header.closest('.accordion-item');
        const content = $('.accordion-content', item);
        const icon = $('.accordion-icon', header);
        const isOpen = item.classList.contains('is-open');

        // Close other items in same accordion
        const accordion = header.closest('.accordion');
        $$('.accordion-item', accordion).forEach(item => {
          if (item !== header.closest('.accordion-item')) {
            item.classList.remove('is-open');
            const c = $('.accordion-content', item);
            const i = $('.accordion-icon', $('.accordion-header', item));
            if (c) c.hidden = true;
            if (i) i.removeAttribute('data-state');
          });
        });

        // Toggle current
        if (isOpen) {
          header.closest('.accordion-item').classList.remove('is-open');
          if (content) content.hidden = true;
          if (icon) icon.removeAttribute('data-state');
        } else {
          header.closest('.accordion-item').classList.add('is-open');
          if (content) content.hidden = false;
          if (icon) icon.setAttribute('data-state', 'open');
        }
      });
    });
  }

  // ============================================================
  // Download Page Tabs
  // ============================================================
  function initDownloadTabs() {
    $$('.download-tabs .tab').forEach(tab => {
      tab.addEventListener('click', () => {
        const targetId = tab.dataset.target;
        if (!targetId) return;

        // Update tabs
        $$('.download-tabs .tab').forEach(t => {
          t.removeAttribute('aria-selected');
          t.classList.remove('is-active');
        });
        tab.setAttribute('aria-selected', 'true');
        tab.classList.add('is-active');

        // Show/hide panels
        $$('.download-panel').forEach(panel => {
          panel.hidden = panel.id !== targetId;
        });
      });
    });
  }

  // ============================================================
  // Theme Toggle (if implemented)
  // ============================================================
  function initThemeToggle() {
    const toggle = $('#theme-toggle');
    if (!toggle) return;

    const savedTheme = localStorage.getItem('theme') || 'dark';
    document.documentElement.setAttribute('data-theme', savedTheme);

    toggle.addEventListener('click', () => {
      const current = document.documentElement.getAttribute('data-theme');
      const newTheme = current === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-theme', newTheme);
      localStorage.setItem('theme', newTheme);
    });
  }

  // ============================================================
  // Image Lazy Loading
  // ============================================================
  function initLazyImages() {
    if (!('IntersectionObserver' in window)) return;

    const imageObserver = new IntersectionObserver((entries, observer) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          const img = entry.target;
          if (img.dataset.src) {
            img.src = img.dataset.src;
            img.removeAttribute('data-src');
          }
          if (img.dataset.srcset) {
            img.srcset = img.dataset.srcset;
            img.removeAttribute('data-srcset');
          }
          img.classList.remove('lazy');
          observer.unobserve(img);
        }
      });
    }, { rootMargin: '50px' });

    $$('img[data-src]').forEach(img => imageObserver.observe(img));
  }

  // ============================================================
  // Keyboard Navigation
  // ============================================================
  function initKeyboardNav() {
    document.addEventListener('keydown', (e) => {
      // Skip link focus
      if (e.key === 'Tab' && !e.shiftKey) {
        const skipLink = $('.skip-link');
        if (skipLink && document.activeElement === document.body) {
          skipLink.focus();
        }
      }
    });
  }

  // ============================================================
  // Performance: Prefetch Links
  // ============================================================
  function initPrefetch() {
    if (!('requestIdleCallback' in window)) return;

    requestIdleCallback(() => {
      $$('a[href^="/"]').forEach(link => {
        if (link.href.startsWith(window.location.origin)) {
          const prefetch = document.createElement('link');
          prefetch.rel = 'prefetch';
          prefetch.href = link.href;
          document.head.appendChild(prefetch);
        });
      });
    });
  }

  // ============================================================
  // Initialize All
  // ============================================================
  function init() {
    // Wait for DOM
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', init);
      return;
    }

    // Initialize all modules
    initHeaderScroll();
    initMobileNav();
    initSmoothScroll();
    initScrollTop();
    initNavToggleAnimation();
    initCodeCopy();
    initScrollAnimations();
    initDropdowns();
    initTabs();
    initAccordion();
    initDownloadTabs();
    initThemeToggle();
    initLazyImages();
    initKeyboardNav();
    initPrefetch();

    // Add loaded class to body
    document.body.classList.add('is-loaded');
  }

  // Initialize
  init();

  // Export for testing
  window.DEXOS = {
    CONFIG
  };
})();