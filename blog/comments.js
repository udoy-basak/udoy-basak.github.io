// Comment box for the blog pages (Disqus, https://disqus.com).
// Readers can comment as a guest (name + email) or with a Google/Facebook account.
//
// To turn comments on: paste your Disqus shortname between the quotes below
// (Disqus admin > Settings > General > Shortname).
// While it is empty, the comment section stays hidden.
(function () {
  var SHORTNAME = '';

  var box = document.getElementById('comments');
  if (!box || !document.getElementById('disqus_thread') || !SHORTNAME) return;

  var page = location.pathname.split('/').pop().replace(/\.html$/, '') || 'index';
  window.disqus_config = function () {
    this.page.url = location.origin + location.pathname;
    this.page.identifier = page;
    this.page.title = document.title;
  };
  box.hidden = false;

  var s = document.createElement('script');
  s.src = 'https://' + SHORTNAME + '.disqus.com/embed.js';
  s.setAttribute('data-timestamp', +new Date());
  (document.head || document.body).appendChild(s);
})();
