function F = F_fun(f, xhat)

ddf = circgradient(circgradient(log(f),xhat),xhat);
F = sum(f.*ddf)*2*pi/length(xhat);


