% brachistochrone_cycloid_wheel.m
% ব্র্যাকিস্টোক্রোন, পর্ব ১: চাকা গড়িয়ে সাইক্লয়েড আঁকা
% Brachistochrone, part 1: a wheel rolls along the ground and a red dot on
% its rim traces a cycloid:  x = r(t - sin t),  y = r(1 - cos t).
% Turned upside down, this curve is the fastest slide from A to B.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-1.html
% Run in MATLAB: just press Run.

clear; close all;

r     = 1;                         % wheel radius
turns = 2;                         % how many full turns to roll
t     = linspace(0, 2*pi*turns, 240);
phi   = linspace(0, 2*pi, 100);    % for drawing the wheel

fig = figure('Color', 'w', 'Name', 'Rolling wheel traces a cycloid');
ax = axes(fig); hold(ax, 'on'); axis(ax, 'equal');
xlim(ax, [-1.5, 2*pi*turns + 1.5]); ylim(ax, [-0.3, 2.6]);
plot(ax, xlim(ax), [0 0], 'k-', 'LineWidth', 2);            % the ground
trace = plot(ax, nan, nan, '-', 'Color', [0.89 0.25 0.12], 'LineWidth', 3);
wheel = plot(ax, nan, nan, 'k-', 'LineWidth', 1.5);
spoke = plot(ax, nan, nan, 'k-', 'LineWidth', 1);
hub   = plot(ax, nan, nan, 'k.', 'MarkerSize', 14);
dot   = plot(ax, nan, nan, 'o', 'MarkerSize', 10, ...
    'MarkerFaceColor', [0.89 0.25 0.12], 'MarkerEdgeColor', 'w');
title(ax, 'A point on a rolling wheel traces a cycloid');

for k = 1:numel(t)
    a  = t(k);
    cx = r*a; cy = r;                          % centre moves forward by r*a
    px = r*(a - sin(a)); py = r*(1 - cos(a));  % the dot on the rim
    set(trace, 'XData', r*(t(1:k) - sin(t(1:k))), 'YData', r*(1 - cos(t(1:k))));
    set(wheel, 'XData', cx + r*cos(phi), 'YData', cy + r*sin(phi));
    set(spoke, 'XData', [cx px], 'YData', [cy py]);
    set(hub,   'XData', cx, 'YData', cy);
    set(dot,   'XData', px, 'YData', py);
    drawnow;
    pause(0.02);
end

% the brachistochrone is this curve turned upside down
figure('Color', 'w', 'Name', 'Upside-down cycloid');
tt = linspace(0, pi, 200);
plot(r*(tt - sin(tt)), -r*(1 - cos(tt)), '-', 'Color', [0.89 0.25 0.12], 'LineWidth', 3);
axis equal; grid on;
title('Turned upside down: the fastest slide (brachistochrone)');
