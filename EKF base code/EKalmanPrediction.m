function [x1,G1]=EKalmanPrediction(xup,Gup,u,Galpha,A,dt,ff)
% Extended Kalman Filter  
    % prediction
    x1=ff(xup,u,dt);  % Computed Estimation   x(k,k-1)
    G1=A*Gup*A'+Galpha; % Covariance matrix for Computed Estimation  G(k,k-1)
end
