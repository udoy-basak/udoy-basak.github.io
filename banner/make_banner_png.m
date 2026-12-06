function make_banner_png(outFile, withText, seconds)
%MAKE_BANNER_PNG  Still lab banner for the LinkedIn background photo.
%   make_banner_png                       -> linkedin_banner.png in this folder,
%                                            3168 x 792 px (LinkedIn's 1584 x 396
%                                            at double size, so it stays sharp),
%                                            with the lab name in the middle
%   make_banner_png('pic.png', false)     -> picture only, no text
%   make_banner_png('pic.png', true, 5)   -> show the scene after 5 s of motion
%                                            (a different moment)
%
%   Birds upper left, Dictyostelium cells lower left, text in the middle,
%   fish school upper right, locust band lower right, a solitary wave along
%   the bottom. Same scene as the moving background of the website.
%   Note: on LinkedIn (computer) the round profile photo covers the lower-left
%   corner of the banner.
%
%   Collective & Nonlinear Dynamics Lab (Basak Lab)

here = fileparts(mfilename('fullpath'));
if nargin < 1 || isempty(outFile), outFile = fullfile(here, 'linkedin_banner.png'); end
if nargin < 2 || isempty(withText), withText = true; end
if nargin < 3 || isempty(seconds), seconds = 2; end

W = 1584;  H = 396;                      % LinkedIn background photo size
scale = 2;                               % saved at double size

% text in the middle (edit here)
txt = struct('title', 'Collective & Nonlinear Dynamics Lab', ...
             'line1', 'Collective behaviour  ·  Information theory  ·  Nonlinear waves', ...
             'line2', 'Department of Mathematics, Pabna University of Science and Technology', ...
             'url',   'udoy-basak.github.io');
if ~withText, txt = []; end

st = banner_state(1);
for k = 1:round(seconds * 30), st = banner_step(st, 1/30); end
st.waveX = .5;                           % the solitary wave sits in the middle of the picture

[fig, ax] = banner_figure(W, H);
banner_draw(ax, st, W, H, txt);
% render at high resolution, then save at exactly (scale*W) x (scale*H) pixels
set(fig, 'PaperPositionMode', 'auto');
tmp = [tempname '.png'];
print(fig, tmp, '-dpng', sprintf('-r%d', round(scale * 1.5 * get(0, 'ScreenPixelsPerInch'))));
im = imread(tmp);  delete(tmp);
imwrite(imresize(im, [scale*H scale*W], 'lanczos3'), outFile);
close(fig);
fprintf('Saved %s\n', outFile);
end
