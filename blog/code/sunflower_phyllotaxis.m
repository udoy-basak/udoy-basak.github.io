% sunflower_phyllotaxis.m
% Place seeds one by one: each new seed turns by a fixed angle and sits at
% radius sqrt(n) (Vogel's model). Simple-fraction angles (90, 120, 180 deg)
% give straight spokes with gaps; the golden angle 137.508 deg packs the
% seeds evenly. Seeds closer than 2*rho to a neighbour are drawn red.
% Blog: https://udoy-basak.github.io/blog/sunflower.html

phi = (1 + sqrt(5))/2;
GA  = 360/phi^2;                       % golden angle, 137.5077... degrees
N   = 600;                             % number of seeds
rho = 0.62;                            % seed radius (units of sqrt(n))
angles = [90 120 137 GA 144 180];

figure('Color','w','Name','Seeds at different angles');
for k = 1:numel(angles)
    a = angles(k);
    n = (1:N)';
    x = sqrt(n).*cosd(n*a);  y = sqrt(n).*sind(n*a);
    D = hypot(x - x', y - y');  D(1:N+1:end) = inf;
    hit = any(D < 2*rho, 2);
    subplot(2,3,k); cla; hold on; axis equal off
    t = linspace(0, 360, 200);
    fill((sqrt(N)+1)*cosd(t), (sqrt(N)+1)*sind(t), [0.23 0.14 0.06], 'EdgeColor', 'none');
    scatter(x(~hit), y(~hit), 14, [0.91 0.78 0.54], 'filled');
    scatter(x(hit),  y(hit),  14, [1.00 0.35 0.21], 'filled');
    title(sprintf('%.3f°: %d%% seeds bump', a, round(100*mean(hit(10:end)))), 'FontSize', 11);
    drawnow
end

% grow a sunflower at the golden angle, seed by seed
figure('Color','w','Name','Growing at the golden angle');
for m = [10:10:N N*ones(1,10)]
    n = (1:m)';
    clf; hold on; axis equal off; axis(1.1*sqrt(N)*[-1 1 -1 1])
    scatter(sqrt(n).*cosd(n*GA), sqrt(n).*sind(n*GA), 16, [0.78 0.56 0.18], 'filled');
    title(sprintf('%d seeds, angle %.3f°', m, GA)); drawnow; pause(0.02)
end
