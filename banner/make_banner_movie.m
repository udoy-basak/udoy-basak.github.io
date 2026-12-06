function make_banner_movie(outFile, seconds, withText, W, H)
%MAKE_BANNER_MOVIE  Moving lab banner as an MP4 movie.
%   make_banner_movie                       -> lab_banner_movie.mp4 in this folder,
%                                              12 s, 30 frames/s, 1584 x 396 px,
%                                              with the lab name in the middle
%   make_banner_movie('m.mp4', 20)          -> 20 seconds long
%   make_banner_movie('m.mp4', 12, false)   -> picture only, no text
%   make_banner_movie('m.mp4', 12, true, 1920, 480)   -> other size
%
%   Use it for the LinkedIn "Featured" section, a post, or slides. (LinkedIn's
%   background photo itself can only be a still picture: see make_banner_png.)
%   The website does not need the movie: its home page draws the same scene
%   live in the browser (assets/js/site.js), which is sharper and lighter.
%
%   Collective & Nonlinear Dynamics Lab (Basak Lab)

here = fileparts(mfilename('fullpath'));
if nargin < 1 || isempty(outFile), outFile = fullfile(here, 'lab_banner_movie.mp4'); end
if nargin < 2 || isempty(seconds), seconds = 12; end
if nargin < 3 || isempty(withText), withText = true; end
if nargin < 4 || isempty(W), W = 1584; end
if nargin < 5 || isempty(H), H = 396; end
fps = 30;

txt = struct('title', 'Collective & Nonlinear Dynamics Lab', ...
             'line1', 'Collective behaviour  ·  Information theory  ·  Nonlinear waves', ...
             'line2', 'Department of Mathematics, Pabna University of Science and Technology', ...
             'url',   'udoy-basak.github.io');
if ~withText, txt = []; end

st = banner_state(1);
for k = 1:60, st = banner_step(st, 1/fps); end          % start with everything already moving

[fig, ax] = banner_figure(W, H);
vw = VideoWriter(outFile, 'MPEG-4');
vw.FrameRate = fps;  vw.Quality = 95;
open(vw);
n = round(seconds * fps);
for k = 1:n
    banner_draw(ax, st, W, H, txt);
    drawnow;
    fr = getframe(fig);
    writeVideo(vw, imresize(fr.cdata, [H W]));
    st = banner_step(st, 1/fps);
    if mod(k, fps) == 0, fprintf('  %d / %d s\n', k / fps, seconds); end
end
close(vw);
close(fig);
fprintf('Saved %s\n', outFile);
end
