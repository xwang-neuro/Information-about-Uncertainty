function [Y M] = randmax(X)
% RANDMAX Finds maxima, choosing randomly if more than one
%   Returns indices of the maximum values in each column of X. If there is
%   more than one maximal element, the index of a randomly-chosen maximal
%   element is returned. [Y M] = RANDMAX(X) returns the maximum value in
%   M.

M = max(X);
f = X==repmat(max(X),size(X,1),1);
s = sum(f); c = cumsum(f);
r = ceil(rand(1,size(X,2)).*s);
Y = zeros(1,size(X,2));
for i=1:size(X,1)
    Y(c(i,:)==r & Y==0)=i;
end