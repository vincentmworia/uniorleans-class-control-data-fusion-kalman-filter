% Master MARS S3 Fusion de données
% nacim.ramdani@univ-orleans.fr
%
% 
% 
% version :  Prediction and Correction are separated  

close all;
clear all; 

A0 = [0.5 0; 0 1];
A1 = [1 -1; 1 1];
A2 = [1  -1; 1  1];

u0 = [8 ; 16]; 
u1 = [-6; -18]; 
u2 = [32; -8];

C0 = [1 1];
C1 = C0;
C2 = C0; 

y0 = 7; 
y1 = 30; 
y2 = -6;

Galpha = eye(2,2); % Process noise covariance
Gbeta = eye(1,1); % Measurement noise covariance
x0 = [0 ; 0];   % initial guess
G0 = 100*eye(2,2);  % initial covariance


figure(1);
hold on; 
axis equal;

eta=0.9;
% Initial State
Draw_Ellipse(x0, G0, eta); pause(1);

[xup,Gup]=KalmanCorrection(x0,G0,y0,Gbeta,C0);         %Correction
Draw_Ellipse(xup, Gup, eta);pause(1); % after correction
    
[x1,G1]  =KalmanPrediction(xup,Gup,u0,Galpha,A0);   %Prediction    
Draw_Ellipse(x1, G1, eta);pause(1);  %first prediction
  
x0=x1;
G0=G1;
[xup,Gup]=KalmanCorrection(x0,G0,y1,Gbeta,C1);      %Correction
Draw_Ellipse(xup, Gup, eta);pause(1);
    
[x1,G1]  =KalmanPrediction(xup,Gup,u1,Galpha,A1);   %Prediction    
Draw_Ellipse(x1, G1, eta);pause(1);
  
x0=x1;
G0=G1;
[xup,Gup]=KalmanCorrection(x0,G0,y2,Gbeta,C2);         %Correction
Draw_Ellipse(xup, Gup, eta);pause(1);
 
[x1,G1]  =KalmanPrediction(xup,Gup,u2,Galpha,A2);   %Prediction    
Draw_Ellipse(x1, G1, eta);pause(1);
 
 %%%