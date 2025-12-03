function [x1,G1] = kalman(x0,G0,u,y,G_alpha,G_beta,A,C)
    S      = C*G0*C' + G_beta;        % innovation covariance  Sk
    K      = G0*C' / S;               % Kalman gain           Kk  (= G0*C'*inv(S))
    y_tilde= y - C*x0;                % innovation            ỹk
    xup    = x0 + K*y_tilde;          % corrected state       x̂k|k
    Gup    = G0 - K*C*G0;             % corrected covariance  Γk|k
    x1     = A*xup + u;               % predicted next state  x̂k+1|k
    G1     = A*Gup*A' + G_alpha;      % predicted next cov    Γk+1|k
end


y=[5;10 ;11;14 ;17] ;
C=[4 0 ;10 1 ;10 5; 13 5;15 3]
xhat=[1 ;- 1];
G_x=4*eye(2,2);
G_alpha=zeros(2,2);
G_beta=9 ;
A=eye(2,2);
u=zeros(2,1);
for k=1 :5,
[xhat, G_x]=kalman(xhat,G_x,u,y(k),G_alpha,G_beta,A,C(k,:));
end ;

