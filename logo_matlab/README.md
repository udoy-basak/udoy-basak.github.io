# Lab logo in MATLAB

`make_logo.m` redraws the lab logo: a leader (orange) and five followers (white) moving together,
linked by interaction lines. Each line tapers from the leader to the follower, and it is wider when
the follower is closer (stronger interaction).

It uses the same geometry and colours as the website logo `assets/img/logo.svg`.

## Run

In MATLAB, from this folder:

```matlab
make_logo                       % saves logo.png (about 1200 x 1200 px)
make_logo('logo_big.png', 3000) % another file name and size
```

Tested with MATLAB R2024b. MATLAB saves PNG files with a white background outside the circle;
the website uses the SVG version, which has a transparent background.

## Change the design

All settings are at the top of `make_logo.m`:

- `heading`: direction of motion (degrees; negative points up)
- `followers`: follower positions relative to the leader, as [forward, sideways]
- `followerScale`, `leaderScale`: arrow sizes
- `bgColors`: the three background gradient colours (now forest green)
- `leaderC1`, `leaderC2`, `lineColor`: leader and line colours
