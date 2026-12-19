% brachistochrone_light_layers.m
% ব্র্যাকিস্টোক্রোন, পর্ব ২: আলোর মতো বাঁকলে কী হয়?
% Brachistochrone, part 2: Johann Bernoulli's idea. Cut the space between
% A and B into horizontal layers. In each layer the speed is constant
% (faster lower down), and at every boundary the path bends like light
% (Snell's law: sin(theta)/v is the same everywhere). With more and more
% layers the bent path becomes the cycloid.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-2.html
% Run in MATLAB: just press Run.

clear; close all;

g = 9.81;    % gravity (m/s^2)
X = 1.2;     % horizontal distance from A to B (m)
Y = 1.0;     % vertical drop from A to B (m)
layerList = [1:12, 16:4:60];   % numbers of layers to show, one after another
pauseTime = 0.3;               % seconds per frame

% ---------- the exact cycloid through A and B ----------
f   = @(t) (t - sin(t)) ./ (1 - cos(t)) - X/Y;
thB = fzero(f, [1e-6, 2*pi - 1e-6]);
r   = Y / (1 - cos(thB));
th  = linspace(0, thB, 400)';
cyc = [r*(th - sin(th)), r*(1 - cos(th))];
Tcyc  = thB * sqrt(r/g);
Tline = slideTime([0 0; X Y], g);

% ---------- draw ----------
fig = figure('Color', 'w', 'Name', 'Light through layers');
ax = axes(fig); hold(ax, 'on'); axis(ax, 'equal'); set(ax, 'YDir', 'reverse');
xlim(ax, [-0.1, X + 0.25]); ylim(ax, [-0.08, Y + 0.08]);
xlabel(ax, 'x (m)'); ylabel(ax, 'depth y (m)');
plot(ax, cyc(:,1), cyc(:,2), 'k--', 'LineWidth', 1.5);
plot(ax, [0 X], [0 Y], 'k.', 'MarkerSize', 22);
text(ax, -0.03, -0.03, 'A', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
text(ax, X + 0.03, Y, 'B', 'FontSize', 14, 'FontWeight', 'bold');
text(ax, X + 0.22, 0.05, 'slow', 'HorizontalAlignment', 'right');
text(ax, X + 0.22, Y - 0.05, 'fast', 'HorizontalAlignment', 'right');
bands = gobjects(0);
rayLine = plot(ax, nan, nan, '-', 'Color', [0.89 0.25 0.12], 'LineWidth', 3);
ttl = title(ax, '');

% ---------- animate ----------
for n = layerList
    delete(bands);
    bands = gobjects(n, 1);
    h = Y / n;
    for k = 1:n
        alpha = 0.05 + 0.25*(k - 0.5)/n;     % lower layers darker = faster
        bands(k) = patch(ax, [-0.1 X+0.25 X+0.25 -0.1], [(k-1)*h (k-1)*h k*h k*h], ...
            [0.14 0.31 0.78], 'FaceAlpha', alpha, 'EdgeColor', 'none');
    end
    uistack(bands, 'bottom');
    P = lightRay(n, X, Y, g);
    set(rayLine, 'XData', P(:,1), 'YData', P(:,2));
    Tray = slideTime(P, g);
    ttl.String = sprintf('%d layers: %.3f s   (cycloid %.3f s, straight line %.3f s)', ...
        n, Tray, Tcyc, Tline);
    drawnow;
    pause(pauseTime);
end

% ---------- helper functions ----------
function P = lightRay(n, X, Y, g)
% Path of a light ray through n layers that starts at A and ends at B.
% In layer k the speed is v_k (taken at the middle of the layer).
% Snell's law: sin(theta_k) = v_k / C, where C is chosen so the ray hits B.
h = Y / n;
v = sqrt(2*g*h*((1:n)' - 0.5));
spanX = @(C) sum(h * (v/C) ./ sqrt(1 - (v/C).^2));   % total sideways distance
logC = fzero(@(s) spanX(exp(s)) - X, [log(v(end)*(1 + 1e-9)), log(v(end)*1e6)]);
q = v / exp(logC);                                   % sin(theta_k)
dx = h * q ./ sqrt(1 - q.^2);
P = [0 0; cumsum(dx), h*(1:n)'];
end

function T = slideTime(P, g)
% Time for a ball sliding without friction along the polyline P (y down),
% starting from rest at depth 0. Exact on each straight piece.
ds = hypot(diff(P(:,1)), diff(P(:,2)));
v  = sqrt(2*g*P(:,2));
T  = sum(2*ds ./ (v(1:end-1) + v(2:end)));
end
