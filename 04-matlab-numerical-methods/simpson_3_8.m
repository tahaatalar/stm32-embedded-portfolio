%% Composite Simpson 3/8 Rule
% I = (3h/8) * [f0 + 3*(terms whose index is not a multiple of 3)
%                  + 2*(interior terms whose index is a multiple of 3) + fn]
clear; clc;

f = @(x) exp(x);
a = 0;
b = 1;
n = 6;                      % Number of segments, must be a multiple of 3

if mod(n, 3) ~= 0
    error('Simpson 3/8 needs n to be a multiple of 3.');
end

h = (b - a) / n;
x = linspace(a, b, n + 1);
y = f(x);

% MATLAB index k holds node k-1
w = 3 * ones(1, n + 1);
w(1:3:end) = 2;
w([1 end]) = 1;

I = (3 * h / 8) * sum(w .* y);

exact_val  = exp(b) - exp(a);
true_error = abs((exact_val - I) / exact_val) * 100;

fprintf('Simpson 3/8 (n = %d): %.8f\n', n, I);
fprintf('Exact: %.8f | True Rel Error: %.6f%%\n', exact_val, true_error);
