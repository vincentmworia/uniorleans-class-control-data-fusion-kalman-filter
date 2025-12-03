function [y]=gg(x0,dt)
% Nonlinear Output Equation 
% to be tuned by the user

    C =[1 0 0 0 0 0 0; 
        0 1 0 0 0 0 0;
        0 0 1 0 0 0 0;
        0 0 0 1 0 0 0;
        0 0 0 0 1 0 0];
    
%     C =[1 0 0 0 0 0 0; 
%         0 1 0 0 0 0 0];
    
    y= C * x0;
end
