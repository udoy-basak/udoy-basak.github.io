function make_logo(outFile, sizePx)
%MAKE_LOGO  Draw the lab logo: a leader (orange) and followers (white)
%   moving together, linked by interaction lines whose width falls with
%   distance (closer follower = stronger interaction = wider line).
%
%   make_logo                    -> saves logo.png (1200 x 1200 px) here
%   make_logo('mylogo.png', 600) -> custom file name and size
%
%   Uses the same geometry and colours as assets/img/logo.svg on the
%   website. All coordinates are in a 100 x 100 box centred at (0,0),
%   with y pointing down (as in SVG).
%
%   Mathematical Biology & Complex Systems Lab (Basak Lab)

if nargin < 1 || isempty(outFile), outFile = fullfile(fileparts(mfilename('fullpath')), 'logo.png'); end
if nargin < 2 || isempty(sizePx), sizePx = 1200; end

%% ---------------- parameters (edit here) ----------------
heading  = -12;            % common heading of the group, degrees (SVG: negative = up)
offset   = [12, -3];       % position of the leader
% followers in the group frame: [forward, sideways], leader at (0,0)
followers = [ -21.4  18.0
              -21.4 -18.0
              -40.0   0.0
              -12.3  33.8
              -12.3 -33.8 ];
followerScale = 1.2;
leaderScale   = 1.6;

% colours (forest green background, orange leader)
bgStops   = [0 0.6 1];
bgColors  = hex2rgb({'#2f8060', '#1c5a41', '#0e3526'});
leaderC1  = hex2rgb('#ffc061');     % leader gradient, light corner
leaderC2  = hex2rgb('#ec8a1f');     % leader gradient, dark corner
lineColor = hex2rgb('#ffb547');     % interaction lines and glow
white     = [1 1 1];

%% ---------------- geometry ----------------
R  = [cosd(heading) -sind(heading); sind(heading) cosd(heading)];
toWorld = @(p) (R * p')' + offset;            % rotate then shift
L  = toWorld([0 0]);                           % leader position
F  = toWorld(followers);                       % follower positions
arrow = [6 0; -4.2 3.8; -1.8 0; -4.2 -3.8];    % arrow shape, pointing along +x

%% ---------------- figure ----------------
fig = figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 600 600], ...
             'Visible', 'off', 'InvertHardcopy', 'off');
ax = axes(fig, 'Position', [0 0 1 1]);
hold(ax, 'on'); axis(ax, 'equal'); axis(ax, 'off');
set(ax, 'YDir', 'reverse', 'XLim', [-50 50], 'YLim', [-50 50]);
pt = 600 / 100 * 0.75;                         % SVG units -> points (line widths)

% 1) background disc with radial gradient (centre at 35% / 30% of the disc box)
gc = [-48 + 0.35*96, -48 + 0.30*96];  gr = 0.8*96;
[V, Fc] = discMesh([0 0], 48, 180, 60);
t = min(1, hypot(V(:,1)-gc(1), V(:,2)-gc(2)) / gr);
C = interp1(bgStops, bgColors, t);
patch(ax, 'Vertices', V, 'Faces', Fc, 'FaceVertexCData', C, ...
      'FaceColor', 'interp', 'EdgeColor', 'none');

% 2) thin inner ring
th = linspace(0, 2*pi, 361);
plot(ax, 43.5*cos(th), 43.5*sin(th), 'Color', [white 0.16], 'LineWidth', 1*pt);

% 3) soft glow behind the leader
[V, Fc] = discMesh(L, 17, 120, 30);
a = 0.55 * (1 - hypot(V(:,1)-L(1), V(:,2)-L(2)) / 17);
patch(ax, 'Vertices', V, 'Faces', Fc, 'FaceColor', lineColor, 'EdgeColor', 'none', ...
      'FaceVertexAlphaData', max(a, 0), 'FaceAlpha', 'interp', 'AlphaDataMapping', 'none');

% 4) tapered interaction lines: wide at the leader, thin at the follower,
%    width falls with distance, gap at both ends
for k = 1:size(F, 1)
    d  = norm(F(k,:) - L);  u = (F(k,:) - L) / d;  n = [-u(2) u(1)];
    w0 = max(1.6, 7.2 - 0.14*d);  w1 = 0.7;
    s  = L + 12*u;  e = F(k,:) - 6.5*u;
    P  = [s + w0/2*n; e + w1/2*n; e - w1/2*n; s - w0/2*n];
    patch(ax, P(:,1), P(:,2), lineColor, 'FaceAlpha', 0.92, ...
          'EdgeColor', lineColor, 'EdgeAlpha', 0.92, 'LineWidth', 0.6*pt, 'LineJoin', 'round');
end

% 5) followers (white arrows, all with the common heading)
for k = 1:size(F, 1)
    P = placeArrow(arrow, followerScale, heading, F(k,:));
    patch(ax, P(:,1), P(:,2), white, 'EdgeColor', white, 'LineWidth', 0.7*pt, 'LineJoin', 'round');
end

% 6) leader (orange gradient from top-left to bottom-right of its box)
P = placeArrow(arrow, leaderScale, heading, L);
q = (P(:,1) - min(P(:,1))) / range(P(:,1)) + (P(:,2) - min(P(:,2))) / range(P(:,2));
C = leaderC1 + (q/2) .* (leaderC2 - leaderC1);
patch(ax, 'Vertices', P, 'Faces', [1 2 3 4], 'FaceVertexCData', C, 'FaceColor', 'interp', ...
      'EdgeColor', leaderC1, 'LineWidth', 0.5*pt, 'LineJoin', 'round');

%% ---------------- save ----------------
exportgraphics(ax, outFile, 'Resolution', round(sizePx / (600/get(0, 'ScreenPixelsPerInch'))), ...
               'BackgroundColor', 'none');
close(fig);
fprintf('Saved %s\n', outFile);
end

% ===================================================================
function P = placeArrow(shape, s, headingDeg, pos)
R = [cosd(headingDeg) -sind(headingDeg); sind(headingDeg) cosd(headingDeg)];
P = (R * (s*shape)')' + pos;
end

function [V, F] = discMesh(c, r, nTheta, nR)
% triangulated disc so colours / transparency can vary across it
[T, Rr] = meshgrid(linspace(0, 2*pi, nTheta+1), linspace(0, r, nR+1));
X = c(1) + Rr.*cos(T);  Y = c(2) + Rr.*sin(T);
V = [X(:) Y(:)];
[ni, nj] = size(X);  F = zeros(2*(ni-1)*(nj-1), 3);  k = 0;
for j = 1:nj-1
    for i = 1:ni-1
        a = sub2ind([ni nj], i, j);   b = sub2ind([ni nj], i+1, j);
        c2 = sub2ind([ni nj], i+1, j+1); d = sub2ind([ni nj], i, j+1);
        k = k + 1; F(k,:) = [a b c2];
        k = k + 1; F(k,:) = [a c2 d];
    end
end
end

function rgb = hex2rgb(h)
if iscell(h), rgb = cell2mat(cellfun(@hex2rgb, h(:), 'UniformOutput', false)); return; end
h = char(h); h(h == '#') = [];
rgb = [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))] / 255;
end
