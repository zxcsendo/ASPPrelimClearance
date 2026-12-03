(function () {
  var root = document.documentElement;
  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  function ready() {
    root.classList.remove('page-leave');
    requestAnimationFrame(function () {
      root.classList.add('page-ready');
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', ready);
  } else {
    ready();
  }

  if (reduce) return;

  document.addEventListener('click', function (e) {
    var a = e.target;
    while (a && a !== document && !(a.tagName === 'A' && a.classList && a.classList.contains('nav-item'))) {
      a = a.parentNode;
    }
    if (!a || a === document) return;
    var href = a.getAttribute('href');
    if (!href || href.charAt(0) === '#') return;
    if (a.getAttribute('target') === '_blank') return;
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;

    e.preventDefault();
    root.classList.add('page-leave');
    root.classList.remove('page-ready');

    var go = function () { window.location.href = href; };
    if (document.startViewTransition) {
      document.startViewTransition(go);
    } else {
      window.setTimeout(go, 220);
    }
  }, false);
})();