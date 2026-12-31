% fibonacci_golden_spiral.m
% Add squares whose sides are Fibonacci numbers, turning around the growing
% rectangle, and draw a quarter circle in each: the golden spiral. The ratio
% of neighbouring Fibonacci numbers approaches phi = 1.618...
% Blog: https://udoy-basak.github.io/blog/sunflower.html

F   = [1 1 2 3 5 8 13 21 34 55];
phi = (1 + sqrt(5))/2;
for i = 2:numel(F)
    fprintf('%3d / %3d = %.5f   (phi - ratio = %+.5f)\n', F(i), F(i-1), F(i)/F(i-1), phi - F(i)/F(i-1));
end

figure('Color','w','Name','Fibonacci squares');
sq = [0 0 1];  box = [0 0 1 1];          % [x y side], bounding box [x0 y0 x1 y1]
for i = 2:numel(F)
    s = F(i);
    switch mod(i-2, 4)
        case 0, sq(end+1,:) = [box(3) box(2) s]; box(3) = box(3) + s;   % right
        case 1, sq(end+1,:) = [box(1) box(4) s]; box(4) = box(4) + s;   % up
        case 2, sq(end+1,:) = [box(1)-s box(2) s]; box(1) = box(1) - s; % left
        case 3, sq(end+1,:) = [box(1) box(2)-s s]; box(2) = box(2) - s; % down
    end
end
% arc centre in each square: first top-right, then right->top-left,
% up->bottom-left, left->bottom-right, down->top-right
for k = 1:size(sq,1)
    clf; hold on; axis equal off
    for j = 1:k
        x = sq(j,1); y = sq(j,2); s = sq(j,3);
        rectangle('Position', [x y s s], 'FaceColor', [0.97 0.84 0.45], 'EdgeColor', [0.48 0.29 0.07]);
        if j == 1, d = 3; else, d = mod(j-2, 4); end
        c = [x y+s; x y; x+s y; x+s y+s];  c = c(d+1,:);
        t = 180 + 90*(j-1) + linspace(0, 90, 30);
        plot(c(1) + s*cosd(t), c(2) + s*sind(t), 'Color', [0.85 0.28 0.06], 'LineWidth', 2.5);
    end
    if k > 1, title(sprintf('%d / %d = %.4f', F(k), F(k-1), F(k)/F(k-1)), 'FontSize', 13); end
    drawnow; pause(0.7)
end
