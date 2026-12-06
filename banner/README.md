# Lab banner (MATLAB)

The banner shows collective systems from our research, in the same layout as the moving
background of the website home page:

| Where | What |
|---|---|
| upper left | a bird flock |
| lower left | *Dictyostelium* cells streaming into an aggregate on cAMP waves (cells with nucleus) |
| middle | the lab name and text |
| upper right | a milling fish school |
| lower right | a marching locust band |
| bottom | a solitary wave travelling along |

## Files

| File | What it does |
|---|---|
| `make_banner_png.m` | **Still picture** for the LinkedIn background photo → `linkedin_banner.png` (3168 × 792 px = LinkedIn's 1584 × 396 at double size) |
| `make_banner_movie.m` | **Movie** of the moving banner → `lab_banner_movie.mp4` (12 s, 30 frames/s, 1584 × 396 px) |
| `banner_state.m` | starting positions of all agents |
| `banner_step.m` | moves all agents forward in time (same rules as the website) |
| `banner_draw.m` | draws one frame (shapes, colours, layout, text) |
| `banner_figure.m` | the hidden figure used for drawing |
| `previous/` | the earlier still banners (version 1 and 2) |

## Run

In MATLAB, from this folder:

```matlab
make_banner_png                         % linkedin_banner.png, with text
make_banner_png('pic.png', false)       % picture only, no text
make_banner_png('pic.png', true, 5)     % another moment (after 5 s of motion)

make_banner_movie                       % lab_banner_movie.mp4, 12 s, with text
make_banner_movie('m.mp4', 20)          % 20 s long
make_banner_movie('m.mp4', 12, false)   % no text
make_banner_movie('m.mp4', 12, true, 1920, 480)   % other size
```

Tested with MATLAB R2024b. The movie takes a few minutes.

## Change the text

Edit the `txt = struct(...)` lines near the top of `make_banner_png.m` and `make_banner_movie.m`
(title, line1, line2, url). Leave a field as `''` to hide that line.

## Where to use them

- **LinkedIn background photo:** `linkedin_banner.png`. LinkedIn only accepts a still picture
  there (an animated GIF shows only its first frame). On a computer, the round profile photo
  covers the lower-left corner.
- **LinkedIn Featured section, posts, slides:** `lab_banner_movie.mp4`.
- **Website:** nothing to do. The home page draws the same scene live in the browser
  (`heroAnimation` in `assets/js/site.js`), which is sharper and loads faster than a movie.
  If you change shapes or positions here, change them there too (the code is written the same way).
