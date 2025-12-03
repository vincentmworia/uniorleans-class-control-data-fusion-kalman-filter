function [x1,G1]=KalmanPrediction(xup,Gup,u,Galpha,A);
% Extended Kalman Filter  
    % prediction
    x1=A*xup+u  % estimation prédite  x(k,k-1)
    G1=A*Gup*A'+Galpha; % variance de l'estimation prédite G(k,k-1)
end
