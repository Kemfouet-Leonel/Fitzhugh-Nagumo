clc
dt = .01;
T = 1/dt;
x=linspace(0,1,T);

%randn('state',100)
Br = randn(1,T+1);
p=1+sqrt(dt)*Br;
plot(x,p(1:T))