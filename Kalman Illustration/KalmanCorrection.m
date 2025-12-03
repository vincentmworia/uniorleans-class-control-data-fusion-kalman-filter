function [xup,Gup]=KalmanCorrection(x0,G0,y,Gbeta,C);
% Extended Kalman Filter  
    % correction
C
G0
Gbeta

    S=C*G0*C'+Gbeta     % covariance innovation
    K=G0*C'*pinv(S)     % gain de Kalman
   
    
    ytilde=y - C*x0; % innovation
   
    xup=x0+K*ytilde;     % estimation corrigée  x(k,k)
    Gup=G0-K*C*G0;       % variance de l'estimation corrigée G(k,k)
    
    
  
end
