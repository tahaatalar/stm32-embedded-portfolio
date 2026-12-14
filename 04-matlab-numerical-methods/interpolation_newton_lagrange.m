%% Newton Divided-Difference and Lagrange Interpolation
clear; clc;

x = [1 3 4];
y = [2 10 17];
x_eval = 3.5;
n = length(x);

%% 1. Newton Divided-Difference Table
dd = zeros(n, n);
dd(:, 1) = y(:);
for j = 2:n
    for i = 1:(n - j + 1)
        dd(i, j) = (dd(i+1, j-1) - dd(i, j-1)) / (x(i+j-1) - x(i));
    end
end

b = dd(1, :); % Newton coefficients [b0, b1, b2]
y_newton = b(1);
prod_term = 1;
for j = 2:n
    prod_term = prod_term * (x_eval - x(j-1));
    y_newton = y_newton + b(j) * prod_term;
end

%% 2. Lagrange Interpolation
y_lagrange = 0;
for i = 1:n
    L = 1;
    for j = 1:n
        if j ~= i
            L = L * (x_eval - x(j)) / (x(i) - x(j));
        end
    end
    y_lagrange = y_lagrange + L * y(i);
end

fprintf('Newton f(%.2f) = %.4f | Lagrange f(%.2f) = %.4f\n', x_eval, y_newton, x_eval, y_lagrange);
