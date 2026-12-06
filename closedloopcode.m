clc;
clear;
close all;

M = 1.0;
m = 0.2;
l = 0.5;
g = 9.81;
b = 0.1;
I = 0.006;

denom = I*(M+m)+M*m*l^2; 

A = [0      1              0           0;
    0 -(I+m*l^2)*b/denom  (m^2*g*l^2)/denom   0;
    0      0              0           1;
    0 -(m*l*b)/denom       m*g*l*(M+m)/denom  0];
B = [     0;
    (I+m*l^2)/denom;
    0;
    m*l/denom];
C = [1 0 0 0;
    0 0 1 0];
D = [0;
    0];

co = ctrb(A, B);
controllability = rank(co); %controllability = 4; 4 = rank(A) 

Q = C'*C;
Q(1,1) = 5000;
Q(3,3) = 100;
R = 1;
K = lqr(A,B,Q,R); %K = [-70.17 -46.16; 158.95 37.4];

Ac = (A-B*K);
Bc = B;
Cc = C;
Dc = D;

states = {'x' 'x_dot' 'theta' 'theta_dot'};
inputs = {'r'};
outputs = {'x'; 'theta'};

sys_cl = ss(Ac,Bc,Cc,Dc,'statename',states,'inputname',inputs,'outputname',outputs);
t = 0:0.01:3;
r =0.2*ones(size(t));
[y,t,x]=lsim(sys_cl,r,t);
[AX,H1,H2] = plotyy(t,y(:,1),t,y(:,2),'plot');
set(get(AX(1),'Ylabel'),'String','Cart position (m)');
set(get(AX(2),'Ylabel'),'String','Pendulum angle (radians)');
title('Inverted Pendulum - Closed-Loop Response');
