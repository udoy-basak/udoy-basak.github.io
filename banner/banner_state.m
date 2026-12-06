function st = banner_state(seed)
%BANNER_STATE  Starting positions of all agents of the lab banner.
%   st = banner_state        same agents every time (seed 1)
%   st = banner_state(7)     another random arrangement
%
%   The banner shows collective systems from our research (the same scene
%   as the moving background of the website home page):
%     - a bird flock (upper left)
%     - Dictyostelium cells streaming into an aggregate on cAMP waves (lower left)
%     - a milling fish school (upper right)
%     - a marching locust band (lower right)
%     - a solitary wave travelling along the bottom
%   The middle is kept for the text.
%
%   Used by make_banner_png.m and make_banner_movie.m.

if nargin < 1, seed = 1; end
rs = RandStream('mt19937ar', 'Seed', seed);
st.rs = rs;
st.t  = 0;

% Dictyostelium cells: distance to the centre r (0..1), spiral arm, small
% offset j, "free" cells that wander, own angle a (free cells), size s
n = 210;
st.cell.r    = rand(rs, n, 1);
st.cell.arm  = floor(rand(rs, n, 1) * 7);
st.cell.j    = (rand(rs, n, 1) - .5) * .16;
st.cell.free = rand(rs, n, 1) < .12;
st.cell.a    = rand(rs, n, 1) * 2*pi;
st.cell.s    = .8 + rand(rs, n, 1) * .5;

% fish: orbit radius rho (share of school radius), angle th, tail phase ph,
% size s, colour index c (see FISH colours in banner_draw.m)
n = 85;
st.fish.rho = .45 + rand(rs, n, 1) * .55;
st.fish.th  = rand(rs, n, 1) * 2*pi;
st.fish.ph  = rand(rs, n, 1) * 2*pi;
st.fish.s   = .8 + rand(rs, n, 1) * .45;
st.fish.c   = floor(rand(rs, n, 1) * 6) + 1;

% locusts: position x, y (0..1 inside the band), heading h, size s, speed v,
% colour shade c
n = 115;
st.loc.x = rand(rs, n, 1);
st.loc.y = rand(rs, n, 1);
st.loc.h = (rand(rs, n, 1) - .5) * .3;
st.loc.s = .8 + rand(rs, n, 1) * .4;
st.loc.v = .75 + rand(rs, n, 1) * .5;
st.loc.c = rand(rs, n, 1);

% birds: place in the flock (ox, oy; gaussian), drift phases p, q,
% wing-beat phase f, size s
n = 55;
gr = sqrt(-2 * log(1 - rand(rs, n, 1) * .97)) * .42;
ga = rand(rs, n, 1) * 2*pi;
st.bird.ox = cos(ga) .* gr * 1.5;
st.bird.oy = sin(ga) .* gr;
st.bird.p  = rand(rs, n, 1) * 2*pi;
st.bird.q  = rand(rs, n, 1) * 2*pi;
st.bird.f  = rand(rs, n, 1) * 2*pi;
st.bird.s  = .75 + rand(rs, n, 1) * .5;
end
