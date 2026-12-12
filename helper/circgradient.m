function g = circgradient(y, x, ycirc)
% CIRCGRADIENT Approximate gradient in circular space.
%   G = CIRCGRADIENT(Y, X, Y_CIRCULAR) returns a numerical approximation to the
%   gradient dY/dX, where X defines a circular space in the range -PI to
%   PI. If Y is a matrix, the gradient is calculated separately for each
%   column. The optional parameter Y_CIRCULAR (default=false) should be set
%   to true if Y is also a circular variable.
%
% Paul Bays | paulbays.com | Licence GPL-2.0 | 2019-01-07

if nargin < 3, ycirc = false; end

if ndims(y)>2, error('Input cannot have more than 2 dimensions'); return; end;
if isrow(y), y = y'; end

if nargin<2, x = repmat(circspace(size(y,1))',1,size(y,2)); end
if isrow(x), x = x'; end

if size(y,1)~=size(x,1), error('Input dimensions must match'); return; end;

n = size(x,1);

xx = [x(end); x; x(1)];
yy = [y(end,:); y; y(1,:)];

dy = yy(3:n+2,:) - yy(1:n,:);
dx = xx(3:n+2,:) - xx(1:n,:);

if ycirc
    g = wrap(dy) ./ wrap(dx);
else
    g = dy ./ wrap(dx);
end