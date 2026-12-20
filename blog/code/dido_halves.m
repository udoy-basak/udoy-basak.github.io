% dido_halves.m
% Step 2 of Steiner's argument: cut the rope into two equal lengths with a
% straight line. If one side holds more land, replace the smaller side by a
% mirror copy of the bigger side: same rope, more land.
% Blog: https://udoy-basak.github.io/blog/dido.html

M = 160;
a = 2*pi*(0:M-1)/M;
y = sin(a); y(y < 0) = 0.2*y(y < 0);
P = [1.2*cos(a); y];                            % a dome with a flat bottom

% find two points that split the rope into equal halves
seg = vecnorm(diff([P P(:,1)], 1, 2));
cum = [0 cumsum(seg)];
s0  = 1;
k1  = s0;
while cum(k1) - cum(s0) < cum(end)/2, k1 = k1 + 1; end
k1 = mod(k1-1, M) + 1;

half1 = P(:, s0:k1);
half2 = P(:, [k1:M 1:s0]);
A1 = polyarea(half1(1,:), half1(2,:));
A2 = polyarea(half2(1,:), half2(2,:));
if A1 >= A2, big = half1; else, big = half2; end

% mirror the bigger half across the cutting line
C1 = P(:,s0); C2 = P(:,k1); d = (C2 - C1)/norm(C2 - C1);
mir = big;
for k = 1:size(big,2)
    v = big(:,k) - C1;
    mir(:,k) = 2*(C1 + (v.'*d)*d) - big(:,k);
end

figure('Color','w','Name','Two equal halves');
subplot(1,2,1); hold on; axis equal off
fill(half1(1,:), half1(2,:), [0.91 0.77 0.42], 'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 2);
fill(half2(1,:), half2(2,:), [0.75 0.82 0.95], 'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 2);
plot([C1(1) C2(1)], [C1(2) C2(2)], 'k--', 'LineWidth', 1.5)
title(sprintf('before: area %.3f', A1 + A2))

subplot(1,2,2); hold on; axis equal off
fill(big(1,:), big(2,:), [0.91 0.77 0.42], 'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 2);
fill(mir(1,:), mir(2,:), [0.91 0.77 0.42], 'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 2);
plot([C1(1) C2(1)], [C1(2) C2(2)], 'k--', 'LineWidth', 1.5)
title(sprintf('after: area %.3f', 2*max(A1, A2)))

fprintf('Halves: %.1f%% and %.1f%% of the land\n', 100*A1/(A1+A2), 100*A2/(A1+A2));
fprintf('Area before %.3f, after %.3f (rope length unchanged)\n', A1 + A2, 2*max(A1, A2));
