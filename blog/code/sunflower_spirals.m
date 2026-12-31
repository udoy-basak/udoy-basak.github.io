% sunflower_spirals.m
% Seeds placed at the golden angle form spirals in two directions. Joining
% every F-th seed (seeds n, n+F, n+2F, ...) traces one family of F spirals;
% F = 13, 21, 34, 55 are Fibonacci numbers, and neighbouring families turn
% in opposite directions.
% Blog: https://udoy-basak.github.io/blog/sunflower.html

GA = 180*(3 - sqrt(5));                  % golden angle in degrees
N  = 720;
n  = (1:N)';
x  = sqrt(n).*cosd(n*GA);  y = sqrt(n).*sind(n*GA);

families = [13 21 34 55];
figure('Color','w','Name','Count the spirals');
for k = 1:numel(families)
    Fk = families(k);
    subplot(2,2,k); cla; hold on; axis equal off
    for j = 0:Fk-1
        idx = (j:Fk:N)'; idx = idx(idx >= Fk);
        if mod(j,2), c = [1.00 0.48 0.24]; else, c = [0.96 0.71 0.00]; end
        plot(x(idx), y(idx), '-', 'Color', c, 'LineWidth', 1.5);
    end
    scatter(x, y, 8, [0.35 0.22 0.09], 'filled');
    turn = mod(Fk*GA, 360);
    if turn < 180, d = 'anticlockwise'; else, d = 'clockwise'; end
    title(sprintf('%d spirals, turning %s', Fk, d), 'FontSize', 11);
end
