%% Root-Finding Methods: Bracketing and Open Methods
clear; clc;

f = @(x) x.^2 - 3.*x - 5;
df = @(x) 2.*x - 3;
tol = 1e-5;
max_iter = 50;

%% 1. Bisection Method on [3, 5]
xl = 3; xu = 5; xr_old = xl;
for iter = 1:max_iter
    xr = (xl + xu) / 2;
    ea = abs((xr - xr_old) / xr) * 100;
    if f(xl) * f(xr) < 0
        xu = xr;
    else
        xl = xr;
    end
    if iter > 1 && ea < tol, break; end
    xr_old = xr;
end
fprintf('Bisection Root: %.5f (iters: %d)\n', xr, iter);

%% 2. False-Position (Regula Falsi) on [3, 5]
xl = 3; xu = 5; xr_old = xl;
for iter = 1:max_iter
    xr = (xl * f(xu) - xu * f(xl)) / (f(xu) - f(xl));
    ea = abs((xr - xr_old) / xr) * 100;
    if f(xl) * f(xr) < 0
        xu = xr;
    else
        xl = xr;
    end
    if iter > 1 && ea < tol, break; end
    xr_old = xr;
end
fprintf('False-Position Root: %.5f (iters: %d)\n', xr, iter);

%% 3. Newton-Raphson starting at x0 = 4
x0 = 4;
for iter = 1:max_iter
    x1 = x0 - f(x0) / df(x0);
    ea = abs((x1 - x0) / x1) * 100;
    if ea < tol, break; end
    x0 = x1;
end
fprintf('Newton-Raphson Root: %.5f (iters: %d)\n', x1, iter);

%% 4. Secant Method with x_prev = 3, x_curr = 4
xp = 3; xc = 4;
for iter = 1:max_iter
    xn = xc - f(xc) * (xc - xp) / (f(xc) - f(xp));
    ea = abs((xn - xc) / xn) * 100;
    if ea < tol, break; end
    xp = xc; xc = xn;
end
fprintf('Secant Root: %.5f (iters: %d)\n', xn, iter);

%% 5. Simple Fixed-Point Iteration: g(x) = cos(x)
g = @(x) cos(x);
xf = 0;
for iter = 1:max_iter
    xf_next = g(xf);
    if abs((xf_next - xf) / xf_next) * 100 < tol, break; end
    xf = xf_next;
end
fprintf('Fixed-Point (cos(x)=x) Root: %.5f (iters: %d)\n', xf_next, iter);
