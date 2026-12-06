function [fig, ax] = banner_figure(W, H)
%BANNER_FIGURE  Hidden figure of W x H pixels with axes in pixel units, y down.
%   Used by make_banner_png.m and make_banner_movie.m.
fig = figure('Units', 'pixels', 'Position', [40 40 W H], 'Color', [11 25 49]/255, ...
             'Visible', 'off', 'InvertHardcopy', 'off', 'MenuBar', 'none', 'ToolBar', 'none');
ax = axes(fig, 'Units', 'normalized', 'Position', [0 0 1 1]);
set(ax, 'XLim', [0 W], 'YLim', [0 H], 'YDir', 'reverse', 'Visible', 'off', 'Clipping', 'on');
hold(ax, 'on');
end
