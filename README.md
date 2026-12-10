# Lab website

**Step-by-step editing guide (PDF): [guide/Website_Guide.pdf](guide/Website_Guide.pdf)**. It covers every section:
which file to open, how to add / change / delete, and tips.

A simple lab website for GitHub Pages. No build tools needed.
All the content lives in the **`data/`** folder. You edit those files; the pages fill themselves in.

Live address (once published): https://udoy-basak.github.io/

## Pages

| Page | File it reads |
|---|---|
| Home | `data/site.js` (name, mission), `data/research.js`, `data/news.js`, `data/publications.js` |
| Research | `data/research.js` |
| People | PI profile at the top from `data/pi.js`, then members and alumni from `data/people.js` |
| Publications | `data/publications.js` |
| News | `data/news.js` |
| Join us + contact | `data/site.js` |

## Editing from any computer (no installs)

1. Go to https://github.com/udoy-basak/udoy-basak.github.io and sign in.
2. Click the `data` folder, then the file you want (e.g. `news.js`).
3. Click the **pencil icon** (Edit this file), make the change.
4. Click **Commit changes…** → **Commit changes**.
5. Wait 1–2 minutes and refresh https://udoy-basak.github.io/ . If you still see the old version, press **Ctrl+F5** (browsers keep an old copy for up to 10 minutes).

To add a photo or PDF: open the folder (e.g. `assets/img/people`), click **Add file → Upload files**, drag the file in, and click **Commit changes**. Then write its path in the data file, e.g. `photo: "assets/img/people/jane.jpg"`.

If a page turns blank after an edit, open the **Actions** tab to confirm it published, then check the file you edited for a missing comma or quote. You can undo any change from the file's **History**.

## How to edit

Open a file in `data/` with any text editor (Notepad works; VS Code is nicer), change the text between the quotes, and save.
You can also edit directly on github.com: open the file, click the pencil icon, edit, and click **Commit changes**. The site updates in about a minute.

Three rules keep the files working:

1. Text goes inside quotes: `"like this"`. If your text contains a `"`, write `\"` instead.
2. Blocks `{ ... }` in a list are separated by commas.
3. Lines starting with `//` are notes; they are ignored.

If a page turns blank after an edit, a comma or quote is usually missing. Undo the last change and try again.

### Change the lab name, mission, contact or links
Edit `data/site.js`. Add your Google Scholar and ORCID links under `links`; empty `""` links are hidden.

### Add a lab member
In `data/people.js`, copy one block inside `current: [ ... ]`, paste it after the last one (with a comma between), and edit it:

```js
{
  name: "Jane Doe",
  role: "PhD student",
  photo: "assets/img/people/jane.jpg",
  bio: "Works on ...",
  email: "",
  links: { scholar: "", github: "", website: "" }
},
```

Put the photo in `assets/img/people/` (a square JPG about 400×400 px is ideal). With `photo: ""` the person's initials are shown.

### Move someone to alumni
Delete their block from `current` and add a block to `alumni`:

```js
{
  name: "Jane Doe",
  photo: "assets/img/people/jane.jpg",
  roll: "160111",
  role: "MSc student",
  years: "2022 – 2026",
  now: "Postdoc, Some University"
},
```

`photo` and `roll` can be left as `""`: the photo then shows the person's initials, and the roll number stays empty.
The order in the file does not matter: alumni are sorted automatically by session (newest first), then by roll number.
A photo works whether the file ends in `.jpg` or `.jpeg`.

### Add a paper
In `data/publications.js`, copy one block, paste it at the top of the list, and edit it.
The page groups papers by year, puts your name in bold (set in `site.js` → `highlightAuthor`), and builds the BibTeX entry automatically.

```js
{
  title: "Paper title",
  authors: ["A. Author", "U. S. Basak"],
  journal: "Journal name",
  year: 2027, volume: "12", number: "3", pages: "100–110",
  doi: "10.xxxx/xxxxx", pdf: "", code: "", status: "published"
},
```

- `status`: `"published"`, `"submitted"` or `"in preparation"`
- `pdf`: a link, or a file you put in `assets/pdf/` (e.g. `"assets/pdf/paper.pdf"`)
- `selected: true` also shows the paper on the home page
- `bibtex: "..."` lets you paste your own BibTeX instead of the automatic one

### Add a course and lecture notes (Teaching page)

1. Upload the PDFs: open the folder `teaching` on GitHub, click **Add file → Upload files**,
   drag the PDFs in, and click **Commit changes**. Use one folder per course, e.g. `teaching/MATH2201/`.
2. In `data/teaching.js`, copy the example block (remove the `//` at the start of its lines) and edit it:

   ```js
   {
     code: "MATH 2201",
     title: "Ordinary Differential Equations",
     level: "Undergraduate, 2nd year",
     semester: "Spring 2027",
     current: true,
     description: "One or two sentences about the course.",
     syllabus: "teaching/MATH2201/syllabus.pdf",
     notes: [
       { title: "Lecture 1: Introduction", file: "teaching/MATH2201/lecture01.pdf" },
       { title: "Lecture 2: First-order equations", file: "teaching/MATH2201/lecture02.pdf" }
     ]
   },
   ```

   Courses with `current: true` appear first, under "Current courses".

### Photo gallery

The Gallery page (linked from the News page and the footer) shows every photo attached to a News item automatically.
To add other photos, upload them to `assets/img/gallery/` and add a line to `data/gallery.js`:

```js
{ image: "assets/img/gallery/lab_dinner.jpg", caption: "Lab dinner after the semester", date: "2027-01-20" },
```

### Write a blog post

1. **Write the post.** On GitHub, open the folder `blog/posts`, click **Add file → Create new file**,
   and name it with the date and a short title, e.g. `2027-01-15-why-locusts-swarm.md`.
   Write the text in Markdown:

   ```
   # Why do locusts swarm?

   A normal paragraph. Leave an empty line between paragraphs.

   ## A section heading

   Some **bold** text, some *italic* text, and a [link](https://example.org).

   - a list item
   - another item

   ![A picture](blog/images/swarm.jpg)

   > A quotation.
   ```

   The first line (`# ...`) is the title; it is shown once at the top of the post.
   Pictures go in the folder `blog/images` (upload them there first).
   Click **Commit changes**.

2. **List the post.** In `data/blog.js`, copy the block of an existing post, paste it
   inside `window.BLOG = [ ... ]` (with a comma between blocks), and edit it:

   ```js
   {
     slug: "why-locusts-swarm",
     title: "Why do locusts swarm?",
     date: "2027-01-15",
     summary: "One or two sentences that make people want to read it.",
     image: "",
     file: "blog/posts/2027-01-15-why-locusts-swarm.md"
   },
   ```

   The Blog page shows posts newest first; each opens on its own page.

### Add news or an event
In `data/news.js`, add a line anywhere (the page sorts by date):

```js
{ date: "2027-03-15", type: "news", title: "Welcome, Jane!", text: "Jane joins the lab as a PhD student." },
```

`type` is `"news"` or `"event"`. The home page shows the 4 newest items.
Add `pinned: true` to an item to keep it first on the home page.

### Home page text and highlight cards
In `data/site.js`: `mission` is the short text on the home page (keep it to two sentences),
`missionFull` is the longer paragraph at the top of the Research page. (Optional: `highlights` adds
cards under the moving picture: label, title, text, link.)

### Text size
At the top of `assets/css/style.css`: `html { font-size: 17px }` sets headings, buttons and menus,
`body { font-size: 18.5px }` sets normal text.

### Add a research area
In `data/research.js`, copy a block and edit it. Put the picture in `assets/img/research/`.

### Change the PI photo, bio, positions
Edit `data/pi.js`. To use your own photo instead of the PUST one, put it in `assets/img/people/` and change `photo:`.

### The logo
The logo is `assets/img/logo.svg`; the browser-tab icon is a simpler version, `assets/img/favicon.svg`.
One-colour versions (white on green, black, black lines) are in `assets/img/logo-versions/`.
It shows a leader (orange) and followers moving together, linked by interaction lines.
The MATLAB code that draws it is in `logo_matlab/` (run `make_logo` there).
To hide the logo, set `logo: ""` in `data/site.js`.

### Visitor statistics (private)

- Dashboard: **https://basaklab.goatcounter.com** — log in with the email and password you chose on GoatCounter.
- There is also a small **"Site statistics"** link at the very bottom of every page. Visitors who click it only see a login page; the numbers are visible only to you.
- Shows visitors per day, which pages people read, their countries, and where they came from (Google, LinkedIn, ...). No cookies are used.
- Forgot the password? Use "Forgot password" on the login page (it is sent to your email).
- To switch counting off: in `data/site.js`, set `goatcounter: "",`.

### Change the color
In `assets/css/style.css`, change `--accent` (and `--accent-dark`) at the top.

## Preview on your computer

Double-click `index.html`; it opens in your browser. Refresh after each edit.

## Publishing

The site is published from the GitHub repository `udoy-basak/udoy-basak.github.io`.
The workflow in `.github/workflows/pages-deploy.yml` republishes the site every time something is pushed to the `main` branch.

One-time setting on GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.

## Still to fill in

- `data/pi.js`: the Max Planck Institute position (full institute name, start year)

## Space limits (GitHub Pages)

- Whole site: up to 1 GB. Single file: up to 100 MB (keep PDFs and photos under a few MB each).
- Your photo and CV are stored in the site (`assets/img/people/udoy_basak.jpg`, `assets/pdf/Udoy_Basak_CV.pdf`);
  to update them, upload a new file with the same name.
