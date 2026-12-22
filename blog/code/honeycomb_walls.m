% honeycomb_walls.m
% Same area, how much wall? Every cell has area 1 cm^2. A regular n-gon of
% area A has perimeter P = 2*sqrt(n*A*tan(pi/n)). In a comb each wall is
% shared by two cells, so each cell pays for half its perimeter. Circles
% cannot share walls (they touch at single points) and leave gaps.
% Blog: https://udoy-basak.github.io/blog/honeycomb.html

A = 1;                                       % cell area (cm^2)
n = [3 4 6];
P = 2*sqrt(n.*A.*tan(pi./n));                % perimeters of triangle, square, hexagon
Pc = 2*sqrt(pi*A);                           % circle of the same area

names = {'triangle','square','hexagon','circle'};
own   = [P Pc];
share = [P/2 Pc];                            % wall per cell inside a comb
for k = 1:4
    fprintf('%-9s perimeter %.3f cm, wall per cell in a comb %.3f cm\n', names{k}, own(k), share(k));
end
fprintf('Hexagon saves %.1f%% wax compared with squares, %.1f%% compared with triangles\n', ...
    100*(1 - P(3)/P(2)), 100*(1 - P(3)/P(1)));

% draw the four shapes with the same area, drawing each wall in turn
figure('Color','w','Name','Same area, how much wall?');
honey = [0.95 0.71 0.20]; red = [0.85 0.28 0.06];
shapes = cell(1,4);
for k = 1:3
    R = sqrt(2*A/(n(k)*sin(2*pi/n(k))));     % corner radius for area A
    t = 90 + 360*(0:n(k))/n(k) + (n(k)==4)*(-45);
    shapes{k} = R*[cosd(t); sind(t)];
end
t = linspace(0, 360, 200); shapes{4} = sqrt(A/pi)*[cosd(t); sind(t)];

for k = 1:4
    subplot(1,4,k); cla; hold on; axis equal off; axis([-1 1 -1 1])
    S = shapes{k};
    fill(S(1,:), S(2,:), honey, 'EdgeColor', 'none', 'FaceAlpha', 0.6);
    for m = 2:size(S,2)                       % draw the wall bit by bit
        plot(S(1,1:m), S(2,1:m), 'Color', red, 'LineWidth', 3);
        drawnow; pause(0.6/size(S,2))
    end
    title(sprintf('%s\nwall %.2f cm', names{k}, own(k)), 'FontSize', 11);
end

figure('Color','w','Name','Wall per cell in a comb');
bar(categorical(names, names), share, 'FaceColor', honey);
ylabel('wall per cell (cm)'); title('Each cell has area 1 cm^2');
