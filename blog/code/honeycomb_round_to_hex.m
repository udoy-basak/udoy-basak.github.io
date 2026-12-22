% honeycomb_round_to_hex.m
% Round cells packed side by side, pressed by their six neighbours, turn
% into hexagons. The cell outline is blended from a circle (t = 0) to a
% hexagon (t = 1); the gaps between cells shrink from 9.3% to zero.
% Blog: https://udoy-basak.github.io/blog/honeycomb.html

a  = 1;                                   % centre-to-wall distance
th = linspace(0, 360, 361); th(end) = [];
ph = mod(th, 60); ph(ph > 30) = ph(ph > 30) - 60;   % angle to the nearest wall direction
honey = [0.95 0.71 0.20]; wall = [0.60 0.36 0.04]; gapc = [0.23 0.16 0.09];

% centres of a hexagonal grid
[I, J] = meshgrid(-4:4, -4:4);
cx = I*2*a + mod(J,2)*a;  cy = J*sqrt(3)*a;

figure('Color','w','Name','Round cells become hexagons');
for t = [linspace(0,1,60) ones(1,20)]
    r = (1-t)*a + t*a./cosd(ph);          % outline between circle and hexagon
    clf; hold on; axis equal off
    fill([-6 6 6 -6], [-5 -5 5 5], gapc, 'EdgeColor', 'none');
    for k = 1:numel(cx)
        fill(cx(k) + r.*cosd(th), cy(k) + r.*sind(th), honey, 'EdgeColor', wall, 'LineWidth', 1.5);
    end
    gap = 1 - polyarea(r.*cosd(th), r.*sind(th))/(2*sqrt(3)*a^2);
    axis([-5 5 -4 4]);
    title(sprintf('gap between cells: %.1f%%', 100*gap), 'FontSize', 13);
    drawnow; pause(0.03)
end
