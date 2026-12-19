% brachistochrone_tautochrone.m
% ব্র্যাকিস্টোক্রোন, পর্ব ৩: টটোক্রোন, সবাই একসঙ্গে
% Brachistochrone, part 3: the tautochrone. In a bowl shaped like an
% upside-down cycloid, balls released from rest at different heights all
% reach the bottom at the same time, pi*sqrt(r/g), found by Christiaan
% Huygens in 1659.
% Along the bowl, the distance s from the bottom moves like a spring:
% s(t) = s0*cos(w*t) with w = sqrt(g/(4r)), whatever the starting s0.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-3.html
% Run in MATLAB: just press Run.

clear; close all;

g  = 9.81;
r  = 1;                       % size of the cycloid bowl (m)
s0 = [3.7 2.4 1.1] * r;       % starting distances from the bottom (max 4r)
w  = sqrt(g/(4*r));
Tbottom = pi*sqrt(r/g);
fprintf('Time to the bottom from ANY height: %.4f s\n', Tbottom);

% check with a direct simulation (no formula), for each ball
for k = 1:numel(s0)
    th0 = 2*acos(s0(k)/(4*r));                 % starting angle on the bowl
    % energy: speed at angle th is sqrt(2 g (y(th) - y(th0))), y = r(1 - cos th)
    th  = linspace(th0, pi, 20001);
    x   = r*(th - sin(th)); y = r*(1 - cos(th));
    ds  = hypot(diff(x), diff(y));
    v   = sqrt(max(0, 2*g*(y - y(1))));
    T   = sum(2*ds ./ (v(1:end-1) + v(2:end)));
    fprintf('Ball %d, released %.2f m above the bottom: %.4f s\n', k, 2*r - y(1), T);
end

% ---------- animate ----------
colors = [0.89 0.25 0.12; 0.14 0.31 0.78; 0.45 0.45 0.50];
onBowl = @(s) deal(r*(2*acos(s/(4*r)) - sin(2*acos(s/(4*r)))), r*(1 - cos(2*acos(s/(4*r)))));
fig = figure('Color', 'w', 'Name', 'Tautochrone');
ax = axes(fig); hold(ax, 'on'); axis(ax, 'equal'); set(ax, 'YDir', 'reverse');
tb = linspace(0, 2*pi, 300);
plot(ax, r*(tb - sin(tb)), r*(1 - cos(tb)), 'k-', 'LineWidth', 2.5);
xline(ax, pi*r, ':');
balls = gobjects(1, numel(s0));
for k = 1:numel(s0)
    [bx, by] = onBowl(s0(k));
    plot(ax, bx, by, 'o', 'Color', colors(k,:));
    balls(k) = plot(ax, bx, by, 'o', 'MarkerSize', 14, 'MarkerFaceColor', colors(k,:), ...
        'MarkerEdgeColor', 'w');
end
ttl = title(ax, '');
for t = linspace(0, 2*Tbottom, 160)
    for k = 1:numel(s0)
        [bx, by] = onBowl(s0(k)*cos(w*t));
        set(balls(k), 'XData', bx, 'YData', by);
    end
    if t < Tbottom
        ttl.String = sprintf('t = %.3f s', t);
    else
        ttl.String = sprintf('All three reached the bottom together at t = %.3f s', Tbottom);
    end
    drawnow; pause(0.02);
end
