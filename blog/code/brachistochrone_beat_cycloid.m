% brachistochrone_beat_cycloid.m
% ব্র্যাকিস্টোক্রোন, পর্ব ৩: সাইক্লয়েডকে হারাতে পারবেন?
% Brachistochrone, part 3: try to beat the cycloid. The script makes many
% random smooth slopes from A to B (a curve through A, three random middle
% points and B), works out the sliding time on each, and compares them
% with the cycloid. None of them is faster.
% Change the three middle points in "myPoints" to test your own slope.
%
% Basak Lab blog: https://udoy-basak.github.io/blog/brachistochrone-3.html
% Run in MATLAB: just press Run.

clear; close all;

g = 9.81; X = 1.2; Y = 1.0;
nTry = 300;                                    % number of random slopes
myPoints = [0.15 0.45; 0.45 0.80; 0.85 0.97];  % <-- your own slope (x, depth)

% ---------- cycloid ----------
thB = fzero(@(t) (t - sin(t))./(1 - cos(t)) - X/Y, [1e-6, 2*pi - 1e-6]);
r   = Y/(1 - cos(thB)); th = linspace(0, thB, 600)';
cyc = [r*(th - sin(th)), r*(1 - cos(th))];
Tc  = thB*sqrt(r/g);

% ---------- your slope ----------
Pm = smoothPath([0 0; myPoints; X Y]);
Tm = slideTime(Pm, g);
fprintf('Cycloid      : %.4f s\n', Tc);
fprintf('Your slope   : %.4f s (%.1f%% slower)\n', Tm, 100*(Tm/Tc - 1));

% ---------- random slopes ----------
rng(1);
fig = figure('Color', 'w', 'Name', 'Try to beat the cycloid');
subplot(1, 2, 1); hold on; axis equal; set(gca, 'YDir', 'reverse');
times = nan(nTry, 1);
for k = 1:nTry
    mid = sortrows([X*rand(3,1), 1.3*rand(3,1)]);   % three random points
    P = smoothPath([0 0; mid; X Y]);
    T = slideTime(P, g);
    if isfinite(T)
        times(k) = T;
        if k <= 60, plot(P(:,1), P(:,2), 'Color', [0.6 0.6 0.65 0.35]); end
    end
end
plot(cyc(:,1), cyc(:,2), 'k-', 'LineWidth', 3);
plot(Pm(:,1), Pm(:,2), '-', 'Color', [0.89 0.25 0.12], 'LineWidth', 2.5);
plot([0 X], [0 Y], 'k.', 'MarkerSize', 22);
title({'Grey: random slopes', 'Black: cycloid, red: yours'});
xlabel('x (m)'); ylabel('depth y (m)');

subplot(1, 2, 2);
histogram(times, 30, 'FaceColor', [0.55 0.6 0.75]); hold on;
xline(Tc, 'k-', 'LineWidth', 2);
xline(Tm, 'r-', 'LineWidth', 2);
legend({'random slopes', 'cycloid', 'yours'}, 'Location', 'northeast');
xlabel('sliding time (s)'); ylabel('number of slopes');
title({sprintf('Fastest random: %.3f s', min(times)), sprintf('Cycloid: %.3f s', Tc)});
fprintf('Fastest of %d random slopes: %.4f s\n', sum(isfinite(times)), min(times));

% ---------- helper functions ----------
function P = smoothPath(K)
% Catmull-Rom curve through the points K (first row A, last row B)
E = [K(1,:); K; K(end,:)]; P = K(1,:);
for s = 2:size(E,1) - 2
    p0 = E(s-1,:); p1 = E(s,:); p2 = E(s+1,:); p3 = E(s+2,:);
    for t = (1:80)/80
        P(end+1,:) = 0.5*(2*p1 + (-p0 + p2)*t + (2*p0 - 5*p1 + 4*p2 - p3)*t^2 ...
                     + (-p0 + 3*p1 - 3*p2 + p3)*t^3); %#ok<AGROW>
    end
end
end

function T = slideTime(P, g)
% sliding time from rest along polyline P (y down); Inf if it rises above A
if any(P(2:end,2) < 0), T = Inf; return; end
ds = hypot(diff(P(:,1)), diff(P(:,2)));
v  = sqrt(2*g*P(:,2));
T  = sum(2*ds ./ (v(1:end-1) + v(2:end)));
end
