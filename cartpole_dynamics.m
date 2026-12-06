
function dx = cartpole_dynamics(t,state,p)

x_dot = state(2);
theta = state(3);
theta_dot = state(4);

M = p.M;
m = p.m;
l = p.l;
g = p.g;
b = p.b;
I = p.I;

u = 0;

if t >= 2 && t <= 2.1
    disturbance = 1.0;
else
    disturbance = 0;
end

F = u + disturbance;

A = [M + m,          m*l*cos(theta);
    m*l*cos(theta), I + m*l^2];

rhs = [F - b*x_dot + m*l*theta_dot^2*sin(theta);
    m*g*l*sin(theta)];

acc = A \ rhs;

x_ddot = acc(1);
theta_ddot = acc(2);

dx = [x_dot;
    x_ddot;
    theta_dot;
    theta_ddot];

end
