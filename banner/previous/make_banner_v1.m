% LinkedIn banner for the Collective & Nonlinear Dynamics Lab (1584 x 396 px)
rng(7);
W = 1584; H = 396;
f = figure('Units','pixels','Position',[50 50 W H],'Color',[0.04 0.07 0.14], ...
           'Visible','off','InvertHardcopy','off');
ax = axes(f,'Units','normalized','Position',[0 0 1 1]); hold(ax,'on');
axis(ax,[0 W 0 H]); axis(ax,'off'); set(ax,'Color','none');

% background gradient
[gx,gy] = meshgrid(linspace(0,1,400), linspace(0,1,100));
c1 = [0.03 0.06 0.13]; c2 = [0.06 0.17 0.30];
t = 0.65*gx + 0.35*gy;
img = zeros(100,400,3);
for k = 1:3, img(:,:,k) = c1(k) + (c2(k)-c1(k))*t; end
image(ax,[0 W],[0 H],img); set(ax,'YDir','normal');

% viridis-like colours
V = [68 1 84; 59 82 139; 33 145 140; 94 201 98; 253 231 37]/255;
cmap = interp1(linspace(0,1,5), V, linspace(0,1,256));

% swarm 1: a milling school (rotating ring) on the left/centre
N1 = 260; cx = 520; cy = 205; R = 120 + 38*randn(N1,1);
th = 2*pi*rand(N1,1);
x1 = cx + R.*cos(th); y1 = cy + 0.72*R.*sin(th);
h1 = th + pi/2 + 0.15*randn(N1,1);
% swarm 2: a polarised flock streaming to the upper right
N2 = 200; x2 = 760 + 820*rand(N2,1);
y2 = 95 + 0.04*(x2-760) + 28*randn(N2,1);
h2 = atan2(0.04,1) + 0.18*randn(N2,1);
% sparse background agents
N3 = 160; x3 = W*rand(N3,1); y3 = H*rand(N3,1); h3 = 2*pi*rand(N3,1);

X = [x1;x2;x3]; Y = [y1;y2;y3]; Hh = [h1;h2;h3];
A = [0.85*ones(N1+N2,1); 0.30*ones(N3,1)];
L = [11*ones(N1+N2,1); 7*ones(N3,1)];
for i = 1:numel(X)
    if X(i) < 0 || X(i) > W || Y(i) < 0 || Y(i) > H, continue; end
    if X(i) > 880 && Y(i) > 160, continue; end      % keep the text area clean
    ci = cmap(1+round(255*mod(Hh(i),2*pi)/(2*pi)),:);
    % small "fish": a line with a dot head
    xe = X(i) + L(i)*cos(Hh(i)); ye = Y(i) + L(i)*sin(Hh(i));
    plot(ax,[X(i) xe],[Y(i) ye],'-','Color',[ci A(i)],'LineWidth',1.6);
    plot(ax,xe,ye,'.','Color',ci,'MarkerSize',8);
end

% soliton-like wave along the bottom
xs = linspace(0,W,1200);
ys = 22 + 42*sech((xs-1250)/55).^2 + 3*sin(xs/45);
plot(ax,xs,ys,'-','Color',[0.99 0.80 0.25 0.85],'LineWidth',2);

% text block (right side; the profile photo covers the bottom-left)
text(ax,1545,300,'Collective & Nonlinear Dynamics Lab', 'Color','w', ...
     'FontName','Segoe UI','FontSize',27,'FontWeight','bold','HorizontalAlignment','right');
text(ax,1545,252,'Collective behaviour  \cdot  Information theory  \cdot  Nonlinear waves', ...
     'Color',[0.80 0.90 1.00],'FontName','Segoe UI','FontSize',15,'HorizontalAlignment','right');
text(ax,1545,215,'Pabna University of Science and Technology', ...
     'Color',[0.80 0.90 1.00],'FontName','Segoe UI','FontSize',13,'HorizontalAlignment','right');
text(ax,1545,180,'udoy-basak.github.io', 'Color',[0.99 0.80 0.25], ...
     'FontName','Segoe UI','FontSize',14,'FontWeight','bold','HorizontalAlignment','right');

out = fullfile(fileparts(mfilename('fullpath')),'linkedin_banner.png');
fr = getframe(f); im = imresize(fr.cdata,[H W]); imwrite(im,out);
fprintf('saved %s\n', out);
close(f);
