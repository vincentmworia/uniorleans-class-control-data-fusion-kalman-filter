function [xup,Gup]=EKalmanCorrection(x0,G0,y,Gbeta,C,dt,gg)
% Extended Kalman Filter  
    % correction
    S=C*G0*C'+Gbeta;     % covariance of innovation
    K=G0*C'*pinv(S);     %  Kalman  gain
  
    ytilde=y - gg(x0,dt); % innovation
   
    xup=x0+K*ytilde;     % Corrected Estimation   x(k,k)
    Gup=G0-K*C*G0;       % Covariance of Corrected Estimation  G(k,k)
    
end
