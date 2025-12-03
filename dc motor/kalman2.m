%% Data (linear system example from your slides)
y  = [8; 7; 0];
C  = [2 3;
      3 2;
      1 -1];

xbar  = [0; 0];                    % prior mean
Gx    = diag([1000 1000]);         % prior covariance (very uncertain)
Gbeta = diag([1 4 4]);             % measurement noise (eqn 1 more precise)

%% Kalman / BLUE update
y_tilde = y - C*xbar;              % innovation
Gy      = C*Gx*C.' + Gbeta;        % innovation covariance
K       = (Gx*C.')/Gy;             % Kalman gain (avoid inv())
xhat    = xbar + K*y_tilde;        % posterior mean
Geps    = Gx - K*C*Gx;             % posterior covariance

fprintf('xhat = [%.4f; %.4f]\n', xhat);
disp('Prior cov Gx =');  disp(Gx);
disp('Posterior cov Geps ='); disp(Geps);
fprintf('trace(Gx)=%.3f,  trace(Geps)=%.3f\n', trace(Gx), trace(Geps));
fprintf('det(Gx)=%.3e,    det(Geps)=%.3e\n', det(Gx), det(Geps));

%% Plot 1-sigma ellipses in x-space (prior vs posterior)
figure; hold on; axis equal; grid on;
plot_cov_ellipse(xbar, Gx,   1, '-', 'Prior 1σ');
plot_cov_ellipse(xhat, Geps, 1, '-', 'Posterior 1σ');
xlabel('x_1'); ylabel('x_2'); title('Uncertainty shrink in x-space');
legend('Location','best'); box on;

%% ---- helper: covariance ellipse ----
function h = plot_cov_ellipse(mu,Sigma,nsig,ls,labeltxt)
    % nsig = 1 for 1σ, 2 for 2σ, etc.
    if nargin<3, nsig = 1; end
    if nargin<4, ls = '-'; end
    if nargin<5, labeltxt = ''; end
    % eigen-decomposition
    [V,D] = eig((Sigma+Sigma.')/2);    % symmetrize for safety
    s = linspace(0,2*pi,200);
    % ellipse: mu + nsig*V*sqrt(D)*[cos; sin]
    pts = (V*sqrt(D))*[cos(s); sin(s)];
    pts = nsig*pts + mu;               % shift to mean
    h = plot(pts(1,:), pts(2,:), ls, 'LineWidth', 1.8);
    if ~isempty(labeltxt), set(h,'DisplayName',labeltxt); end
end
