function [y d] = alignarray (x, ix, post, pre)
%ALIGNARRAY Align a 2-D array based on index
%   Y = ALIGNARRAY(X, IX) where X is an A x B matrix and IX is a vector of 
%   length A, returns a vector Y of the X values corresponding to column
%   indices IX. 
%   
%   Y = ALIGNARRAY(X, IX, N) returns a matrix containing values of X
%   corresponding to indices [IX:IX+N]. Y = ALIGN(X, IX, N, M) returns
%   indices [IX-M : IX+N].  
%
%   [Y D] = ALIGNARRAY(X, IX,...) returns a vector D containing the array
%   position of each column in Y relative to IX.
%
%   Paul Bays | paulbays.com | Licence GPL-2.0 | 2020-06-04

if nargin<3, post = 0; end
if nargin<4, pre = 0; end   

if ndims(x)>2
    error('Input array must be 2-dimensional');
    return;
end

if isrow(ix), ix = ix'; end

if size(ix,2)>1 || ndims(ix)>2
    error('Index must be 1-dimensional');
    return;
end

if length(ix)~=size(x,1)
    error('Index vector must have one entry per row in the array');
    return;
end

[n m]=size(x);

pad_x = [nan([n pre-(min(ix)-1)]) x nan([n post+max(ix)-m])]; % pad array with NaNs

len = pre + post + 1; % columns in output array
y = pad_x(sub2ind(size(pad_x), repmat([1:n]', 1, len), ix + [0:len-1]));

d = [-pre:post];
