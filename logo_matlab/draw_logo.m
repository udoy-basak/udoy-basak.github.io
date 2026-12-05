function draw_logo(ax, ptPerUnit, style)
%DRAW_LOGO  Draw the lab logo into axes AX, centred at (0,0), radius 48.
%   Coordinates follow SVG: a 100 x 100 box centred at (0,0) with y
%   pointing down, so AX must have YDir 'reverse'. PTPERUNIT converts one
%   drawing unit to points (used for line widths).
%
%   STYLE (optional):
%     'color'  (default) green disc, orange leader, white followers
%     'white'  green disc, everything white (one colour on green)
%     'black'  black disc, everything white (for stamps / printing)
%     'lines'  no disc, everything black (black on white)
%     'icon'   small icon: leader and 3 followers, thicker lines
%
%   Same design as assets/img/logo.svg and assets/img/favicon.svg.
%   Used by make_logo.m and make_letterhead_logo.m.

if nargin < 3 || isempty(style), style = 'color'; end

%% ---------------- parameters ----------------
heading = -12;             % common heading of the group, degrees (negative = up)
% followers in the group frame: [forward, sideways], leader at (0,0)
followers = [ -21.4  18.0
              -21.4 -18.0
              -40.0   0.0
              -12.3  33.8
              -12.3 -33.8 ];
green  = [28 90 65] / 255;      % #1c5a41
orange = [245 165 36] / 255;    % #f5a524
white  = [1 1 1];
black  = [17 17 17] / 255;

% defaults ('color')
S = struct('bg', green, 'ring', true, 'line', orange, 'lineAlpha', 0.9, ...
           'follow', white, 'leader', orange, 'idx', 1:5, ...
           'offset', [17 -3], 'spreadF', 1.25, 'spreadS', 1.05, ...
           'fs', 1.35, 'ls', 1.7, 'wA', 8.4, 'wMin', 2.2, 'wF', 1.0, 'gap', 1.8);
switch lower(style)
    case 'white', S.line = white; S.lineAlpha = 0.75; S.leader = white;
    case 'black', S.bg = black;  S.line = white; S.lineAlpha = 1; S.leader = white;
    case 'lines', S.bg = [];     S.ring = false; S.line = black; S.lineAlpha = 1; ...
                  S.follow = black; S.leader = black;
    case 'icon',  S.ring = false; S.idx = 1:3; S.offset = [21 -4]; S.spreadF = 1.35; S.spreadS = 1.2; ...
                  S.fs = 1.8; S.ls = 2.2; S.wA = 10.5; S.wMin = 4.5; S.wF = 1.8; S.lineAlpha = 1; S.gap = 2.6;
end

%% ---------------- geometry ----------------
R  = [cosd(heading) -sind(heading); sind(heading) cosd(heading)];
L  = S.offset;
F  = (R * (followers .* [S.spreadF S.spreadS])')' + L;
arrow = [6 0; -4.2 3.8; -1.8 0; -4.2 -3.8];
pt = ptPerUnit;

% 1) background disc (solid colour)
th = linspace(0, 2*pi, 361);
if ~isempty(S.bg)
    patch(ax, 48*cos(th), 48*sin(th), S.bg, 'EdgeColor', 'none');
end
% 2) thin inner ring
if S.ring
    plot(ax, 43*cos(th), 43*sin(th), 'Color', [white 0.25], 'LineWidth', 1.2*pt);
end

% 3) tapered interaction lines: wide at the leader, thin at the follower;
%    a closer follower (stronger interaction) gets a wider line;
%    a clear gap at both ends, measured from the edge of each arrow
for k = S.idx
    d  = norm(F(k,:) - L);  u = (F(k,:) - L) / d;  n = [-u(2) u(1)];
    w0 = max(S.wMin, S.wA - 0.14*d);  w1 = S.wF;
    gL = reach(arrow, S.ls, heading,  u) + S.gap + w0/4;
    gF = reach(arrow, S.fs, heading, -u) + S.gap;
    s  = L + gL*u;  e = F(k,:) - gF*u;
    P  = [s + w0/2*n; e + w1/2*n; e - w1/2*n; s - w0/2*n];
    patch(ax, P(:,1), P(:,2), S.line, 'FaceAlpha', S.lineAlpha, 'EdgeColor', 'none');
end

% 4) followers, all with the common heading
for k = S.idx
    P = placeArrow(arrow, S.fs, heading, F(k,:));
    patch(ax, P(:,1), P(:,2), S.follow, 'EdgeColor', 'none');
end

% 5) leader
P = placeArrow(arrow, S.ls, heading, L);
patch(ax, P(:,1), P(:,2), S.leader, 'EdgeColor', 'none');
end

% ===================================================================
function P = placeArrow(shape, s, headingDeg, pos)
R = [cosd(headingDeg) -sind(headingDeg); sind(headingDeg) cosd(headingDeg)];
P = (R * (s*shape)')' + pos;
end

function r = reach(shape, s, headingDeg, u)
% how far the arrow reaches from its centre in world direction u
R = [cosd(headingDeg) -sind(headingDeg); sind(headingDeg) cosd(headingDeg)];
v = (R' * u(:))';                     % direction in the arrow's own frame
r = max(0, max(shape * v')) * s;
end
