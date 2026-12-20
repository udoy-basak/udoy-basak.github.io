% dido_shapes.m
% Same rope (12 m), different shapes: regular polygons with more and more
% sides, compared with the circle made from the same rope.
% Blog: https://udoy-basak.github.io/blog/dido.html

L  = 12;                       % rope length (m)
Ac = L^2/(4*pi);               % area of the circle made from the rope

figure('Color','w','Name','Same rope, different shapes');
t = linspace(0, 2*pi, 400);
R = L/(2*pi);

for n = [3:12, 16, 24, 40]
    s  = L/n;                              % side length
    Rn = s/(2*sin(pi/n));                  % distance from centre to a corner
    a  = pi/2 + pi/n + 2*pi*(0:n)/n;       % corner angles (closed)
    A  = n*Rn^2*sin(2*pi/n)/2;             % polygon area

    clf; hold on; axis equal off
    plot(R*cos(t), R*sin(t), 'k--', 'LineWidth', 1);          % same-rope circle
    fill(Rn*cos(a), Rn*sin(a), [0.91 0.77 0.42], 'FaceAlpha', 0.6, ...
        'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 3);
    axis([-2.6 2.6 -2.2 2.2])
    title(sprintf('%d sides: area %.2f m^2  (%.1f%% of the circle, %.2f m^2)', ...
        n, A, 100*A/Ac, Ac), 'FontSize', 12)
    drawnow; pause(0.6)
end

% Rectangles with the same rope: width w, height 6 - w
w = 0.5:0.1:5.5;
figure('Color','w','Name','Rectangles with a 12 m rope');
plot(w, w.*(L/2 - w), 'LineWidth', 2); grid on
xlabel('long side (m)'); ylabel('area (m^2)')
title('Best rectangle is the square: 3 x 3 = 9 m^2')
