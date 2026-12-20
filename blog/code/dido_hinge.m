% dido_hinge.m
% Step 3 of Steiner's argument (the hinge). Half of the rope (12 m) lies on
% a straight coast with its ends at A and B. Pick a point P on the rope.
% The two pieces of land beside the triangle APB are stiff; only the angle
% at P can change. The land is largest when the angle at P is 90 degrees,
% which (Thales) puts P on a semicircle.
% Blog: https://udoy-basak.github.io/blog/dido.html

L   = 12;                    % rope along the curve (m)
R0  = L/pi;                  % semicircle radius that uses exactly 12 m
phi = deg2rad(115);          % where P sits on the starting semicircle

A0 = [-R0; 0]; B0 = [R0; 0]; P0 = R0*[cos(phi); sin(phi)];
a  = norm(P0 - A0);  b = norm(B0 - P0);        % chord lengths AP and PB

% the two stiff pieces, stored relative to their chords
t1 = linspace(pi, phi, 60);  f1 = R0*[cos(t1); sin(t1)];
t2 = linspace(phi, 0, 60);   f2 = R0*[cos(t2); sin(t2)];
toLocal = @(X,Y,F) [((F - X).'*((Y-X)/norm(Y-X))).'; ...
                    ((F - X).'*([-1 0; 0 1]*flipud((Y-X)/norm(Y-X)))).'];
L1 = toLocal(A0, P0, f1);  L2 = toLocal(P0, B0, f2);
toWorld = @(X,Y,G) X + ((Y-X)/norm(Y-X))*G(1,:) + ...
                   ([-1 0; 0 1]*flipud((Y-X)/norm(Y-X)))*G(2,:);

angles = 40:2:160;
land   = zeros(size(angles));
figure('Color','w','Name','Steiner''s hinge');
for k = 1:numel(angles)
    th = deg2rad(angles(k));
    c  = sqrt(a^2 + b^2 - 2*a*b*cos(th));       % new distance AB
    al = acos((a^2 + c^2 - b^2)/(2*a*c));       % angle at A
    A = [-c/2; 0]; B = [c/2; 0]; P = A + a*[cos(al); sin(al)];
    C = [toWorld(A, P, L1) toWorld(P, B, L2)];
    land(k) = polyarea([C(1,:) A(1)], [C(2,:) A(2)]);

    clf; hold on; axis equal off
    fill([-6 6 6 -6], [0 0 -1 -1], [0.81 0.89 0.96], 'EdgeColor', 'none');   % sea
    fill([C(1,:) A(1)], [C(2,:) A(2)], [0.91 0.77 0.42], 'FaceAlpha', 0.6, 'EdgeColor', 'none');
    plot(C(1,:), C(2,:), 'Color', [0.89 0.25 0.12], 'LineWidth', 3)
    plot([A(1) P(1) B(1)], [A(2) P(2) B(2)], 'k-')
    ts = linspace(0, pi, 100);
    plot(c/2*cos(ts), c/2*sin(ts), 'k--')                                    % Thales semicircle
    plot(P(1), P(2), 'ko', 'MarkerFaceColor', 'k')
    axis([-5.5 5.5 -1 4.5])
    title(sprintf('angle at P = %d^\\circ   land = %.2f m^2', angles(k), land(k)), 'FontSize', 12)
    drawnow; pause(0.05)
end

figure('Color','w','Name','Land vs angle');
plot(angles, land, 'LineWidth', 2); grid on; xline(90, '--');
xlabel('angle at P (degrees)'); ylabel('land (m^2)')
[m, i] = max(land);
title(sprintf('Most land %.2f m^2 at %d degrees', m, angles(i)))
