function Draw_Ellipse(wbar, Gw, eta);
% draw confidence ellipsoide with probability eta
s=0:0.01:2*pi;

size(wbar)
size(ones(size(s)))

w=wbar*ones(size(s))+sqrtm(-2*log(1-eta)*Gw)*[cos(s);sin(s)];
plot(w(1,:),w(2,:));
plot(wbar(1),wbar(2),"+")

