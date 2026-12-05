function make_logo(outFile, sizePx, style)
%MAKE_LOGO  Save the lab logo (as on the website) as a PNG.
%   A leader (orange) and followers (white) moving together, linked by
%   interaction lines whose width falls with distance (closer follower =
%   stronger interaction = wider line).
%
%   make_logo                    -> saves logo.png (about 1200 x 1200 px) here
%   make_logo('mylogo.png', 600) -> custom file name and size
%   make_logo('logo_black.png', 1200, 'black')
%                                -> other versions: 'color' (default), 'white',
%                                   'black', 'lines', 'icon' (see draw_logo.m)
%
%   The drawing itself is in draw_logo.m (shared with make_letterhead_logo.m).
%
%   Collective & Nonlinear Dynamics Lab (Basak Lab)

here = fileparts(mfilename('fullpath'));
if nargin < 1 || isempty(outFile), outFile = fullfile(here, 'logo.png'); end
if nargin < 2 || isempty(sizePx), sizePx = 1200; end
if nargin < 3 || isempty(style), style = 'color'; end

figPx = 600;
fig = figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 figPx figPx], ...
             'Visible', 'off', 'InvertHardcopy', 'off');
ax = axes(fig, 'Position', [0 0 1 1]);
hold(ax, 'on'); axis(ax, 'equal'); axis(ax, 'off');
set(ax, 'YDir', 'reverse', 'XLim', [-50 50], 'YLim', [-50 50]);

draw_logo(ax, figPx / 100 * 0.75, style);   % 1 drawing unit -> points

dpi = round(sizePx / (figPx / get(0, 'ScreenPixelsPerInch')));
exportgraphics(ax, outFile, 'Resolution', dpi);
close(fig);
fprintf('Saved %s\n', outFile);
end
