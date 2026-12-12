function plotColorLine(x, y, c, cmapName)
% plotColorLine - Plot a 2D line with color varying along its length
% Usage:
%   plotColorLine(x, y)               % colors based on y, uses 'jet'
%   plotColorLine(x, y, c)           % colors based on custom c
%   plotColorLine(x, y, c, cmapName) % custom color data and colormap
%
% Inputs:
%   x        - x data
%   y        - y data
%   c        - (optional) color data (same length as x and y)
%   cmapName - (optional) colormap name, e.g., 'jet', 'parula', 'hot'

    % Input checks
    if nargin < 3 || isempty(c)
        c = y;  % default: color by y
    end
    if nargin < 4
        cmapName = 'jet';  % default colormap
    end
    if ~isvector(x) || ~isvector(y) || ~isvector(c)
        error('x, y, and c must be vectors of the same length.');
    end
    if length(x) ~= length(y) || length(x) ~= length(c)
        error('x, y, and c must be the same length.');
    end

    % Prepare data
    x = x(:)';
    y = y(:)';
    c = c(:)';

    % Create colored line using surface
    surface([x; x], [y; y], zeros(2, length(x)), [c; c], ...
        'FaceColor', 'none', ...
        'EdgeColor', 'interp', ...
        'LineWidth', 2);

    colormap(cmapName);
end
