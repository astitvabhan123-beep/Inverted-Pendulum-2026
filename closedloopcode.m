clc;
clear;
close all;

p.M = 1.0;
p.m = 0.2;
p.l = 0.5;
p.g = 9.81;
p.b = 0.1;
p.I = 0.006;

denom = p.I*(p.M+p.m)+p.M*p.m*p.l^2; 

A = [0      1              0           0;
    0 -(p.I+p.m*p.l^2)*p.b/denom  (p.m^2*p.g*p.l^2)/denom   0;
    0      0              0           1;
    0 -(p.m*p.l*p.b)/denom       p.m*p.g*p.l*(p.M+p.m)/denom  0];
B = [     0;
    (p.I+p.m*p.l^2)/denom;
    0;
    p.m*p.l/denom];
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
x0 = [0; 0; deg2rad(5); 0];
[y, tOut, x] = initial(sys_cl, x0, t);

figure('Name','Closed Loop Cart-Pole Results', ...
    'Color','b');

subplot(2,2,1);
plot(t, x(:,1), 'LineWidth',1.8);
grid on;
xlabel('Time (s)');
ylabel('x (m)');
title('Cart Position');

subplot(2,2,2);
plot(t, x(:,2), 'LineWidth', 1.8);
grid on;
xlabel('Time (s)');
ylabel('x_dot (m/s)');
title('Cart Velocity');

subplot(2,2,3);
plot(t, x(:,3), 'LineWidth', 1.8);
grid on;
xlabel('Time (s)');
ylabel('theta (rad)');
title('Pole Angle');

subplot(2, 2, 4);
plot(t, x(:,4), 'LineWidth', 1.8);
grid on;
xlabel('Time (s)');
ylabel('theta_dot (rad/s)');
title('Pole Angular Velocity');

ax = findall(gcf, 'Type', 'axes');

for k = 1:length(ax)
    ax(k).Color = 'w';
    ax(k).XColor = 'k';
    ax(k).YColor = 'k';
    ax(k).Title.Color = 'k';
    ax(k).XLabel.Color = 'k';
    ax(k).YLabel.Color = 'k';
    ax(k).FontSize = 12;
    ax(k).FontWeight = 'bold';
    ax(k).GridColor = [0.5 0.5 0.5];
end

set(findall(gcf, 'Type', 'text'), 'Color', 'k');
set(findall(gcf, 'Type', 'line'), 'LineWidth', 2);

animate_cartpole(t,x, p);
