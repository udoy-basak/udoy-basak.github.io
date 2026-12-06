% LinkedIn banner v2: Dictyostelium cells | fish school | locust band (1584 x 396 px)
rng(11);
W = 1584; H = 396;
f = figure('Units','pixels','Position',[50 50 W H],'Color',[0.04 0.07 0.14], ...
           'Visible','off','InvertHardcopy','off');
ax = axes(f,'Units','normalized','Position',[0 0 1 1]); hold(ax,'on');
axis(ax,[0 W 0 H]); axis(ax,'off');

% ---------- background gradient ----------
[gx,gy] = meshgrid(linspace(0,1,400), linspace(0,1,100));
c1 = [0.03 0.06 0.13]; c2 = [0.06 0.16 0.29];
tt = 0.65*gx + 0.35*gy; img = zeros(100,400,3);
for k = 1:3, img(:,:,k) = c1(k) + (c2(k)-c1(k))*tt; end
image(ax,[0 W],[0 H],img); set(ax,'YDir','normal');

inText = @(x,y) x > 860 && y > 165;                 % keep the text block clean

% ================= 1) Dictyostelium aggregation (left) =================
cx = 300; cy = 225;
% faint cAMP wave rings (colour pre-blended with the background)
for r = 35:32:190
    th = linspace(0,2*pi,300);
    plot(ax, cx + r*cos(th), cy + 0.8*r*sin(th), '-', 'Color',[0.20 0.17 0.17], 'LineWidth',5);
end
% streams of cells converging on the centre
nStreams = 9;
for s = 1:nStreams
    phi0 = 2*pi*s/nStreams + 0.3*randn;
    for k = 1:14
        r = 22 + k*12 + 3*randn;
        phi = phi0 + 0.012*k*r/20 + 0.06*randn;      % slight spiral
        x = cx + r*cos(phi); y = cy + 0.8*r*sin(phi);
        if y < 0 || y > H || x < 0, continue; end
        hd = atan2(cy - y, cx - x) + 0.25*randn;      % moving towards centre
        cell_(ax, x, y, hd, 6 + 1.2*randn, [0.99 0.66 0.30]);
    end
end
% dense aggregate (mound) in the centre
for k = 1:35
    r = 18*sqrt(rand); a = 2*pi*rand;
    cell_(ax, cx + r*cos(a), cy + 0.8*r*sin(a), 2*pi*rand, 5.5, [1.00 0.74 0.40]);
end

% ================= 2) Fish school milling (centre) =================
fx = 670; fy = 225;
cmapF = interp1([0 0.5 1], [0.20 0.55 0.95; 0.25 0.85 0.85; 0.55 0.95 0.75], linspace(0,1,256));
for i = 1:120
    R = 95 + 28*randn; th = 2*pi*rand;
    x = fx + R*cos(th); y = fy + 0.72*R*sin(th);
    hd = th + pi/2 + 0.12*randn;                       % counter-clockwise mill
    col = cmapF(1 + round(255*rand),:);
    fish_(ax, x, y, hd, 10 + 1.5*randn, col);
end

% ================= 3) Locust marching band (bottom right) =================
cmapL = [0.62 0.78 0.22; 0.80 0.80 0.25; 0.55 0.68 0.18];
for i = 1:85
    x = 900 + 660*rand; y = 45 + 105*rand;
    if inText(x,y), continue; end
    hd = 0.05 + 0.22*randn;                            % marching to the right
    locust_(ax, x, y, hd, 15 + 2*randn, cmapL(randi(3),:));
end

% ================= text =================
text(ax,1545,305,'Collective & Nonlinear Dynamics Lab', 'Color','w', ...
     'FontName','Segoe UI','FontSize',27,'FontWeight','bold','HorizontalAlignment','right');
text(ax,1545,257,'Collective behaviour  \cdot  Information theory  \cdot  Nonlinear waves', ...
     'Color',[0.80 0.90 1.00],'FontName','Segoe UI','FontSize',15,'HorizontalAlignment','right');
text(ax,1545,222,'Pabna University of Science and Technology', ...
     'Color',[0.80 0.90 1.00],'FontName','Segoe UI','FontSize',13,'HorizontalAlignment','right');
text(ax,1545,188,'udoy-basak.github.io', 'Color',[0.99 0.80 0.25], ...
     'FontName','Segoe UI','FontSize',14,'FontWeight','bold','HorizontalAlignment','right');

% travelling solitary wave along the bottom (drawn on top)
xs = linspace(0,W,1500);
ys = 16 + 46*sech((xs-560)/48).^2 + 2.5*sin(xs/38);
plot(ax,xs,ys,'-','Color',[0.99 0.80 0.25],'LineWidth',2.2);
% faint trailing copies to suggest motion to the right
for k = 1:3
    yk = 16 + 46*sech((xs-560+28*k)/48).^2 + 2.5*sin(xs/38);
    plot(ax,xs,yk,'-','Color',[0.99 0.80 0.25]*(0.55-0.12*k)+[0.04 0.08 0.16]*(0.45+0.12*k),'LineWidth',1.2);
end

out = fullfile(fileparts(mfilename('fullpath')),'linkedin_banner.png');
fr = getframe(f); im = imresize(fr.cdata,[H W]); imwrite(im,out);
fprintf('saved %s\n', out);
close(f);

%% ---------------- shape helpers ----------------
function P = place(P, x, y, hd, s)
R = [cos(hd) -sin(hd); sin(hd) cos(hd)];
P = (R*(s*P)')' + [x y];
end

function fish_(ax, x, y, hd, s, col)
body = [1 0; 0.75 0.22; 0.3 0.32; -0.3 0.22; -0.7 0.06; -0.7 -0.06; -0.3 -0.22; 0.3 -0.32; 0.75 -0.22];
tail = [-0.65 0; -1.15 0.32; -1.05 0; -1.15 -0.32];
B = place(body,x,y,hd,s); T = place(tail,x,y,hd,s);
patch(ax,B(:,1),B(:,2),col,'EdgeColor','none','FaceAlpha',0.9);
patch(ax,T(:,1),T(:,2),col*0.85,'EdgeColor','none','FaceAlpha',0.9);
E = place([0.62 0.09],x,y,hd,s);
plot(ax,E(1),E(2),'.','Color',[0.05 0.08 0.15],'MarkerSize',3);
end

function locust_(ax, x, y, hd, s, col)
th = linspace(0,2*pi,24)';
abdomen = [ -0.15 + 0.55*cos(th), 0.13*sin(th) ];
thorax  = [  0.45 + 0.20*cos(th), 0.16*sin(th) ];
head    = [  0.72 + 0.12*cos(th), 0.12*sin(th) ];
for P = {abdomen, thorax, head}
    Q = place(P{1},x,y,hd,s);
    patch(ax,Q(:,1),Q(:,2),col,'EdgeColor','none','FaceAlpha',0.95);
end
% big hind legs (folded "^" shape), both sides
for sg = [-1 1]
    L = place([0.35 0.10*sg; -0.05 0.42*sg; -0.55 0.18*sg],x,y,hd,s);
    plot(ax,L(:,1),L(:,2),'-','Color',col*0.8,'LineWidth',1.3);
    F = place([0.50 0.12*sg; 0.62 0.30*sg],x,y,hd,s);   % front legs
    plot(ax,F(:,1),F(:,2),'-','Color',col*0.8,'LineWidth',0.9);
    A = place([0.82 0.05*sg; 1.15 0.22*sg],x,y,hd,s);   % antennae
    plot(ax,A(:,1),A(:,2),'-','Color',col*0.9,'LineWidth',0.7);
end
end

function cell_(ax, x, y, hd, s, col)
th = linspace(0,2*pi,40)';
r = 1 + 0.12*sin(3*th + 2*pi*rand) + 0.08*randn(size(th));
r = movmean(r,5);
P = [1.35*r.*cos(th), 0.75*r.*sin(th)];          % elongated amoeboid cell
Q = place(P,x,y,hd,s);
patch(ax,Q(:,1),Q(:,2),col,'EdgeColor',min(col*1.1,1),'LineWidth',0.5,'FaceAlpha',0.75);
N = place([0.2 0]+0.25*[cos(th) sin(th)],x,y,hd,s);   % nucleus
patch(ax,N(:,1),N(:,2),col*0.7,'EdgeColor','none','FaceAlpha',0.8);
end


