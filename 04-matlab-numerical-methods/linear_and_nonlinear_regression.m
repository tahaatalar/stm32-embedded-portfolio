%% Least-Squares Regression Models (Linearized, Multiple & Polynomial)
clear; clc;

%% 1. Saturation-Growth Rate Model: y = (A3 * x) / (B3 + x)
% Linearization: 1/y = a0 + a1*(1/x), where A3 = 1/a0, B3 = a1*A3
x_sat = [1 2 4 5];
y_sat = [2.0 2.5 4.0 5.0];
X_sat = 1 ./ x_sat;
Y_sat = 1 ./ y_sat;
p_sat = polyfit(X_sat, Y_sat, 1); % p_sat(1) = a1, p_sat(2) = a0
a1_sat = p_sat(1); a0_sat = p_sat(2);
A3 = 1 / a0_sat;
B3 = a1_sat * A3;
fprintf('Saturation Model: y = (%.4f*x)/(%.4f + x), y(3) = %.4f\n', A3, B3, (A3*3)/(B3+3));

%% 2. Power Equation: y = A2 * x^B2
% Linearization: log10(y) = a0 + a1*log10(x), where A2 = 10^a0, B2 = a1
x_pow = [1 2 5 10];
y_pow = [3.1 11.8 76.0 298.0];
p_pow = polyfit(log10(x_pow), log10(y_pow), 1);
A2 = 10^p_pow(2);
B2 = p_pow(1);
fprintf('Power Model: y = %.4f * x^%.4f, y(4) = %.4f\n', A2, B2, A2*(4^B2));

%% 3. Exponential Model: y = A1 * exp(B1 * x)
% Linearization: ln(y) = a0 + a1*x, where A1 = exp(a0), B1 = a1
x_exp = [1 2 3 4];
y_exp = [5.5 9.0 14.8 24.5];
p_exp = polyfit(x_exp, log(y_exp), 1);
A1 = exp(p_exp(2));
B1 = p_exp(1);
fprintf('Exponential Model: y = %.4f * exp(%.4f*x), y(2.5) = %.4f\n', A1, B1, A1*exp(B1*2.5));

%% 4. Multiple Linear Regression: y = a0 + a1*x1 + a2*x2
x1 = [1; 2; 3; 4];
x2 = [1; 1; 2; 0];
y_mlr = [6; 9; 13; 14];
X_mlr = [ones(size(x1)), x1, x2];
a_mlr = X_mlr \ y_mlr;
fprintf('Multiple Linear: y = %.4f + %.4f*x1 + %.4f*x2\n', a_mlr(1), a_mlr(2), a_mlr(3));

%% 5. 2nd-Order Polynomial Regression: y = a0 + a1*x + a2*x^2
x_poly = [0 1 2 3 4];
y_poly = [3.1 4.4 8.1 13.4 21.0];
p_poly = polyfit(x_poly, y_poly, 2); % Returns [a2 a1 a0]
fprintf('Polynomial (2nd order): y = %.4f + %.4f*x + %.4f*x^2\n', p_poly(3), p_poly(2), p_poly(1));
