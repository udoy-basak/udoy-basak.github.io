% honeycomb_tiling.m
% Which regular shapes cover a floor with no gaps? Corner angles that meet
% at one point must add up to exactly 360 degrees. Triangles (6 x 60),
% squares (4 x 90) and hexagons (3 x 120) work; pentagons (3 x 108 = 324)
% leave a 36-degree gap; circles always leave gaps.
% Blog: https://udoy-basak.github.io/blog/honeycomb.html

honey = [0.95 0.71 0.20];  wall = [0.60 0.36 0.04];  gapc = [0.85 0.28 0.06];

% corner angle of a regular n-gon and how many fit around one point
for n = 3:8
    ang = (n-2)*180/n;
    fprintf('%d sides: corner %.1f deg, 360/corner = %.2f\n', n, ang, 360/ang);
end

figure('Color','w','Name','Tiling the floor');
R = 1;                                    % hexagon corner radius
A = 1.5*sqrt(3)*R^2;                      % area of every cell
names = {'triangle','square','pentagon','hexagon','circle'};
for s = 1:5
    subplot(2,3,s); cla; hold on; axis equal off
    switch names{s}
        case 'triangle'
            a = sqrt(4*A/sqrt(3)); h = a*sqrt(3)/2;
            for j = -3:2
                for k = -8:8
                    x = k*a/2; y = j*h;
                    if mod(k+j,2)==0, P = [x x+a/2 x+a; y y+h y];
                    else,             P = [x x+a x+a/2; y+h y+h y]; end
                    fill(P(1,:), P(2,:), honey, 'EdgeColor', wall, 'LineWidth', 1.5);
                end
            end
        case 'square'
            a = sqrt(A);
            for i = -3:2, for j = -3:2
                fill(i*a+[0 a a 0], j*a+[0 0 a a], honey, 'EdgeColor', wall, 'LineWidth', 1.5);
            end, end
        case 'pentagon'                   % three pentagons around one corner
            a = 1.4; d = 108;
            for q = 0:2
                th = d + 108*q; P = [0;0];
                for e = 1:4
                    P(:,end+1) = P(:,end) + a*[cosd(th); sind(th)]; th = th + 72;
                end
                fill(P(1,:), P(2,:), honey, 'EdgeColor', wall, 'LineWidth', 1.5);
            end
            t = linspace(72, 108, 20);
            fill([0 1.2*cosd(t)], [0 1.2*sind(t)], gapc, 'EdgeColor', 'none');
            text(0, 1.5, '36° gap', 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
        case 'hexagon'
            t = 90 + 60*(0:5);
            for j = -3:3, for i = -3:3
                c = [i*sqrt(3)*R + mod(j,2)*sqrt(3)*R/2, j*1.5*R];
                fill(c(1)+R*cosd(t), c(2)+R*sind(t), honey, 'EdgeColor', wall, 'LineWidth', 1.5);
            end, end
        case 'circle'                     % tightest packing of circles
            r = R*sqrt(3)/2; t = linspace(0, 360, 80);
            fill([-4 4 4 -4], [-4 -4 4 4], gapc, 'EdgeColor', 'none');
            for j = -4:4, for i = -4:4
                c = [i*2*r + mod(j,2)*r, j*sqrt(3)*r];
                fill(c(1)+r*cosd(t), c(2)+r*sind(t), honey, 'EdgeColor', wall, 'LineWidth', 1.5);
            end, end
            fprintf('Circles leave %.1f%% of the floor empty\n', 100*(1 - pi/(2*sqrt(3))));
    end
    axis([-3 3 -3 3]); title(names{s}, 'FontSize', 12);
    drawnow; pause(0.6)
end
