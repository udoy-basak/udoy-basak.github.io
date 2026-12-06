function banner_draw(ax, st, W, H, txt)
%BANNER_DRAW  Draw one frame of the lab banner into axes AX.
%   banner_draw(ax, st, W, H)        picture only
%   banner_draw(ax, st, W, H, txt)   with text in the middle; txt is a struct
%                                     with fields title, line1, line2, url
%                                     (any field may be missing or '')
%
%   The axes must cover the whole figure and show 0..W by 0..H in pixels,
%   with the y axis pointing down (set by make_banner_png / make_banner_movie).
%   Same shapes, colours and layout as the website (assets/js/site.js):
%   birds upper left, cells lower left, text in the middle, fish upper right,
%   locusts lower right, a solitary wave along the bottom.

if nargin < 5, txt = []; end
cla(ax); hold(ax, 'on');
t  = st.t;
S  = max(.6, min(1.4, H / 420));                 % size of the agents follows the height
pt = 72 / get(0, 'ScreenPixelsPerInch');          % 1 pixel in points (line widths)
bg = [11 25 49; 15 39 72] / 255;                  % background: dark blue, left -> right
bgMid = mean(bg);

% ---------- background ----------
g = permute(interp1([0 1], bg, linspace(0, 1, 256)), [3 1 2]);
image(ax, [0 W], [0 H], repmat(g, 2, 1));

% ---------- bird flock (upper left) ----------
B = st.bird;
bx = W * .15 + W * .035 * sin(t * .23);  by = H * .2 + H * .03 * sin(t * .37);
BR = min(H * .2, W * .09);
sq = 1 + .25 * sin(t * .3);
X = bx + BR * (B.ox * sq + .06 * sin(t * .9 + B.p));
Y = by + BR * (.75 * B.oy / sq + .06 * sin(t * 1.1 + B.q));
% each bird (starling-like, seen from below, head at +x): swept-back pointed
% wings that beat (they look shorter on the up- and down-stroke), body,
% head, beak and a fanned tail
flockHd = -.25 + .35 * sin(t * .3);
wing = {}; body = {};
for k = 1:numel(X)
    L = 11 * S * B.s(k);  span = L * (.35 + .75 * abs(cos(B.f(k))));
    hd = flockHd + .12 * sin(t * .7 + B.p(k));
    for sd = [-1 1]
        Wg = [L*.16 sd*L*.06; qbez([L*.16 sd*L*.06], [L*.12 sd*span*.55], [-L*.5 sd*span], 8); ...
              qbez([-L*.5 sd*span], [-L*.16 sd*span*.4], [-L*.17 sd*L*.06], 8)];
        wing{end+1} = place(Wg, X(k), Y(k), hd);                      %#ok<AGROW>
    end
    body{end+1} = place(ell(-L*.02, 0, L*.46, L*.1, 0, 16), X(k), Y(k), hd);            %#ok<AGROW>
    body{end+1} = place(ell(L*.44, 0, L*.095, L*.095, 0, 10), X(k), Y(k), hd);          %#ok<AGROW>
    body{end+1} = place([L*.5 -L*.035; L*.66 0; L*.5 L*.035], X(k), Y(k), hd);          %#ok<AGROW>
    body{end+1} = place([-L*.4 -L*.05; -L*.72 -L*.15; qbez([-L*.72 -L*.15], [-L*.66 0], [-L*.72 L*.15], 6); ...
                         -L*.4 L*.05], X(k), Y(k), hd);                                %#ok<AGROW>
end
polys(ax, wing, [198 208 228]/255, .92);
polys(ax, body, [232 238 250]/255, .95);

% ---------- Dictyostelium aggregation (lower left) ----------
dx = W * .14;  dy = H * .7;  R = min(H * .28, W * .12);
th = linspace(0, 2*pi, 160)';
for k = 0:2
    rr = mod(t/6 + k/3, 1) * 1.25 * R;
    a = .16 * (1 - rr / (1.25 * R));
    plot(ax, dx + rr*cos(th), dy + rr*sin(th), 'Color', [255 170 80]/255 * a + bgMid * (1 - a), ...
         'LineWidth', 6 * S * pt);
end
[V, F] = discMesh(dx, dy, R * .22);                                   % glow of the aggregate
patch(ax, 'Vertices', V, 'Faces', F, 'FaceColor', [255 200 120]/255, 'EdgeColor', 'none', ...
      'FaceVertexAlphaData', .75 * max(0, 1 - hypot(V(:,1)-dx, V(:,2)-dy) / (R*.22)), ...
      'FaceAlpha', 'interp', 'AlphaDataMapping', 'none');
C = st.cell;
ang = C.arm * 2*pi/7 + 1.7 * (1 - C.r) + C.j .* (.4 + C.r);
ang(C.free) = C.a(C.free);
cx = dx + cos(ang) .* C.r * R;  cy = dy + sin(ang) .* C.r * R;
outl = {}; nuc = {}; nucl = {};
q = linspace(0, 2*pi, 19)';  q(end) = [];
for k = 1:numel(cx)
    a = 5 * S * C.s(k);  b = 2.9 * S * C.s(k);  ph = C.a(k) * 3 + t * 2.2;
    w = 1 + .1 * sin(3*q + ph) + .07 * sin(5*q - ph * 1.3);
    P = [cos(q) .* a .* w .* (1 + .15 * (cos(q) > 0)), sin(q) .* b .* w];
    hd = ang(k) + pi;                                                 % heading: towards the centre
    outl{end+1} = place(P, cx(k), cy(k), hd);                         %#ok<AGROW>
    nuc{end+1}  = place(ell(-a*.22, 0, b*.42, b*.36, 0, 12), cx(k), cy(k), hd);   %#ok<AGROW>
    nucl{end+1} = place(ell(-a*.26, -b*.1, b*.12, b*.12, 0, 8), cx(k), cy(k), hd); %#ok<AGROW>
end
polys(ax, outl, [238 170 95]/255, .82, [255 222 170]/255, .75, .6 * S * pt);
polys(ax, nuc,  [120 62 28]/255, .85);
polys(ax, nucl, [255 240 215]/255, .5);

% ---------- milling fish school (upper right) ----------
FISH = {[ 31 111 209; 143 211 255;  11  47 102], [ 22 168 160; 159 240 224;  11  90  85], ...
        [242 178  28; 255 240 160; 176 106   0], [240 102  43; 255 194 154; 255 255 255], ...
        [122  79 214; 200 180 255;  58  31 128], [ 47 184  90; 184 245 168;  20  96  45]};
fx = W * .86;  fy = H * .3;  FR = min(H * .24, W * .09);
Fh = st.fish;
bodyP = {}; bodyC = {}; tails = {}; tailC = zeros(0, 3); fins = {}; finC = zeros(0, 3);
stripe = cell(1, 6); eyesW = {}; eyesB = {};
for k = 1:numel(Fh.th)
    r = FR * (Fh.rho(k) + .04 * sin(Fh.ph(k)));
    x = fx + cos(Fh.th(k)) * r;  y = fy + sin(Fh.th(k)) * r * .8;
    hd = Fh.th(k) + pi/2 - .12;
    col = FISH{Fh.c(k)} / 255;
    L = 8.5 * S * Fh.s(k);  w = L * .3;  tl = sin(Fh.ph(k) * 3) * L * .22;
    P = [L 0; qbez([L 0], [L*.75 -w], [L*.1 -w], 6); qbez([L*.1 -w], [-L*.5 -w*.8], [-L*.78 -w*.18 + tl*.3], 6); ...
         -L*.78, w*.18 + tl*.3; qbez([-L*.78 w*.18 + tl*.3], [-L*.5 w*.8], [L*.1 w], 6); ...
         qbez([L*.1 w], [L*.75 w], [L 0], 5)];
    m = min(abs(P(:,2)) / w, 1);                                      % counter-shading: dark middle, light sides
    bodyP{end+1} = place(P, x, y, hd);                                %#ok<AGROW>
    bodyC{end+1} = col(1,:) .* (1 - m) + col(2,:) .* m;               %#ok<AGROW>
    T = [-L*.74 tl*.3; qbez([-L*.74 tl*.3], [-L*1.05 tl - w*.4], [-L*1.32 tl - w*1.05], 5); ...
         qbez([-L*1.32 tl - w*1.05], [-L*1.12 tl], [-L*1.32 tl + w*1.05], 5); ...
         qbez([-L*1.32 tl + w*1.05], [-L*1.05 tl + w*.4], [-L*.74 tl*.3], 5)];
    tails{end+1} = place(T, x, y, hd);  tailC(end+1, :) = col(1,:);   %#ok<AGROW>
    for sd = [-1 1]
        Fn = [L*.36 sd*w*.85; qbez([L*.36 sd*w*.85], [L*.16 sd*w*1.5], [L*.08 sd*w*1.25], 5); L*.16 sd*w*.8];
        fins{end+1} = place(Fn, x, y, hd);  finC(end+1, :) = col(1,:);   %#ok<AGROW>
        eyesW{end+1} = place(ell(L*.7, sd*w*.5, w*.17, w*.17, 0, 8), x, y, hd);   %#ok<AGROW>
        eyesB{end+1} = place(ell(L*.73, sd*w*.5, w*.1, w*.1, 0, 6), x, y, hd);    %#ok<AGROW>
    end
    stripe{Fh.c(k)}{end+1} = place([L*.7 0; -L*.7 tl*.25], x, y, hd);
end
polys(ax, bodyP, bodyC, 1);
for c = 1:6
    if ~isempty(stripe{c})
        col = FISH{c}(3,:) / 255;
        lines_(ax, stripe{c}, col, .8, max(.7, 8.5*S*.3*.28) * pt);
    end
end
polys(ax, tails, tailC, 1);
polys(ax, fins, finC, .5);
polys(ax, eyesW, [1 1 1], 1);
polys(ax, eyesB, [8 16 32]/255, 1);

% ---------- marching locust band (lower right) ----------
Lc = st.loc;
lx0 = W * .68;  lw = W - lx0;  ly0 = H * .6;  lh = H * .26;
dark = [40 24 6] / 255;
legs = {}; femur = {}; femA = []; tib = {}; abd = {}; abdC = []; abdA = [];
wings = {}; wingA = []; spots = {}; spotA = []; prono = {}; head = {}; headC = []; headA = [];
eyes = {}; eyeA = []; ant = {}; femC = []; legC = {};
for k = 1:numel(Lc.x)
    edge = min([1, Lc.x(k) / .12, (1.05 - Lc.x(k)) / .12]);
    if edge <= .05, continue; end
    al = edge * .9;
    x = lx0 + Lc.x(k) * lw;  y = ly0 + Lc.y(k) * lh;  hd = Lc.h(k);
    L = 7 * S * Lc.s(k) * 1.25;  stp = sin(t * 9 + Lc.x(k) * 40);
    body = hsl2rgb((44 + Lc.c(k) * 10) / 360, .78, .5 + Lc.c(k) * .08);
    pp = [.32 .6; .12 .45];
    for j = 1:2
        sw = (3 - 2*j) * stp * .12;
        for sd = [-1 1]
            legs{end+1} = place([L*pp(j,1), sd*L*.07; L*(pp(j,1) + .12 + sd*sw*-1), sd*L*pp(j,2)*.45; ...
                                 L*(pp(j,1) + .18 + sd*sw*-1), sd*L*pp(j,2)*.55], x, y, hd);   %#ok<AGROW>
            legC{end+1} = body;                                       %#ok<AGROW>
        end
    end
    kick = stp * .08;
    for sd = [-1 1]
        femur{end+1} = place(ell(-L*(.22 + kick), sd*L*.14, L*.32, L*.065, sd*-.28, 14), x, y, hd);  %#ok<AGROW>
        femC(end+1, :) = body;  femA(end+1, 1) = al;                  %#ok<AGROW>
        tib{end+1} = place([-L*(.5 + kick), sd*L*.22; -L*(.12 + kick), sd*L*.27], x, y, hd);      %#ok<AGROW>
    end
    abd{end+1} = place(ell(-L*.22, 0, L*.55, L*.1, 0, 16), x, y, hd);  abdC(end+1, :) = body;  abdA(end+1, 1) = al;  %#ok<AGROW>
    Wg = [L*.2 -L*.07; qbez([L*.2 -L*.07], [-L*.4 -L*.11], [-L*.85 -L*.015], 6); ...
          -L*.85 L*.015; qbez([-L*.85 L*.015], [-L*.4 L*.11], [L*.2 L*.07], 6)];
    wings{end+1} = place(Wg, x, y, hd);  wingA(end+1, 1) = .85 * al;  %#ok<AGROW>
    for p = [-.1 -.35 -.6]
        spots{end+1} = place(ell(L*p, 0, L*.028, L*.028, 0, 6), x, y, hd);  spotA(end+1, 1) = .7 * al;  %#ok<AGROW>
    end
    prono{end+1} = place(ell(L*.3, 0, L*.13, L*.1, 0, 12), x, y, hd);   %#ok<AGROW>
    head{end+1}  = place(ell(L*.48, 0, L*.09, L*.08, 0, 10), x, y, hd);  %#ok<AGROW>
    headC(end+1, :) = body;  headA(end+1, 1) = al;                      %#ok<AGROW>
    for sd = [-1 1]
        eyes{end+1} = place(ell(L*.5, sd*L*.06, L*.03, L*.03, 0, 6), x, y, hd);  eyeA(end+1, 1) = .9 * al;  %#ok<AGROW>
        ant{end+1}  = place(qbez([L*.55 sd*L*.03], [L*.7 sd*L*.1], [L*.78 sd*L*.2], 6), x, y, hd);  %#ok<AGROW>
    end
end
if ~isempty(abd)
    Lavg = 7 * S * 1.25;
    lines_(ax, legs, mean(cell2mat(legC'), 1), .9, max(.6, Lavg*.05) * pt);
    polys(ax, femur, femC, femA, dark, .9, max(.4, Lavg*.02) * pt);
    lines_(ax, tib, [120 60 20]/255, .9, max(.5, Lavg*.035) * pt);
    polys(ax, abd, abdC, abdA);
    polys(ax, wings, repmat([135 105 60]/255, numel(wings), 1), wingA);
    polys(ax, spots, repmat([40 22 5]/255, numel(spots), 1), spotA);
    polys(ax, prono, headC, headA, dark, .9, max(.4, Lavg*.02) * pt);
    polys(ax, head, headC, headA);
    polys(ax, eyes, repmat(dark, numel(eyes), 1), eyeA);
    lines_(ax, ant, [110 70 25]/255, .9, max(.4, Lavg*.02) * pt);
end

% ---------- text in the middle (optional) ----------
if ~isempty(txt)
    % darker band behind the text, the animals at the sides stay bright
    gx = [0 .18 .32 .5 .68 .82 1];  ga = [.05 .08 .78 .82 .78 .08 .05];
    xv = gx * W;
    V = [xv' zeros(7,1); xv' H*ones(7,1)];
    Fc = [(1:6)' (2:7)' (9:14)' (8:13)'];
    patch(ax, 'Vertices', V, 'Faces', Fc, 'FaceColor', [6 14 32]/255, 'EdgeColor', 'none', ...
          'FaceVertexAlphaData', [ga ga]', 'FaceAlpha', 'interp', 'AlphaDataMapping', 'none');
end

% ---------- solitary wave along the bottom ----------
y0 = H - 16 * S;  A = min(34 * S, H * .09);  wv = 46 * S;  span = W + 6 * wv;
xc = mod(t * W / 10, span) - 3 * wv;
if isfield(st, 'waveX'), xc = st.waveX * W; end            % fixed wave position (still picture)
xs = 0:4:W;
for k = 3:-1:0
    c0 = xc - k * 55 * S;
    ys = y0 - A * sech((xs - c0) / wv).^2;
    if k == 0
        ys = ys + 1.2 * sin(xs / 37 + t * 2);
        plot(ax, xs, ys, 'Color', [255 205 70]/255, 'LineWidth', 2.4 * S * pt);
    else
        a = .22 - k * .05;
        plot(ax, xs, ys, 'Color', [255 200 70]/255 * a + bgMid * (1 - a), 'LineWidth', 1.4 * S * pt);
    end
end


% ---------- the text itself ----------
if ~isempty(txt)
    f = @(n) getfieldor(txt, n);
    fs = H / 396;                                                     % font sizes follow the height
    yy = H * .30;
    if ~isempty(f('title'))
        text(ax, W/2, yy, f('title'), 'Color', 'w', 'FontName', 'Georgia', 'FontWeight', 'bold', ...
             'FontSize', 34 * fs * pt, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
        yy = yy + 62 * fs;
    end
    if ~isempty(f('line1'))
        text(ax, W/2, yy, f('line1'), 'Color', [255 200 97]/255, 'FontName', 'Segoe UI', 'FontWeight', 'bold', ...
             'FontSize', 17 * fs * pt, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
        yy = yy + 40 * fs;
    end
    if ~isempty(f('line2'))
        text(ax, W/2, yy, f('line2'), 'Color', [201 212 230]/255, 'FontName', 'Segoe UI', ...
             'FontSize', 15 * fs * pt, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
        yy = yy + 40 * fs;
    end
    if ~isempty(f('url'))
        text(ax, W/2, yy, f('url'), 'Color', [255 205 70]/255, 'FontName', 'Segoe UI', 'FontWeight', 'bold', ...
             'FontSize', 15 * fs * pt, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
    end
end
end

% =====================================================================
function v = getfieldor(s, n)
if isstruct(s) && isfield(s, n), v = s.(n); else, v = ''; end
end

function P = place(P, x, y, hd)
% rotate local shape (heading +x) by hd and move it to (x, y); y points down
c = cos(hd); s = sin(hd);
P = [P(:,1)*c - P(:,2)*s + x, P(:,1)*s + P(:,2)*c + y];
end

function P = ell(cx, cy, a, b, rot, n)
q = linspace(0, 2*pi, n + 1)';  q(end) = [];
E = [a*cos(q) b*sin(q)];
c = cos(rot); s = sin(rot);
P = [E(:,1)*c - E(:,2)*s + cx, E(:,1)*s + E(:,2)*c + cy];
end

function P = qbez(p0, p1, p2, n)
% points of a quadratic Bezier curve (without the start point)
u = linspace(0, 1, n + 1)';  u(1) = [];
P = (1-u).^2 .* p0 + 2*(1-u).*u .* p1 + u.^2 .* p2;
end

function [V, F] = discMesh(cx, cy, r)
[T, Rr] = meshgrid(linspace(0, 2*pi, 61), linspace(0, r, 13));
V = [cx + Rr(:).*cos(T(:)), cy + Rr(:).*sin(T(:))];
[ni, nj] = size(T);  F = zeros(2*(ni-1)*(nj-1), 3);  k = 0;
for j = 1:nj-1
    for i = 1:ni-1
        a = sub2ind([ni nj], i, j);  b = sub2ind([ni nj], i+1, j);
        c = sub2ind([ni nj], i+1, j+1);  d = sub2ind([ni nj], i, j+1);
        k = k + 1; F(k,:) = [a b c];  k = k + 1; F(k,:) = [a c d];
    end
end
end

function polys(ax, P, C, A, edgeC, edgeA, lw)
% many filled polygons in one patch: P cell of [x y] lists; C one colour,
% one colour per polygon (n x 3), or a cell of per-point colours; A one
% alpha or one per polygon
if isempty(P), return; end
n = numel(P);  m = cellfun(@(p) size(p, 1), P);
V = vertcat(P{:});  F = nan(n, max(m));  o = 0;
for k = 1:n, F(k, 1:m(k)) = o + (1:m(k));  o = o + m(k); end
args = {'Vertices', V, 'Faces', F};
if iscell(C)
    args = [args, {'FaceVertexCData', vertcat(C{:}), 'FaceColor', 'interp'}];
elseif size(C, 1) == 1
    args = [args, {'FaceColor', C}];
else
    args = [args, {'FaceVertexCData', C, 'FaceColor', 'flat'}];
end
if numel(A) == 1
    args = [args, {'FaceAlpha', A}];
else
    args = [args, {'FaceVertexAlphaData', A(:), 'FaceAlpha', 'flat', 'AlphaDataMapping', 'none'}];
end
if nargin >= 5
    args = [args, {'EdgeColor', edgeC, 'EdgeAlpha', edgeA, 'LineWidth', lw, 'LineJoin', 'round'}];
else
    args = [args, {'EdgeColor', 'none'}];
end
patch(ax, args{:});
end

function lines_(ax, P, col, a, lw)
% many polylines as one line object (NaN between them)
if isempty(P), return; end
Q = cellfun(@(p) [p; nan nan], P, 'UniformOutput', false);
Q = vertcat(Q{:});
line(ax, Q(:,1), Q(:,2), 'Color', [col a], 'LineWidth', lw);
end

function rgb = hsl2rgb(h, s, l)
q = l < .5;  q = q * (l * (1 + s)) + ~q * (l + s - l * s);  p = 2 * l - q;
rgb = [hue(p, q, h + 1/3), hue(p, q, h), hue(p, q, h - 1/3)];
end

function v = hue(p, q, t)
t = mod(t, 1);
if t < 1/6, v = p + (q - p) * 6 * t;
elseif t < 1/2, v = q;
elseif t < 2/3, v = p + (q - p) * (2/3 - t) * 6;
else, v = p;
end
end
