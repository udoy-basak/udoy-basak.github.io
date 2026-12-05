function make_letterhead_logo(outBase, sizePx)
%MAKE_LETTERHEAD_LOGO  Badge version of the lab logo for a letter pad,
%   posters or slides: the logo in the centre, the lab name curved around
%   the top and "BASAK LAB · PUST" curved around the bottom.
%
%   make_letterhead_logo                  -> letterhead_logo.png (about 2400 px)
%                                            and letterhead_logo.pdf, in this folder
%   make_letterhead_logo('badge', 1200)   -> badge.png / badge.pdf, about 1200 px
%
%   For Word: Insert > Pictures > letterhead_logo.png, then resize.
%   About 2.5-3 cm wide looks right in the corner of a letter pad.
%
%   Mathematical Biology & Complex Systems Lab (Basak Lab)

here = fileparts(mfilename('fullpath'));
if nargin < 1 || isempty(outBase), outBase = fullfile(here, 'letterhead_logo'); end
if nargin < 2 || isempty(sizePx), sizePx = 2400; end

%% ---------------- text and style (edit here) ----------------
topText    = 'MATHEMATICAL BIOLOGY & COMPLEX SYSTEMS LAB';
bottomText = ['BASAK LAB  ' char(183) '  PUST'];
textColor  = [28 90 65] / 255;           % dark forest green (#1c5a41)
ringColor  = [28 90 65] / 255;
dotColor   = [239 155 45] / 255;         % orange, as the leader (#ef9b2d)
fontName   = 'Georgia';                  % any installed font, e.g. 'Arial'
maxTopSpan = 200;                        % degrees the top text may cover
textRadius = 61;                         % radius of the text line
outerR     = 73;   innerR = 51.5;        % outer and inner rings

%% ---------------- figure ----------------
figPx = 900;  span = 150;                % axes show -75 .. 75
fig = figure('Color', 'w', 'Units', 'pixels', 'Position', [50 50 figPx figPx], ...
             'Visible', 'off', 'InvertHardcopy', 'off');
ax = axes(fig, 'Position', [0 0 1 1]);
hold(ax, 'on'); axis(ax, 'equal'); axis(ax, 'off');
set(ax, 'YDir', 'reverse', 'XLim', [-75 75], 'YLim', [-75 75]);
pt = figPx / span * 0.75;                % 1 drawing unit -> points

% the logo itself (radius 48), same as the website
draw_logo(ax, pt);

% rings
th = linspace(0, 2*pi, 721);
plot(ax, outerR*cos(th), outerR*sin(th), 'Color', ringColor, 'LineWidth', 1.6*pt);
plot(ax, innerR*cos(th), innerR*sin(th), 'Color', ringColor, 'LineWidth', 0.8*pt);

% font size: as large as fits, so the top text covers at most maxTopSpan degrees
fontUnits = 7.5;
topSpan = arcSpan(ax, topText, textRadius, fontUnits*pt, fontName, 1.06);
if topSpan > maxTopSpan
    fontUnits = fontUnits * maxTopSpan / topSpan;
end
topSpan = arcText(ax, topText,    textRadius,  90, 'top',    fontUnits*pt, fontName, textColor, 1.06);
botSpan = arcText(ax, bottomText, textRadius, 270, 'bottom', fontUnits*pt, fontName, textColor, 1.25);

% two small dots in the gaps between the top and bottom text
mid = (botSpan - topSpan) / 4;           % angle of the right-hand gap centre
for phi = [mid, 180 - mid]
    rectangle(ax, 'Position', [textRadius*cosd(phi)-1.6, -textRadius*sind(phi)-1.6, 3.2, 3.2], ...
              'Curvature', [1 1], 'FaceColor', dotColor, 'EdgeColor', 'none');
end

%% ---------------- save ----------------
dpi = round(sizePx / (figPx / get(0, 'ScreenPixelsPerInch')));
exportgraphics(ax, [outBase '.png'], 'Resolution', dpi);
exportgraphics(ax, [outBase '.pdf'], 'ContentType', 'auto', 'Resolution', 600);
close(fig);
fprintf('Saved %s.png and %s.pdf\n', outBase, outBase);
end

% ===================================================================
function spanDeg = arcSpan(ax, str, r, fontPt, fontName, tracking)
% angle (degrees) the string will cover on a circle of radius r
w = charWidths(ax, str, fontPt, fontName) * tracking;
spanDeg = sum(w) / r * 180 / pi;
end

function spanDeg = arcText(ax, str, r, centreDeg, where, fontPt, fontName, color, tracking)
% write STR along a circle of radius r, centred at angle centreDeg
% (screen angle: 90 = top, 270 = bottom). 'top' reads clockwise over the
% top; 'bottom' reads anticlockwise along the bottom, so both are upright.
w = charWidths(ax, str, fontPt, fontName) * tracking;
dAng = w / r * 180 / pi;                 % angle used by each character
spanDeg = sum(dAng);
if strcmp(where, 'top')
    phi = centreDeg + spanDeg/2;  step = -1;  rotOff = -90;
else
    phi = centreDeg - spanDeg/2;  step = +1;  rotOff = -270;
end
for k = 1:numel(str)
    c = phi + step * dAng(k)/2;          % centre angle of this character
    if str(k) ~= ' '
        text(ax, r*cosd(c), -r*sind(c), str(k), 'FontName', fontName, 'FontSize', fontPt, ...
             'FontWeight', 'bold', 'Color', color, 'Rotation', c + rotOff, ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
    end
    phi = phi + step * dAng(k);
end
end

function w = charWidths(ax, str, fontPt, fontName)
% width of each character in data units (spaces = half the width of 'N')
w = zeros(1, numel(str));
for k = 1:numel(str)
    ch = str(k);  if ch == ' ', ch = 'N'; end
    t = text(ax, 0, 0, ch, 'FontName', fontName, 'FontSize', fontPt, 'FontWeight', 'bold', 'Units', 'data');
    e = get(t, 'Extent');  delete(t);
    w(k) = e(3) * (1 - 0.5*(str(k) == ' '));
end
end
