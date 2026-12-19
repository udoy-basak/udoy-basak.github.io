% brachistochrone_race.m
% ব্র্যাকিস্টোক্রোন, পর্ব ১: সরলরেখা, বৃত্তের চাপ আর সাইক্লয়েডের মধ্যে বলের দৌড়
% Brachistochrone, part 1: a race between a straight line, a circular arc
% and a cycloid from A to B. No friction; the ball starts from rest at A.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-1.html
% Run in MATLAB: just press Run. Change X (how far B is to the side) below.

clear; close all;

g    = 9.81;   % gravity (m/s^2)
X    = 1.6;    % horizontal distance from A to B (m)  <-- try 0.6 ... 3
Y    = 1.0;    % vertical drop from A to B (m)
N    = 1500;   % points on each path
SLOW = 5;      % show the race 5 times slower than real time
showWheel = true;   % draw the wheel that traces the cycloid

% ---------- the three paths (y is measured downwards) ----------
u = linspace(0, 1, N+1)';

% 1) straight line
line = [X*u, Y*u];

% 2) circular arc through A and B, centre on the line through A
c   = (X^2 + Y^2) / (2*X);
phB = atan2(Y, c - X);
ph  = phB * u;
arc = [c - c*cos(ph), c*sin(ph)];

% 3) cycloid through A and B: x = r(t - sin t), y = r(1 - cos t)
f   = @(t) (t - sin(t)) ./ (1 - cos(t)) - X/Y;
thB = fzero(f, [1e-6, 2*pi - 1e-6]);
r   = Y / (1 - cos(thB));
th  = thB * u;
cyc = [r*(th - sin(th)), r*(1 - cos(th))];

paths  = {line, arc, cyc};
names  = {'Straight line', 'Circular arc', 'Cycloid'};
colors = [0.45 0.45 0.50; 0.14 0.31 0.78; 0.89 0.25 0.12];

% ---------- travel time along each path ----------
% speed at depth y: v = sqrt(2 g y). On a short straight piece the
% acceleration is constant, so the time is 2*ds/(v1 + v2) exactly.
T = cell(1,3); Ttot = zeros(1,3); L = zeros(1,3);
for k = 1:3
    P  = paths{k};
    ds = hypot(diff(P(:,1)), diff(P(:,2)));
    v  = sqrt(2*g*P(:,2));
    dt = 2*ds ./ (v(1:end-1) + v(2:end));
    T{k}    = [0; cumsum(dt)];
    Ttot(k) = T{k}(end);
    L(k)    = sum(ds);
end
fprintf('Exact cycloid time   : %.4f s\n', thB*sqrt(r/g));
for k = 1:3
    fprintf('%-14s length %.3f m, time %.4f s\n', names{k}, L(k), Ttot(k));
end

% ---------- draw ----------
fig = figure('Color', 'w', 'Name', 'Brachistochrone race');
ax = axes(fig); hold(ax, 'on'); axis(ax, 'equal'); set(ax, 'YDir', 'reverse');
for k = 1:3
    plot(ax, paths{k}(:,1), paths{k}(:,2), 'Color', colors(k,:), 'LineWidth', 2.5);
end
yline(ax, 0, ':', 'Color', [0.7 0.7 0.7]);
plot(ax, [0 X], [0 Y], 'k.', 'MarkerSize', 22);
text(ax, -0.05, -0.05, 'A', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
text(ax, X + 0.05, Y, 'B', 'FontSize', 14, 'FontWeight', 'bold');
ymax = max(cellfun(@(P) max(P(:,2)), paths));
xlim(ax, [-0.25, X + 0.25]); ylim(ax, [-0.25, ymax + 0.15]);
xlabel(ax, 'x (m)'); ylabel(ax, 'depth y (m)');

balls = gobjects(1,3);
for k = 1:3
    balls(k) = plot(ax, 0, 0, 'o', 'MarkerSize', 12, ...
        'MarkerFaceColor', colors(k,:), 'MarkerEdgeColor', 'w');
end
wheel = plot(ax, nan, nan, '-', 'Color', [colors(3,:) 0.5], 'LineWidth', 1.2);
spoke = plot(ax, nan, nan, '-', 'Color', [colors(3,:) 0.5], 'LineWidth', 1.2);
legend(ax, names, 'Location', 'southwest', 'AutoUpdate', 'off');
ttl = title(ax, '');

% ---------- animate ----------
phi = linspace(0, 2*pi, 100);
tic;
while true
    t = toc / SLOW;
    for k = 1:3
        tk = min(t, Ttot(k));
        xk = interp1(T{k}, paths{k}(:,1), tk);
        yk = interp1(T{k}, paths{k}(:,2), tk);
        set(balls(k), 'XData', xk, 'YData', yk);
    end
    if showWheel
        a  = interp1(T{3}, th, min(t, Ttot(3)));   % wheel angle
        cx = r*a; cy = r;                          % wheel centre
        bx = r*(a - sin(a)); by = r*(1 - cos(a));  % tracing point
        set(wheel, 'XData', cx + r*cos(phi), 'YData', cy + r*sin(phi));
        set(spoke, 'XData', [cx bx], 'YData', [cy by]);
    end
    ttl.String = sprintf('t = %.2f s   (line %.2f s, arc %.2f s, cycloid %.2f s)', ...
        min(t, max(Ttot)), Ttot(1), Ttot(2), Ttot(3));
    drawnow;
    if t >= max(Ttot), break; end
end
[~, w] = min(Ttot);
fprintf('Winner: %s\n', names{w});
