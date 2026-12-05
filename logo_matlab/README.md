# Lab logo in MATLAB

Two versions of the lab logo: a leader (orange) and five followers (white) moving together,
linked by interaction lines. Each line tapers from the leader to the follower and is wider when
the follower is closer (stronger interaction).

| File | What it makes |
|---|---|
| `make_logo.m` | The plain logo, as on the website → `logo.png` |
| `make_letterhead_logo.m` | Badge for a letter pad, posters and slides: the logo with the lab name around the top and "BASAK LAB · PUST" around the bottom → `letterhead_logo.png` and `letterhead_logo.pdf` |
| `draw_logo.m` | The drawing itself, used by both scripts (same geometry and colours as `assets/img/logo.svg`) |

## Run

In MATLAB, from this folder:

```matlab
make_logo                        % logo.png, about 1200 x 1200 px
make_letterhead_logo             % letterhead_logo.png (about 2400 px) and letterhead_logo.pdf
make_letterhead_logo('badge', 1200)   % other file name and size
make_logo('logo_black.png', 1200, 'black')   % other versions: 'white', 'black', 'lines', 'icon'
```

Ready-made SVG versions for the web are in `assets/img/logo-versions/`.

Tested with MATLAB R2024b. PNG files have a white background outside the circle.

## Letter pad (Word)

Insert > Pictures > `letterhead_logo.png`, then resize it to about 2.5–3 cm wide and place it in
the header. The PNG is about 2400 px, sharp enough for printing.

## Change the design

- Logo (positions, sizes, colours): top of `draw_logo.m`
- Badge text, font, text colour, rings: top of `make_letterhead_logo.m`
  (`topText`, `bottomText`, `fontName`, `textColor`, `ringColor`, `dotColor`)
