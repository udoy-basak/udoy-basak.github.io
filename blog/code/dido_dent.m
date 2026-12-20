% dido_dent.m
% Step 1 of Steiner's argument: a shape with a dent. Flip the dent outward
% across the straight line joining its corners: the rope keeps its length,
% but the area grows.
% Blog: https://udoy-basak.github.io/blog/dido.html

N  = 120;
a  = 2*pi*(0:N-1)/N;
P  = [1.25*cos(a); 0.95*sin(a)];       % outward-bulging shape (no dent)
i1 = 15; i2 = 47;                      % the dent lies between these points

% reflect the part between i1 and i2 across the line through P(:,i1), P(:,i2)
A = P(:,i1); B = P(:,i2); d = (B - A)/norm(B - A);
D = P;                                 % shape with the dent
for k = i1+1:i2-1
    v = P(:,k) - A;
    foot = A + (v.'*d)*d;
    D(:,k) = 2*foot - P(:,k);
end

ropeLen = @(Q) sum(vecnorm(diff([Q Q(:,1)], 1, 2)));
area    = @(Q) polyarea(Q(1,:), Q(2,:));

figure('Color','w','Name','Flip the dent');
for s = [linspace(0,1,40) ones(1,15)]
    Q = D + s*(P - D);                 % slowly flip the dent outward
    clf; hold on; axis equal off
    fill(Q(1,:), Q(2,:), [0.91 0.77 0.42], 'FaceAlpha', 0.6, ...
        'EdgeColor', [0.89 0.25 0.12], 'LineWidth', 3);
    plot([A(1) B(1)], [A(2) B(2)], 'k--')
    axis([-1.6 1.6 -1.3 1.3])
    title(sprintf('area %.3f   rope length %.3f', area(Q), ropeLen(Q)), 'FontSize', 12)
    drawnow; pause(0.03)
end
fprintf('With dent: area %.3f, rope %.3f\n', area(D), ropeLen(D));
fprintf('Flipped:   area %.3f, rope %.3f\n', area(P), ropeLen(P));
