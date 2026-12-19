// Comment box for the blog pages, using a Google Form (to collect comments)
// and its Google Sheet (to show the comments you approve).
//
// Setup (all free):
//  1. Google Form with three short questions titled exactly: Name, Comment, Post
//  2. Form "Responses" > link to a Google Sheet. In the responses tab add a column E titled
//     Approved; type yes in it for each comment that should appear on the blog.
//  3. Add a second tab named Approved with, in cell A1:
//       =QUERY('Form responses 1'!A:E, "select A,B,C,D where lower(E) = 'yes'", 1)
//  4. File > Share > Publish to web > choose ONLY the Approved tab > CSV > Publish.
//     (Unapproved comments stay private in the responses tab.)
//  5. Fill in the values below. While FORM_ID is empty, the comment section stays hidden.
(function () {
  var CONFIG = {
    FORM_ID: '1FAIpQLScOu0TiL_KJ6yAslwybTDFqh628bLa_BglvUrzTk1jZ-XpPGw',   // Form "Blog comments"
    ENTRY_NAME: 'entry.610706878',
    ENTRY_COMMENT: 'entry.1969979734',
    ENTRY_POST: 'entry.483910284',
    // published CSV of the "Approved" tab of the sheet "Blog comments (Responses)"
    SHEET_CSV: 'https://docs.google.com/spreadsheets/d/e/2PACX-1vSSoiR-D-qtkWuhSm1lQXg2aXnSzXSxgb7mwTzurqs8nWC6qvhN1xoRIUTOCOsk2OufrzzxSe0C05PQ/pub?gid=1082944167&single=true&output=csv'
  };

  var box = document.getElementById('comments');
  var host = document.getElementById('comment_box');
  if (!box || !host || !CONFIG.FORM_ID) return;
  box.hidden = false;

  var post = location.pathname.split('/').pop().replace(/\.html$/, '') || 'index';
  var BN = '০১২৩৪৫৬৭৮৯';
  function bn(s) { return String(s).replace(/\d/g, function (d) { return BN[d]; }); }

  var css = document.createElement('style');
  css.textContent =
    '#comment_box form{display:grid;gap:10px;margin:14px 0 26px}' +
    '#comment_box input,#comment_box textarea{font-family:inherit;font-size:16px;line-height:1.5;padding:10px 12px;border:2px solid var(--rule,#ddd);border-radius:10px;background:var(--bg,#fff);color:var(--ink,#111);width:100%}' +
    '#comment_box textarea{min-height:110px;resize:vertical}' +
    '#comment_box button{justify-self:start;font:600 16px "Anek Bangla",sans-serif;min-height:44px;padding:0 20px;border-radius:10px;border:0;background:var(--red,#e2401f);color:#fff;cursor:pointer}' +
    '#comment_box .cmsg{font-size:15px;color:var(--mute,#666);min-height:1.4em}' +
    '#comment_box .cl{list-style:none;margin:0;padding:0}' +
    '#comment_box .cl li{border-top:1px solid var(--rule,#ddd);padding:14px 0}' +
    '#comment_box .cl b{font-family:"Anek Bangla",sans-serif}' +
    '#comment_box .cl small{color:var(--mute,#666);margin-left:8px}' +
    '#comment_box .cl p{margin:6px 0 0;white-space:pre-wrap}' +
    '#comment_box .hp{position:absolute;left:-9999px}';
  document.head.appendChild(css);

  host.innerHTML =
    '<form id="cform" novalidate>' +
    '<input id="c_name" name="name" maxlength="60" placeholder="আপনার নাম" autocomplete="name" required>' +
    '<textarea id="c_text" name="comment" maxlength="2000" placeholder="আপনার মন্তব্য" required></textarea>' +
    '<input class="hp" id="c_web" name="website" tabindex="-1" autocomplete="off" aria-hidden="true">' +
    '<button type="submit">মন্তব্য পাঠান</button>' +
    '<div class="cmsg" id="cmsg" aria-live="polite"></div>' +
    '</form>' +
    '<ul class="cl" id="clist"></ul>';

  var form = document.getElementById('cform'), msg = document.getElementById('cmsg');
  form.addEventListener('submit', function (e) {
    e.preventDefault();
    var name = document.getElementById('c_name').value.trim();
    var text = document.getElementById('c_text').value.trim();
    if (document.getElementById('c_web').value) return;          // spam bot
    if (!name || !text) { msg.textContent = 'নাম আর মন্তব্য দুটোই লিখুন।'; return; }
    var body = new URLSearchParams();
    body.append(CONFIG.ENTRY_NAME, name);
    body.append(CONFIG.ENTRY_COMMENT, text);
    body.append(CONFIG.ENTRY_POST, post);
    msg.textContent = 'পাঠানো হচ্ছে…';
    fetch('https://docs.google.com/forms/d/e/' + CONFIG.FORM_ID + '/formResponse',
          { method: 'POST', mode: 'no-cors', body: body })
      .then(function () {
        form.reset();
        msg.textContent = 'ধন্যবাদ! মন্তব্যটি দেখে নিয়ে এখানে প্রকাশ করা হবে।';
      })
      .catch(function () { msg.textContent = 'পাঠানো যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।'; });
  });

  // ---- show approved comments for this post ----
  function parseCSV(t) {
    var rows = [], row = [], f = '', q = false;
    for (var i = 0; i < t.length; i++) {
      var c = t[i];
      if (q) {
        if (c === '"') { if (t[i + 1] === '"') { f += '"'; i++; } else q = false; }
        else f += c;
      } else if (c === '"') q = true;
      else if (c === ',') { row.push(f); f = ''; }
      else if (c === '\n') { row.push(f); rows.push(row); row = []; f = ''; }
      else if (c !== '\r') f += c;
    }
    if (f !== '' || row.length) { row.push(f); rows.push(row); }
    return rows;
  }
  if (!CONFIG.SHEET_CSV) return;
  fetch(CONFIG.SHEET_CSV + (CONFIG.SHEET_CSV.indexOf('?') < 0 ? '?' : '&') + 't=' + Date.now())
    .then(function (r) { return r.ok ? r.text() : ''; })
    .then(function (t) {
      var rows = parseCSV(t); if (rows.length < 2) return;
      var h = rows[0].map(function (x) { return x.trim().toLowerCase(); });
      var iT = h.indexOf('timestamp'), iN = h.indexOf('name'), iC = h.indexOf('comment'),
          iP = h.indexOf('post'), iA = h.indexOf('approved');
      if (iN < 0 || iC < 0 || iP < 0) return;
      var list = document.getElementById('clist');
      rows.slice(1).filter(function (r) {
        // the published tab holds approved comments only; an Approved column, if present, is checked too
        return (r[iP] || '').trim() === post && (r[iC] || '').trim() !== '' &&
               (iA < 0 || /^(yes|y|ok|1|হ্যাঁ)$/i.test((r[iA] || '').trim()));
      }).forEach(function (r) {
        var li = document.createElement('li');
        var b = document.createElement('b'); b.textContent = r[iN];
        var s = document.createElement('small'); s.textContent = iT >= 0 ? bn((r[iT] || '').split(' ')[0]) : '';
        var p = document.createElement('p'); p.textContent = r[iC];
        li.appendChild(b); li.appendChild(s); li.appendChild(p);
        list.appendChild(li);
      });
    })
    .catch(function () {});
})();
