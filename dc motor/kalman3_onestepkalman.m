clc; clear;

% --- script part ---
y = [5;10;11;14;17];
C = [4 0; 10 1; 10 5; 13 5; 15 3];

xhat = [1; -1];
G_x  = 4*eye(2);
G_alpha = zeros(2);
G_beta  = 9;
A = eye(2);
u = zeros(2,1);

fprintf('k   y    x1_hat     x2_hat     trace(P)\n');
fprintf('----------------------------------------\n');

for k = 1:length(y)
    [xhat, G_x] = kalman(xhat, G_x, u, y(k), G_alpha, G_beta, A, C(k,:));
    fprintf('%d  %4.1f   %8.4f   %8.4f   %8.4f\n', k, y(k), xhat(1), xhat(2), trace(G_x));
end

disp('Final covariance P ='); disp(G_x);

% --- local function (must be at end of script) ---
function [x1,G1] = kalman(x0,G0,u,y,G_alpha,G_beta,A,C)
    S       = C*G0*C' + G_beta;
    K       = (G0*C') / S;
    y_tilde = y - C*x0;
    xup     = x0 + K*y_tilde;
    Gup     = G0 - K*C*G0;
    x1      = A*xup + u;
    G1      = A*Gup*A' + G_alpha;
end
