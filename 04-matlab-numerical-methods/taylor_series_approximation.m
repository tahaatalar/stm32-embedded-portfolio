%% 3rd-Order Taylor Series Approximation for f(x) = ln(x)
clear; clc;

xi = 1.425;   % Base point
x  = 2.685;   % Target point
h  = x - xi;

% Exact derivatives of ln(x) at xi
f0 = log(xi);
f1 = 1 / xi;
f2 = -1 / (xi^2);
f3 = 2 / (xi^3);

approx_3rd = f0 + f1*h + (f2/2)*(h^2) + (f3/6)*(h^3);
exact_val  = log(x);
true_error = abs((exact_val - approx_3rd) / exact_val) * 100;

fprintf('3rd-Order Taylor Approx: %.6f\n', approx_3rd);
fprintf('Exact ln(%.3f): %.6f | True Rel Error: %.2f%%\n', x, exact_val, true_error);
