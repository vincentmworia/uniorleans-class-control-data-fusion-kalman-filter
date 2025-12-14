clc;
clear;

y=[5;10;8;14;17];        % Measurements of angular speed Ω (rad/s)
C=[4 0;10 1;10 5;13 5;15 3];  % Design matrix built from U (voltage) and Tr (torque)
xbar=[1;-1];              % Prior estimate of parameters x = [x1; x2]
G_x=4*eye(2,2);           % Prior covariance of x (uncertainty on parameters)
G_Beta=9*eye(5,5);        % Measurement noise covariance (variance = 9 for all measurements)

ytilde=y-C*xbar;          % Innovation: how much y differs from model with prior
G_y=C*G_x*C'+G_Beta;      % Innovation covariance: combines model & measurement uncertainty
K=G_x*C'*inv(G_y);        % Kalman gain: tells how much to correct the prior
xhat=xbar+K*ytilde;       % Updated (posterior) estimate of x
G_eps=G_x-K*C*G_x;        % Error covariance of the estimate