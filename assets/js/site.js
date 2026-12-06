/* Lab website: builds the header, footer and page content from the files in data/.
   You normally do not need to edit this file. */
(function () {
  "use strict";

  var S = window.SITE || {}, PI = window.PI || {}, R = window.RESEARCH || [],
      P = window.PEOPLE || { current: [], alumni: [] }, PUBS = window.PUBLICATIONS || [], NEWS = window.NEWS || [],
      BLOG = window.BLOG || [], TEACH = window.TEACHING || [], GALLERY = window.GALLERY || [];

  var NAV = [
    ["index.html", "Home"], ["research.html", "Research"], ["people.html", "People"],
    ["publications.html", "Publications"], ["teaching.html", "Teaching"], ["news.html", "News"], ["gallery.html", "Gallery"], ["blog.html", "Blog"], ["join.html", "Join us"]
  ];
  var LINK_NAMES = { scholar: "Google Scholar", orcid: "ORCID", github: "GitHub", researchgate: "ResearchGate", linkedin: "LinkedIn", website: "Website" };
  var MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

  // ---------- helpers ----------
  function esc(s) {
    return String(s == null ? "" : s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
  }
  function $(id) { return document.getElementById(id); }

  // A photo that fails to load: first try the other spelling of the ending
  // (.jpg <-> .jpeg); if that fails too, show the person's initials instead.
  window.photoFallback = function (img) {
    var src = img.getAttribute("src") || "";
    if (!img.getAttribute("data-tried") && /\.jpe?g$/i.test(src)) {
      img.setAttribute("data-tried", "1");
      img.src = /\.jpeg$/i.test(src) ? src.replace(/\.jpeg$/i, ".jpg") : src.replace(/\.jpg$/i, ".jpeg");
      return;
    }
    var el = document.createElement(img.getAttribute("data-tag") || "span");
    el.className = img.getAttribute("data-cls") || "";
    el.setAttribute("aria-hidden", "true");
    el.textContent = img.getAttribute("data-ini") || "";
    img.parentNode.replaceChild(el, img);
  };
  function initials(name) {
    var parts = String(name).replace(/\(.*?\)/g, "").replace(/,\s*(PhD|Ph\.D\.|MSc|M\.Sc\.|MS|BSc)\.?\s*$/i, "").replace(/^((Dr|Prof|Md|Mst|Most|Mohammad|Mohammed)\.?\s+)+/i, "").trim().split(/\s+/);
    return ((parts[0] || "")[0] || "") + (parts.length > 1 ? (parts[parts.length - 1][0] || "") : "");
  }
  function fmtDate(d) {
    var m = String(d).match(/^(\d{4})(?:-(\d{2}))?(?:-(\d{2}))?$/);
    if (!m) return esc(d);
    if (m[3]) return Number(m[3]) + " " + MONTHS[Number(m[2]) - 1] + " " + m[1];
    if (m[2]) return MONTHS[Number(m[2]) - 1] + " " + m[1];
    return m[1];
  }
  function linkList(links, cls) {
    var out = [];
    Object.keys(links || {}).forEach(function (k) {
      if (links[k]) out.push('<li><a href="' + esc(links[k]) + '" rel="noopener">' + esc(LINK_NAMES[k] || k) + "</a></li>");
    });
    return out.length ? '<ul class="' + (cls || "icon-links") + '">' + out.join("") + "</ul>" : "";
  }
  function sortedNews() {
    return NEWS.slice().sort(function (a, b) { return String(b.date).localeCompare(String(a.date)); });
  }
  function newsItem(n) {
    return '<li><div class="news-date">' + fmtDate(n.date) + "</div><div>" +
      '<div class="news-title">' + esc(n.title) + "</div>" +
      (n.location ? '<div class="news-where">' + esc(n.location) + "</div>" : "") +
      (n.text ? '<div class="muted">' + n.text + "</div>" : "") +
      (n.image ? '<img class="news-img zoomable" src="' + esc(n.image) + '" alt="' + esc(n.imageAlt || n.title) + '">' : "") +
      "</div></li>";
  }
  function isEvent(n) { return n.type === "event"; }
  function today() { var d = new Date(); return d.getFullYear() + "-" + ("0" + (d.getMonth() + 1)).slice(-2) + "-" + ("0" + d.getDate()).slice(-2); }
  // an event is upcoming if its date (YYYY, YYYY-MM or YYYY-MM-DD) is not yet over
  function isUpcoming(n) { var d = String(n.date || ""), t = today(); return d >= t.slice(0, d.length); }

  // ---------- header & footer ----------
  function header(active) {
    var items = NAV.map(function (n) {
      return '<li><a href="' + n[0] + '"' + (n[0] === active ? ' aria-current="page"' : "") + ">" + n[1] + "</a></li>";
    }).join("");
    return '<a class="skip-link" href="#content">Skip to content</a>' +
      '<header class="site-header"><div class="wrap">' +
      '<a class="brand" href="index.html">' +
      (S.logo ? '<img class="brand-logo" src="' + esc(S.logo) + '" alt="" width="46" height="46">' : "") +
      '<span class="brand-text"><span class="brand-name full">' + esc(S.labName) + '</span>' +
      '<span class="brand-name short" aria-hidden="true">' + esc(S.labShortName || S.labName) + '</span>' +
      '<span class="brand-sub">' + esc([S.labShortName, S.institutionShort || S.institution].filter(Boolean).join(" · ")) + "</span></span></a>" +
      '<button class="nav-toggle" aria-expanded="false" aria-controls="site-nav">Menu</button>' +
      '<nav class="nav" id="site-nav" aria-label="Main"><ul>' + items + "</ul></nav></div></header>";
  }
  function footer() {
    var links = "";
    Object.keys(S.links || {}).forEach(function (k) {
      if (S.links[k]) links += '<a href="' + esc(S.links[k]) + '" rel="noopener">' + esc(LINK_NAMES[k] || k) + "</a>";
    });
    links = '<a href="gallery.html">Photo gallery</a>' + links;
    var email = S.contact && S.contact.email ? '<a href="mailto:' + esc(S.contact.email) + '">' + esc(S.contact.email) + "</a>" : "";
    return '<footer class="site-footer"><div class="wrap">' +
      "<div>&copy; " + new Date().getFullYear() + " " + esc(S.labName) + (S.labShortName ? " (" + esc(S.labShortName) + ")" : "") + " · " + esc(S.institution) + "</div>" +
      '<div class="foot-links">' + email + links + "</div>" +
      (/^[a-z0-9-]+$/i.test(String(S.goatcounter || "")) ? '<div class="foot-stats"><a href="https://' + esc(S.goatcounter) +
        '.goatcounter.com" rel="noopener nofollow">Site statistics</a></div>' : "") +
      "</div></footer>";
  }

  // ---------- publications helpers ----------
  function authorsHtml(list) {
    var me = (S.highlightAuthor || "").toLowerCase();
    return (list || []).map(function (a) {
      return a.toLowerCase() === me ? "<strong>" + esc(a) + "</strong>" : esc(a);
    }).join(", ");
  }
  function venueHtml(p) {
    var conf = p.type === "conference";
    var s = p.journal ? (conf ? "In " : "") + "<em>" + esc(p.journal) + "</em>" : "";
    if (conf && p.series) s += ", " + esc(p.series);
    if (p.volume) s += ", " + esc(p.volume) + (p.number ? "(" + esc(p.number) + ")" : "");
    if (p.pages) s += ", " + (conf ? "pp. " : "") + esc(p.pages);
    if (p.year) s += " (" + esc(p.year) + ")";
    if (p.status && p.status !== "published") s += (s ? " · " : "") + esc(p.status.charAt(0).toUpperCase() + p.status.slice(1));
    if (conf) s += ' <span class="tag">Conference paper</span>';
    return s;
  }
  function bibName(a) {
    var parts = a.trim().split(/\s+/);
    if (parts.length < 2) return a;
    var last = parts.pop();
    return last + ", " + parts.join(" ");
  }
  function bibtex(p) {
    if (p.bibtex) return p.bibtex.trim();
    var first = (p.authors && p.authors[0] || "anon").trim().split(/\s+/).pop().replace(/[^A-Za-z]/g, "");
    var word = (String(p.title).match(/[A-Za-z]{4,}/) || ["paper"])[0];
    var key = first.toLowerCase() + (p.year || "") + word.toLowerCase();
    var conf = p.type === "conference";
    var f = [["title", p.title], ["author", (p.authors || []).map(bibName).join(" and ")], [conf ? "booktitle" : "journal", p.journal],
             ["series", conf ? p.series : ""], ["year", p.year], ["volume", p.volume], ["number", p.number],
             ["pages", p.pages && String(p.pages).replace(/[–—]/, "--")], ["publisher", p.publisher], ["doi", p.doi]];
    if (p.status && p.status !== "published") f.push(["note", p.status.charAt(0).toUpperCase() + p.status.slice(1)]);
    var lines = f.filter(function (x) { return x[1]; }).map(function (x) { return "  " + x[0] + " = {" + x[1] + "}"; });
    var kind = p.status && p.status !== "published" ? "unpublished" : (conf ? "inproceedings" : "article");
    return "@" + kind + "{" + key + ",\n" + lines.join(",\n") + "\n}";
  }
  function pubItem(p, i) {
    var links = "";
    if (p.doi) links += '<a href="https://doi.org/' + esc(p.doi) + '" rel="noopener">DOI</a>';
    if (p.pdf) links += '<a href="' + esc(p.pdf) + '" rel="noopener">PDF</a>';
    if (p.code) links += '<a href="' + esc(p.code) + '" rel="noopener">Code</a>';
    links += '<button type="button" class="bib-btn" aria-expanded="false" aria-controls="bib-' + i + '">BibTeX</button>';
    return '<li class="pub" data-search="' + esc((p.title + " " + (p.authors || []).join(" ") + " " + (p.journal || "") + " " + (p.year || "")).toLowerCase()) + '">' +
      '<div class="pub-title">' + esc(p.title) + "</div>" +
      '<div class="pub-authors">' + authorsHtml(p.authors) + "</div>" +
      '<div class="pub-venue">' + venueHtml(p) + "</div>" +
      '<div class="pub-links">' + links + "</div>" +
      '<div class="bibtex" id="bib-' + i + '" hidden><button type="button" class="copy">Copy</button><pre>' + esc(bibtex(p)) + "</pre></div></li>";
  }

  // ---------- pages ----------
  var pages = {};

  pages.home = function () {
    var areas = R.map(function (r, i) { r._n = i + 1; return r; }).filter(function (r) { return r.home; }).map(function (r) {
      return '<a class="card" href="research.html#topic-' + r._n + '" style="text-decoration:none;color:inherit">' +
        '<img class="thumb" src="' + esc(r.image) + '" alt="">' +
        '<div class="card-body"><h3>' + esc(r.title) + '</h3><p class="muted small">' + esc(r.summary) + "</p></div></a>";
    }).join("");
    var news = sortedNews().filter(function (n) { return !isEvent(n); }).slice(0, 4).map(newsItem).join("");
    var sel = PUBS.filter(function (p) { return p.selected; }).map(function (p, i) { return pubItem(p, "h" + i); }).join("");
    return '<section class="hero hero-photo"><div class="wrap">' +
      '<div class="hero-title">' +
      (S.logo ? '<img class="hero-logo" src="' + esc(S.logo) + '" alt="Lab logo: a leader and followers moving together, linked by interactions">' : "") +
      "<div><h1>" + esc(S.labName) + "</h1>" +
      (S.labShortName ? '<p class="short-name">' + esc(S.labShortName) + "</p>" : "") + "</div></div>" +
      '<p class="tagline">' + esc(S.tagline) + "</p>" +
      '<p class="mission">' + esc(S.mission) + "</p>" +
      
      '<a class="btn" href="research.html">Our research</a><a class="btn ghost" href="join.html">Join us</a>' +
      "</div></section>" +
      '<div class="wrap section">' +
      "<h2>Research focus</h2><div class=\"grid grid-topics\">" + areas + "</div>" +
      '<div class="grid grid-2" style="margin-top:10px">' +
      "<section><h2>Latest news</h2><ul class=\"news-list\">" + news + '</ul><p class="more"><a href="news.html">All news and events →</a></p></section>' +
      "<section><h2>Selected publications</h2><ul class=\"pub-list\">" + sel + '</ul><p class="more"><a href="publications.html">All publications →</a></p></section>' +
      "</div></div>";
  };

  // papers listed in a research topic: matched by DOI, or by the start of the title
  function relatedPapers(r) {
    var keys = (r.papers || []).map(function (k) { return String(k).toLowerCase().trim(); });
    if (!keys.length) return "";
    var found = PUBS.filter(function (p) {
      var doi = String(p.doi || "").toLowerCase(), title = String(p.title || "").toLowerCase();
      return keys.some(function (k) { return (doi && k === doi) || (k.length > 15 && title.indexOf(k) === 0); });
    });
    if (found.length < keys.length && window.console) console.warn("Research topic '" + r.title + "': some papers were not found in publications.js");
    if (!found.length) return "";
    return '<div class="related"><h3>Related papers</h3><ul class="related-list">' + found.map(function (p) {
      var links = "";
      if (p.doi) links += '<a href="https://doi.org/' + esc(p.doi) + '" rel="noopener">DOI</a>';
      if (p.pdf) links += '<a href="' + esc(p.pdf) + '" rel="noopener">PDF</a>';
      return '<li><span class="rel-title">' + esc(p.title) + '</span> <span class="rel-venue">' +
        esc(p.journal || "") + (p.year ? " (" + esc(p.year) + ")" : "") + "</span>" +
        (links ? ' <span class="rel-links">' + links + "</span>" : "") + "</li>";
    }).join("") + "</ul></div>";
  }

  pages.research = function () {
    return head("Research", esc(S.researchIntro || "")) +
      '<div class="wrap section">' + R.map(function (r, i) {
        return '<article class="project" id="topic-' + (i + 1) + '"><figure class="project-fig"><img src="' + esc(r.image) + '" alt="Figure: ' + esc(r.title) + '">' +
          (r.credit ? "<figcaption>" + esc(r.credit) + "</figcaption>" : "") + "</figure>" +
          "<div><h2 style=\"margin-top:0\">" + esc(r.title) + '</h2><p class="summary">' + esc(r.summary) + "</p><p>" + r.text + "</p>" +
          relatedPapers(r) + "</div></article>";
      }).join("") + "</div>";
  };

  // PI profile, shown at the top of the People page (details in data/pi.js)
  function piProfile() {
    var links = Object.assign({}, S.links);
    var cv = PI.cv ? '<li><a href="' + esc(PI.cv) + '" rel="noopener">CV (PDF)</a></li>' : "";
    var mail = S.contact && S.contact.email ? '<li><a href="mailto:' + esc(S.contact.email) + '">Email</a></li>' : "";
    var linkHtml = linkList(links);
    linkHtml = linkHtml ? linkHtml.replace("</ul>", mail + cv + "</ul>") : '<ul class="icon-links">' + mail + cv + "</ul>";
    function tl(list, a, b) {
      return '<ul class="timeline">' + (list || []).map(function (x) {
        return '<li><span class="yrs">' + esc(x.years) + "</span><span><strong>" + esc(x[a]) + "</strong><br><span class=\"muted\">" + esc(x[b]) + "</span></span></li>";
      }).join("") + "</ul>";
    }
    function simple(list) { return "<ul>" + (list || []).map(function (x) { return "<li>" + esc(x) + "</li>"; }).join("") + "</ul>"; }
    var photo = PI.photo
      ? '<img class="pi-photo zoomable" src="' + esc(PI.photo) + '" alt="Portrait of ' + esc(PI.name) + '" data-ini="' + esc(initials(PI.name)) +
        '" data-cls="pi-photo avatar initials" data-tag="div" onerror="photoFallback(this)">'
      : '<div class="pi-photo avatar initials">' + esc(initials(PI.name)) + "</div>";
    var cvDetails =
      "<h3>Research interests</h3><ul class=\"pill-list\">" + (PI.interests || []).map(function (x) { return "<li>" + esc(x) + "</li>"; }).join("") + "</ul>" +
      '<div class="grid grid-2"><section><h3>Positions</h3>' + tl(PI.positions, "role", "place") + "</section>" +
      "<section><h3>Education</h3>" + tl(PI.education, "degree", "place") + "</section></div>" +
      '<div class="grid grid-2"><section><h3>Grants</h3>' + simple(PI.grants) + "</section>" +
      "<section><h3>Memberships</h3>" + simple(PI.memberships) + "</section></div>";
    return '<section class="pi-profile" id="pi"><p class="eyebrow">Principal Investigator</p>' +
      '<div class="pi-top"><div>' + photo + "</div><div>" +
      "<h2 class=\"pi-name\">" + esc(PI.name) + '</h2><p class="pi-role">' + esc(PI.title) + '</p><p class="pi-aff">' + esc(PI.affiliation) + "</p>" +
      (PI.bio || []).map(function (p) { return "<p>" + p + "</p>"; }).join("") + linkHtml + "</div></div>" +
      '<details class="pi-cv"><summary>Show full CV</summary><div class="pi-cv-body">' + cvDetails + "</div></details></section>";
  }

  // the old PI page now forwards to the profile on the People page
  pages.pi = function () { location.replace("people.html#pi"); return ""; };

  function personCard(m) {
    var img = m.photo
      ? '<img class="avatar zoomable" src="' + esc(m.photo) + '" alt="Photo of ' + esc(m.name) + '" data-ini="' + esc(initials(m.name)) +
        '" data-cls="avatar initials" data-tag="div" onerror="photoFallback(this)">'
      : '<div class="avatar initials" aria-hidden="true">' + esc(initials(m.name)) + "</div>";
    var links = Object.assign({}, m.links || {});
    var l = Object.keys(links).filter(function (k) { return links[k]; }).map(function (k) {
      return '<a href="' + esc(links[k]) + '" rel="noopener">' + esc(LINK_NAMES[k] || k) + "</a>";
    });
    if (m.email) l.unshift('<a href="mailto:' + esc(m.email) + '">Email</a>');
    return '<article class="card person">' + img + '<div class="card-body"><h3>' + esc(m.name) + '</h3><div class="role">' + esc(m.role) + "</div>" +
      (m.bio ? '<p class="small">' + m.bio + "</p>" : "") + (l.length ? '<div class="links">' + l.join("") + "</div>" : "") + "</div></article>";
  }

  pages.people = function () {
    var cur = (P.current || []).map(function (m) { return personCard(m); }).join("");
    function alumPhoto(a) {
      var ini = '<span class="alum-photo initials" aria-hidden="true">' + esc(initials(a.name)) + "</span>";
      return a.photo
        ? '<img class="alum-photo zoomable" src="' + esc(a.photo) + '" alt="Photo of ' + esc(a.name) + '" data-ini="' + esc(initials(a.name)) +
          '" data-cls="alum-photo initials" onerror="photoFallback(this)">'
        : ini;
    }
    // newest session first, then highest roll number first
    function sessionYear(a) { var m = String(a.session || a.years || "").match(/\d{4}/); return m ? Number(m[0]) : 0; }
    var alumList = (P.alumni || []).slice().sort(function (x, y) {
      return (sessionYear(y) - sessionYear(x)) || ((Number(y.roll) || 0) - (Number(x.roll) || 0));
    });
    // group alumni by degree level, taken from their role
    var GROUPS = [
      { key: "phd", title: "PhD students", test: /ph\.?\s?d|doctor/i },
      { key: "ms", title: "Master's thesis students", test: /master|m\.?\s?sc|\bms\b/i },
      { key: "bs", title: "Bachelor thesis students", test: /bachelor|b\.?\s?sc|honou?rs|\bbs\b|4-2/i },
      { key: "other", title: "Other alumni", test: /./ }
    ];
    function groupOf(a) { for (var g = 0; g < GROUPS.length; g++) if (GROUPS[g].test.test(a.role || "")) return GROUPS[g].key; return "other"; }
    // supervisor's name (PI's name in bold), co-supervisor underneath
    function personName(n, link) {
      var me = (S.highlightAuthor || "").toLowerCase();
      var s = String(n).toLowerCase() === me ? "<strong>" + esc(n) + "</strong>" : esc(n);
      return link ? '<a href="' + esc(link) + '" rel="noopener">' + s + "</a>" : s;
    }
    function supervisorHtml(a) {
      var s = a.supervisor ? personName(a.supervisor, a.supervisorLink) : "";
      if (a.coSupervisor) s += (s ? "<br>" : "") + '<span class="muted small">Co-supervisor:</span> ' + personName(a.coSupervisor, a.coSupervisorLink);
      return s;
    }
    function alumTable(list, showRole, showThesis) {
      return '<div class="table-scroll"><table class="alumni' + (showThesis ? " with-thesis" : "") + '"><thead><tr><th><span class="sr-only">Photo</span></th><th>Name</th><th>Roll no.</th><th>Session</th>' +
        (showThesis ? "<th>Thesis title</th>" : "") + "<th>Supervisor</th><th>Now</th></tr></thead><tbody>" +
        list.map(function (a) {
          return '<tr><td class="alum-photo-cell">' + alumPhoto(a) + "</td>" +
            '<td><strong>' + esc(a.name) + "</strong>" + (showRole && a.role ? '<br><span class="muted small">' + esc(a.role) + "</span>" : "") + "</td>" +
            '<td data-label="Roll no.">' + esc(a.roll || "") + "</td>" +
            '<td data-label="Session">' + esc(a.session || a.years || "") + "</td>" +
            (showThesis ? '<td data-label="Thesis" class="thesis-cell">' + esc(a.thesis || "") + "</td>" : "") +
            '<td data-label="Supervisor">' + supervisorHtml(a) + "</td>" +
            '<td data-label="Now">' + esc(a.now || "") + "</td></tr>";
        }).join("") + "</tbody></table></div>";
    }
    var alumni = alumList.length
      ? GROUPS.map(function (g) {
          var list = alumList.filter(function (a) { return groupOf(a) === g.key; });
          return list.length ? '<h3 class="alum-group">' + g.title + "</h3>" + alumTable(list, g.key === "other", g.key === "ms" || g.key === "phd") : "";
        }).join("")
      : '<p class="muted">No alumni yet.</p>';
    return head("People", "The people who make the lab.") +
      '<div class="wrap section">' + piProfile() +
      (cur ? '<h2>Current members</h2><div class="grid grid-4 people-grid">' + cur + "</div>"
           : '<p class="join-line">Interested in joining the lab? See <a href="join.html">Join us</a>.</p>') +
      "<h2>Alumni</h2>" + alumni + "</div>";
  };

  pages.publications = function () {
    var groups = {}, order = [];
    PUBS.forEach(function (p, i) {
      var g = p.status && p.status !== "published" ? "Submitted and in preparation" : String(p.year || "Other");
      if (!groups[g]) { groups[g] = []; order.push(g); }
      groups[g].push(pubItem(p, i));
    });
    order.sort(function (a, b) {
      var na = /^\d+$/.test(a), nb = /^\d+$/.test(b);
      if (!na && nb) return -1; if (na && !nb) return 1;
      return b.localeCompare(a);
    });
    var body = order.map(function (g) {
      return '<section class="pub-group"><h2 class="pub-year">' + esc(g) + '</h2><ul class="pub-list">' + groups[g].join("") + "</ul></section>";
    }).join("");
    var links = [];
    if (S.links && S.links.scholar) links.push('<a href="' + esc(S.links.scholar) + '">Google Scholar</a>');
    if (S.links && S.links.orcid) links.push('<a href="' + esc(S.links.orcid) + '">ORCID</a>');
    return head("Publications", "Peer-reviewed articles and manuscripts. " + (links.length ? "Full list on " + links.join(" and ") + "." : "")) +
      '<div class="wrap section"><div class="pub-tools"><label for="pub-search" class="small muted">Search</label>' +
      '<input id="pub-search" type="search" placeholder="Title, author, journal or year"><span id="pub-count" class="small muted" aria-live="polite"></span></div>' +
      body + "</div>";
  };

  pages.news = function () {
    var all = sortedNews();
    var news = all.filter(function (n) { return !isEvent(n); });
    var upcoming = all.filter(function (n) { return isEvent(n) && isUpcoming(n); }).reverse();   // soonest first
    var past = all.filter(function (n) { return isEvent(n) && !isUpcoming(n); });
    function list(items, cls) { return '<ul class="news-list ' + (cls || "") + '">' + items.map(newsItem).join("") + "</ul>"; }
    return head("News and events", "Papers, awards and announcements, and the talks and meetings we take part in.") +
      '<div class="wrap section"><p class="news-gallery-link"><a class="btn ghost" href="gallery.html">Photo gallery →</a></p>' +
      '<section class="ne-block"><h2>Upcoming events</h2>' +
        (upcoming.length ? list(upcoming, "events") : '<p class="muted">No upcoming events at the moment.</p>') + "</section>" +
      '<section class="ne-block"><h2>News</h2>' +
        (news.length ? list(news) : '<p class="muted">No news yet.</p>') + "</section>" +
      (past.length ? '<section class="ne-block"><h2>Past events</h2>' + list(past, "events past") + "</section>" : "") +
      "</div>";
  };

  // ---------- gallery ----------
  // all photos attached to News items, plus extra photos from data/gallery.js, newest first
  pages.gallery = function () {
    var items = NEWS.filter(function (n) { return n.image; }).map(function (n) {
      return { image: n.image, caption: n.title + (n.location ? " — " + n.location : ""), date: n.date };
    }).concat(GALLERY.filter(function (g) { return g && g.image; }));
    items.sort(function (a, b) { return String(b.date || "").localeCompare(String(a.date || "")); });
    return head("Gallery", "Conferences, talks, awards and lab life.") +
      '<div class="wrap section">' + (items.length ? '<div class="gallery-grid">' + items.map(function (g) {
        return '<figure class="gallery-item"><img class="zoomable" src="' + esc(g.image) + '" alt="' + esc(g.caption || "") + '" loading="lazy">' +
          '<figcaption><span class="gallery-date">' + (g.date ? fmtDate(g.date) : "") + "</span>" + esc(g.caption || "") + "</figcaption></figure>";
      }).join("") + "</div>" : '<p class="muted">Photos will appear here soon.</p>') + "</div>";
  };

  // ---------- teaching ----------
  pages.teaching = function () {
    function course(c) {
      var notes = (c.notes || []).filter(function (n) { return n && n.file; });
      return '<article class="course">' +
        '<div class="course-head"><span class="course-code">' + esc(c.code || "") + "</span>" +
        (c.current ? '<span class="tag">Current</span>' : "") + "</div>" +
        "<h3>" + esc(c.title || "") + "</h3>" +
        '<p class="course-meta">' + esc([c.level, c.semester].filter(Boolean).join(" · ")) + "</p>" +
        (c.description ? "<p>" + esc(c.description) + "</p>" : "") +
        (c.syllabus ? '<p><a class="btn ghost small-btn" href="' + esc(c.syllabus) + '" rel="noopener">Syllabus</a></p>' : "") +
        (notes.length ? '<h4>Lecture notes</h4><ol class="notes-list">' + notes.map(function (n) {
          return '<li><a href="' + esc(n.file) + '" rel="noopener">' + esc(n.title || n.file) + "</a>" +
            (/\.pdf($|\?)/i.test(n.file) ? ' <span class="file-tag">PDF</span>' : "") + "</li>";
        }).join("") + "</ol>" : "") +
        "</article>";
    }
    var cur = TEACH.filter(function (c) { return c.current; }), past = TEACH.filter(function (c) { return !c.current; });
    var body = !TEACH.length
      ? '<p class="muted">Course information and lecture notes will appear here soon.</p>'
      : (cur.length ? "<h2>Current courses</h2><div class=\"course-grid\">" + cur.map(course).join("") + "</div>" : "") +
        (past.length ? "<h2>" + (cur.length ? "Previous courses" : "Courses") + "</h2><div class=\"course-grid\">" + past.map(course).join("") + "</div>" : "");
    return head("Teaching", "Courses taught by " + esc(PI.name || "") + ", with lecture notes and course materials.") +
      '<div class="wrap section">' + body + "</div>";
  };

  // ---------- blog ----------
  // A small Markdown reader for blog posts: headings (#), paragraphs, **bold**, *italic*,
  // `code`, [links](url), ![images](url), lists (- or 1.), > quotes, ``` code blocks ```, ---
  function mdInline(s) {
    s = esc(s);
    s = s.replace(/`([^`]+)`/g, "<code>$1</code>");
    s = s.replace(/!\[([^\]]*)\]\(([^)\s]+)\)/g, '<img src="$2" alt="$1" class="post-img zoomable">');
    s = s.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, '<a href="$2">$1</a>');
    s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
    s = s.replace(/(^|[^*])\*([^*\s][^*]*)\*/g, "$1<em>$2</em>");
    return s;
  }
  function markdown(md) {
    var lines = String(md).replace(/\r\n?/g, "\n").split("\n"), out = [], i = 0, para = [];
    function flush() { if (para.length) { out.push("<p>" + mdInline(para.join(" ")) + "</p>"); para = []; } }
    while (i < lines.length) {
      var L = lines[i], m;
      if (/^```/.test(L)) {
        flush(); var code = []; i++;
        while (i < lines.length && !/^```/.test(lines[i])) code.push(lines[i++]);
        out.push("<pre><code>" + esc(code.join("\n")) + "</code></pre>"); i++; continue;
      }
      if (!L.trim()) { flush(); i++; continue; }
      if ((m = L.match(/^(#{1,4})\s+(.*)$/))) { flush(); var lv = Math.min(Math.max(m[1].length, 2), 4); out.push("<h" + lv + ">" + mdInline(m[2]) + "</h" + lv + ">"); i++; continue; }
      if (/^(-{3,}|\*{3,})\s*$/.test(L)) { flush(); out.push("<hr>"); i++; continue; }
      if (/^>\s?/.test(L)) {
        flush(); var q = [];
        while (i < lines.length && /^>\s?/.test(lines[i])) q.push(lines[i++].replace(/^>\s?/, ""));
        out.push("<blockquote>" + markdown(q.join("\n")) + "</blockquote>"); continue;
      }
      if (/^\s*([-*]|\d+\.)\s+/.test(L)) {
        flush(); var ordered = /^\s*\d+\./.test(L), items = [];
        while (i < lines.length && /^\s*([-*]|\d+\.)\s+/.test(lines[i])) items.push(lines[i++].replace(/^\s*([-*]|\d+\.)\s+/, ""));
        out.push((ordered ? "<ol>" : "<ul>") + items.map(function (x) { return "<li>" + mdInline(x) + "</li>"; }).join("") + (ordered ? "</ol>" : "</ul>"));
        continue;
      }
      para.push(L.trim()); i++;
    }
    flush();
    return out.join("\n");
  }
  function sortedPosts() { return BLOG.slice().sort(function (a, b) { return String(b.date).localeCompare(String(a.date)); }); }
  function findPost() {
    var slug = (location.search.match(/[?&]p=([^&]+)/) || [])[1];
    slug = slug ? decodeURIComponent(slug) : "";
    return BLOG.filter(function (p) { return p.slug === slug; })[0] || null;
  }
  function postUrl(p) { return "post.html?p=" + encodeURIComponent(p.slug); }

  pages.blog = function () {
    var posts = sortedPosts();
    return head("Blog", "Ideas, stories and explanations from our research, in plain language.") +
      '<div class="wrap section">' + (posts.length ? '<div class="blog-list">' + posts.map(function (p) {
        return '<article class="blog-item">' +
          (p.image ? '<a href="' + postUrl(p) + '" class="blog-thumb"><img src="' + esc(p.image) + '" alt=""></a>' : "") +
          '<div><p class="blog-date">' + fmtDate(p.date) + "</p>" +
          '<h2><a href="' + postUrl(p) + '">' + esc(p.title) + "</a></h2>" +
          (p.summary ? "<p>" + esc(p.summary) + "</p>" : "") +
          '<a class="more" href="' + postUrl(p) + '">Read more →</a></div></article>';
      }).join("") + "</div>" : '<p class="muted">The first posts are coming soon.</p>') + "</div>";
  };

  pages.post = function () {
    var p = currentPost;
    if (!p) return '<div class="wrap section"><h1>Post not found</h1><p><a href="blog.html">← All blog posts</a></p></div>';
    setTimeout(function () {
      var box = $("post-body");
      fetch(p.file + "?v=" + Date.now()).then(function (r) { if (!r.ok) throw new Error(r.status); return r.text(); })
        .then(function (md) {
          md = md.replace(/^\s*#\s+.*\n/, "");          // the title is already shown above
          box.innerHTML = markdown(md);
        })
        .catch(function () { box.innerHTML = '<p class="muted">This post could not be loaded. Check that the file "' + esc(p.file) + '" exists.</p>'; });
    }, 0);
    return '<div class="wrap section"><article class="post">' +
      '<p class="blog-date"><a href="blog.html">← Blog</a> · ' + fmtDate(p.date) + "</p>" +
      "<h1>" + esc(p.title) + "</h1>" +
      '<div id="post-body" class="post-body"><p class="muted">Loading…</p></div></article></div>';
  };

  pages.join = function () {
    var c = S.contact || {};
    function mailto(subject) { return "mailto:" + esc(c.email || "") + (subject ? "?subject=" + encodeURIComponent(subject) : ""); }
    var open = (S.openings || []).length
      ? '<div class="openings">' + S.openings.map(function (o) {
          return '<article class="opening"><h2>' + esc(o.title) + "</h2><p>" + o.text + "</p>" +
            ((o.points || []).length ? '<ul class="opening-points">' + o.points.map(function (p) { return "<li>" + esc(p) + "</li>"; }).join("") + "</ul>" : "") +
            (o.funding ? '<p class="opening-funding"><strong>Possible funding:</strong> ' + o.funding + "</p>" : "") +
            (c.email ? '<p class="opening-apply"><a class="btn" href="' + mailto(o.subject) + '">Apply by email</a>' +
              (o.subject ? '<span class="muted small">Subject: “' + esc(o.subject) + "”</span>" : "") + "</p>" : "") +
            "</article>";
        }).join("") + "</div>"
      : '<p class="muted">There are no open positions right now, but we are always happy to hear from motivated people.</p>';
    return head("Join us", S.joinIntro || "") +
      '<div class="wrap section">' + open +
      '<section class="apply-box"><h2>How to apply</h2><p>' + esc(S.howToApply) + "</p></section>" +
      '<section id="contact" class="contact-card"><h2>Contact</h2>' +
        (S.joinContactNote ? '<p class="muted">' + esc(S.joinContactNote) + "</p>" : "") +
        '<div class="contact-grid"><div>' +
          (c.email ? '<p class="contact-email"><a href="' + mailto("") + '">' + esc(c.email) + "</a></p>" +
            '<p><a class="btn" href="' + mailto("") + '">Email us</a></p>' : "") +
        "</div><div><p><strong>" + esc(PI.name) + "</strong><br>" + esc(String(PI.title || "").split(",")[0]) + "</p>" +
          "<address>" + (c.address || []).map(esc).join("<br>") + "</address></div></div></section></div>";
  };

  function head(title, sub) {
    return '<section class="page-head"><div class="wrap"><h1>' + esc(title) + "</h1>" + (sub ? "<p>" + sub + "</p>" : "") + "</div></section>";
  }

  // ---------- interactions ----------
  function wire() {
    var t = document.querySelector(".nav-toggle"), nav = $("site-nav");
    if (t) t.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      t.setAttribute("aria-expanded", open ? "true" : "false");
    });

    // click a photo to see the whole image; click again or press Esc to close
    function closeLightbox() { var lb = document.querySelector(".lightbox"); if (lb) lb.remove(); }
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") closeLightbox(); });
    document.addEventListener("click", function (e) {
      var z = e.target.closest("img.zoomable");
      if (z) {
        var lb = document.createElement("div");
        lb.className = "lightbox"; lb.setAttribute("role", "dialog"); lb.setAttribute("aria-label", z.alt || "Photo");
        lb.innerHTML = '<button class="lb-close" aria-label="Close">&times;</button><img src="' + esc(z.getAttribute("src")) + '" alt="' + esc(z.alt) + '">' +
          '<div class="lb-cap">' + esc((z.alt || "").replace(/^(Photo|Portrait) of /, "")) + "</div>";
        lb.addEventListener("click", closeLightbox);
        document.body.appendChild(lb);
        lb.querySelector(".lb-close").focus();
        return;
      }
      var b = e.target.closest(".bib-btn");
      if (b) {
        var box = $(b.getAttribute("aria-controls"));
        box.hidden = !box.hidden;
        b.setAttribute("aria-expanded", box.hidden ? "false" : "true");
        return;
      }
      var c = e.target.closest(".copy");
      if (c) {
        var text = c.nextElementSibling.textContent;
        var done = function () { c.textContent = "Copied"; setTimeout(function () { c.textContent = "Copy"; }, 1500); };
        if (navigator.clipboard && window.isSecureContext) navigator.clipboard.writeText(text).then(done);
        else { var ta = document.createElement("textarea"); ta.value = text; document.body.appendChild(ta); ta.select(); document.execCommand("copy"); ta.remove(); done(); }
        return;
      }
      var chip = e.target.closest(".chip");
      if (chip) {
        document.querySelectorAll(".chip").forEach(function (x) { x.setAttribute("aria-pressed", x === chip ? "true" : "false"); });
        var f = chip.getAttribute("data-f");
        document.querySelectorAll("#news-list li").forEach(function (li) {
          li.hidden = !(f === "all" || li.getAttribute("data-type") === f);
        });
      }
    });

    var s = $("pub-search");
    if (s) {
      var count = $("pub-count");
      var update = function () {
        var q = s.value.trim().toLowerCase(), n = 0;
        document.querySelectorAll(".pub").forEach(function (li) {
          var ok = !q || li.getAttribute("data-search").indexOf(q) !== -1;
          li.hidden = !ok; if (ok) n++;
        });
        document.querySelectorAll(".pub-group").forEach(function (g) {
          g.hidden = !g.querySelector(".pub:not([hidden])");
        });
        count.textContent = n + (n === 1 ? " paper" : " papers");
      };
      s.addEventListener("input", update); update();
    }
  }

  // ---------- build ----------
  var page = document.body.getAttribute("data-page") || "home";
  var file = page === "home" ? "index.html" : page === "post" ? "blog.html" : page + ".html";
  var currentPost = page === "post" ? findPost() : null;
  var titles = { home: "", research: "Research", pi: PI.name || "PI", people: "People", publications: "Publications", news: "News and events",
                 blog: "Blog", post: currentPost ? currentPost.title : "Blog", teaching: "Teaching", gallery: "Gallery", join: "Join us" };
  document.title = titles[page]
    ? titles[page] + " · " + (S.labShortName || S.labName)
    : (S.labName || "Lab") + (S.labShortName ? " (" + S.labShortName + ")" : "");
  $("site-header").outerHTML = header(file);
  $("content").innerHTML = pages[page] ? pages[page]() : "";
  $("site-footer").outerHTML = footer();
  wire();

  // private visitor statistics (GoatCounter: no cookies, only the site owner sees the numbers)
  var gc = String(S.goatcounter || "").trim();
  if (/^[a-z0-9-]+$/i.test(gc) && !/^(localhost|127\.0\.0\.1)$/.test(location.hostname) && location.protocol !== "file:") {
    var g = document.createElement("script");
    g.async = true; g.src = "https://gc.zgo.at/count.js";
    g.setAttribute("data-goatcounter", "https://" + gc + ".goatcounter.com/count");
    document.body.appendChild(g);
  }
})();
