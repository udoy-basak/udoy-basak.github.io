% brachistochrone_wiggle.m
% ব্র্যাকিস্টোক্রোন, পর্ব ৩: একটু নাড়িয়ে দেখো
% Brachistochrone, part 3: Jakob Bernoulli's idea. Push the cycloid up or
% down a little, y -> y + e*sin(pi*x/X), and see how the sliding time
% changes. The time is smallest at e = 0 and the curve is flat there,
% just like the bottom of f(x) = x^2 - 4x + 5 at x = 2.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-3.html
% Run in MATLAB: just press Run.

clear; close all;

g = 9.81; X = 1.2; Y = 1.0;
thB = fzero(@(t) (t - sin(t))./(1 - cos(t)) - X/Y, [1e-6, 2*pi - 1e-6]);
r   = Y/(1 - cos(thB)); th = linspace(0, thB, 600)';
x   = r*(th - sin(th)); y = r*(1 - cos(th));
Tc  = thB*sqrt(r/g);

epsList = linspace(-0.2, 0.2, 81);
T = arrayfun(@(e) slideTime([x, y + e*sin(pi*x/X)], g), epsList);
fprintf('Cycloid time: %.4f s, smallest time found at e = %.3f\n', ...
    Tc, epsList(T == min(T)));

fig = figure('Color', 'w', 'Name', 'Wiggle the cycloid');
ax1 = subplot(1, 2, 1); hold(ax1, 'on'); axis(ax1, 'equal'); set(ax1, 'YDir', 'reverse');
plot(ax1, x, y, 'k--', 'LineWidth', 2);
wig = plot(ax1, x, y, '-', 'Color', [0.89 0.25 0.12], 'LineWidth', 3);
plot(ax1, [0 X], [0 Y], 'k.', 'MarkerSize', 22);
xlim(ax1, [-0.05 X + 0.05]); ylim(ax1, [-0.05 1.3]);
title(ax1, 'Black: cycloid, red: wiggled');

ax2 = subplot(1, 2, 2); hold(ax2, 'on');
plot(ax2, epsList, T, '-', 'Color', [0.14 0.31 0.78], 'LineWidth', 2.5);
plot(ax2, 0, Tc, 'ko', 'MarkerFaceColor', 'k');
mark = plot(ax2, 0, Tc, 'o', 'MarkerSize', 10, 'MarkerFaceColor', [0.89 0.25 0.12], ...
    'MarkerEdgeColor', 'w');
xlabel(ax2, 'how much we wiggle, e (m)'); ylabel(ax2, 'sliding time (s)');
title(ax2, 'Any wiggle makes it slower');

% animate: wiggle back and forth
for e = [linspace(0, 0.2, 30), linspace(0.2, -0.2, 60), linspace(-0.2, 0, 30)]
    set(wig, 'YData', y + e*sin(pi*x/X));
    set(mark, 'XData', e, 'YData', slideTime([x, y + e*sin(pi*x/X)], g));
    drawnow; pause(0.03);
end

function T = slideTime(P, g)
% sliding time from rest along polyline P (y down); Inf if it rises above A
if any(P(2:end,2) < 0), T = Inf; return; end
ds = hypot(diff(P(:,1)), diff(P(:,2)));
v  = sqrt(2*g*P(:,2));
T  = sum(2*ds ./ (v(1:end-1) + v(2:end)));
end
