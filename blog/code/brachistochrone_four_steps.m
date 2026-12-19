% brachistochrone_four_steps.m
% ব্র্যাকিস্টোক্রোন, পর্ব ২: বার্নুলির কৌশল, চার ধাপে
% Brachistochrone, part 2: Johann Bernoulli's light trick in four steps.
%   Step 1  Cut the space between A and B into horizontal layers.
%   Step 2  Lower layers are faster (the ball speeds up as it falls).
%   Step 3  At a boundary the path bends like light: from a slow layer
%           into a fast layer it tilts more.
%   Step 4  More and thinner layers: the bent path becomes the cycloid.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-2.html
% Run in MATLAB: just press Run. Press any key in the figure for the next step.

clear; close all;

g = 9.81; X = 1.2; Y = 1.0;
blue = [0.14 0.31 0.78]; red = [0.89 0.25 0.12];

fig = figure('Color', 'w', 'Name', 'Bernoulli''s light trick');
ax = axes(fig);

% ---------- Step 1: layers ----------
n = 6; h = Y/n;
setupAxes(ax, X, Y);
title(ax, 'Step 1: cut the space into horizontal layers');
for k = 1:n
    patch(ax, [-0.1 X+0.25 X+0.25 -0.1], [(k-1)*h (k-1)*h k*h k*h], blue, ...
        'FaceAlpha', 0.05 + 0.25*(k-0.5)/n, 'EdgeColor', blue, 'EdgeAlpha', 0.3);
    drawnow; pause(0.3);
end
markAB(ax, X, Y);
nextStep(fig);

% ---------- Step 2: faster lower down ----------
title(ax, 'Step 2: lower layers are faster, v = sqrt(2 g y)');
v = sqrt(2*g*h*((1:n)' - 0.5));
for s = linspace(0.1, 1, 15)
    delete(findobj(ax, 'Tag', 'arrow'));
    for k = 1:n
        len = 0.9 * X * (v(k)/v(end)) * s;
        quiver(ax, 0, (k-0.5)*h, len, 0, 0, 'Color', red, 'LineWidth', 2.5, ...
            'MaxHeadSize', 0.4, 'Tag', 'arrow');
    end
    drawnow; pause(0.05);
end
nextStep(fig);

% ---------- Step 3: bending at one boundary ----------
cla(ax); hold(ax, 'on'); axis(ax, 'equal'); set(ax, 'YDir', 'reverse');
xlim(ax, [0 1.6]); ylim(ax, [0 1]); axis(ax, 'off');
title(ax, 'Step 3: from slow into fast, the path tilts more (Snell''s law)');
patch(ax, [0 1.6 1.6 0], [0 0 0.5 0.5], blue, 'FaceAlpha', 0.07, 'EdgeColor', 'none');
patch(ax, [0 1.6 1.6 0], [0.5 0.5 1 1], blue, 'FaceAlpha', 0.30, 'EdgeColor', 'none');
text(ax, 0.03, 0.06, 'slow layer'); text(ax, 0.03, 0.95, 'fast layer');
plot(ax, [0.6 0.6], [0.02 0.98], 'k--');                 % the normal (vertical)
a1 = atan(0.25/0.45);                                    % angle in slow layer
a2 = asin(min(0.97, sin(a1) * 1.9));                     % Snell: speed ratio 1.9
P  = [0.6 - 0.45*tan(a1), 0.05; 0.6, 0.5; 0.6 + 0.45*tan(a2), 0.95];
for s = linspace(0, 1, 40)
    delete(findobj(ax, 'Tag', 'ray'));
    d  = s * (hypot(P(2,1)-P(1,1), P(2,2)-P(1,2)) + hypot(P(3,1)-P(2,1), P(3,2)-P(2,2)));
    Q  = walk(P, d);
    plot(ax, Q(:,1), Q(:,2), '-', 'Color', red, 'LineWidth', 3, 'Tag', 'ray');
    plot(ax, Q(end,1), Q(end,2), 'o', 'MarkerSize', 12, 'MarkerFaceColor', red, ...
        'MarkerEdgeColor', 'w', 'Tag', 'ray');
    drawnow; pause(0.04);
end
text(ax, 0.42, 0.36, 'less tilt'); text(ax, 0.66, 0.66, 'more tilt');
nextStep(fig);

% ---------- Step 4: more layers -> cycloid ----------
thB = fzero(@(t) (t - sin(t))./(1 - cos(t)) - X/Y, [1e-6, 2*pi - 1e-6]);
r   = Y/(1 - cos(thB)); th = linspace(0, thB, 400);
for n = round(2 * 30.^linspace(0, 1, 25))
    cla(ax); setupAxes(ax, X, Y); h = Y/n;
    for k = 1:n
        patch(ax, [-0.1 X+0.25 X+0.25 -0.1], [(k-1)*h (k-1)*h k*h k*h], blue, ...
            'FaceAlpha', 0.05 + 0.25*(k-0.5)/n, 'EdgeColor', 'none');
    end
    Pr = lightRay(n, X, Y, g);
    plot(ax, Pr(:,1), Pr(:,2), '-', 'Color', red, 'LineWidth', 3);
    markAB(ax, X, Y);
    title(ax, sprintf('Step 4: %d layers - the path becomes the cycloid', n));
    drawnow; pause(0.15);
end
plot(ax, r*(th - sin(th)), r*(1 - cos(th)), 'k--', 'LineWidth', 1.5);
legend(ax, findobj(ax, 'Type', 'line', 'LineStyle', '--'), 'cycloid', 'Location', 'southwest');

% ---------- helper functions ----------
function setupAxes(ax, X, Y)
cla(ax); hold(ax, 'on'); axis(ax, 'equal'); set(ax, 'YDir', 'reverse');
xlim(ax, [-0.1, X + 0.25]); ylim(ax, [-0.08, Y + 0.08]); axis(ax, 'off');
end

function markAB(ax, X, Y)
plot(ax, [0 X], [0 Y], 'k.', 'MarkerSize', 22);
text(ax, -0.03, -0.03, 'A', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
text(ax, X + 0.03, Y, 'B', 'FontSize', 14, 'FontWeight', 'bold');
end

function nextStep(fig)
% wait for a key press (skipped when there is no screen, e.g. in batch mode)
if usejava('desktop') && strcmp(get(fig, 'Visible'), 'on')
    disp('Press any key in the figure for the next step...');
    waitforbuttonpress;
else
    pause(1);
end
end

function Q = walk(P, d)
% the part of polyline P from its start up to distance d along it
Q = P(1,:);
for i = 2:size(P,1)
    seg = hypot(P(i,1)-P(i-1,1), P(i,2)-P(i-1,2));
    if d <= seg
        Q(end+1,:) = P(i-1,:) + (P(i,:) - P(i-1,:)) * (d/seg); %#ok<AGROW>
        return
    end
    d = d - seg; Q(end+1,:) = P(i,:); %#ok<AGROW>
end
end

function P = lightRay(n, X, Y, g)
% light ray through n layers from A to B (see brachistochrone_light_layers.m)
h = Y / n;
v = sqrt(2*g*h*((1:n)' - 0.5));
spanX = @(C) sum(h * (v/C) ./ sqrt(1 - (v/C).^2));
logC = fzero(@(s) spanX(exp(s)) - X, [log(v(end)*(1 + 1e-9)), log(v(end)*1e6)]);
q = v / exp(logC);
P = [0 0; cumsum(h * q ./ sqrt(1 - q.^2)), h*(1:n)'];
end
