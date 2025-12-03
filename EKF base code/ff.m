function x1=ff(x0,command,dt)
% Nonlinear State Equation     x1=ff(x0);
% to be tuned by the user    

    x1 = x0;
    x1(1)=x0(1) + dt*x0(4)*cos(x0(3));
    x1(2)=x0(2) + dt*x0(4)*sin(x0(3));
    x1(3)=x0(3) + dt*x0(5);
    x1(4)=x0(4) + dt*x0(6);
    x1(5)=x0(5) + dt*x0(7);
    x1(6)=x0(6) + dt*command(1);
    x1(7)=x0(7) + dt*command(2);
end
