// Comment box for the blog pages (Cusdis, https://cusdis.com).
// Anyone can comment with a name only; comments appear after you approve them
// in the Cusdis dashboard.
//
// To turn comments on: paste your Cusdis App ID between the quotes below.
// While it is empty, the comment section stays hidden.
(function () {
  var APP_ID = '';

  var box = document.getElementById('comments');
  var thread = document.getElementById('cusdis_thread');
  if (!box || !thread || !APP_ID) return;

  var page = location.pathname.split('/').pop().replace(/\.html$/, '') || 'index';
  thread.setAttribute('data-host', 'https://cusdis.com');
  thread.setAttribute('data-app-id', APP_ID);
  thread.setAttribute('data-page-id', page);
  thread.setAttribute('data-page-url', location.origin + location.pathname);
  thread.setAttribute('data-page-title', document.title);
  thread.setAttribute('data-theme', 'auto');
  box.hidden = false;

  var s = document.createElement('script');
  s.src = 'https://cusdis.com/js/cusdis.es.js';
  s.async = true;
  document.body.appendChild(s);
})();
