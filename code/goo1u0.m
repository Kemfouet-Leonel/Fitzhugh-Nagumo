function w=goo1u0(x,y)
pi2 = 2*pi;
%w = 40*(x.^2).*((1-x).^2) - 40*y.*(1-y).*(1+6*x.^2-6*x) + 2*(2*y-1);
w = -pi2*pi2*sin(pi2*y).*(2*cos(pi2*x)-1)+pi2*pi2*sin(pi2*x);
