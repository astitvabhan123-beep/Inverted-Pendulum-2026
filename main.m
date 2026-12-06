
clc;
clear;
close all;

p.M = 1.0;
p.m = 0.2;
p.l = 0.5;
p.g = 9.81;
p.b = 0.1;
p.I = 0.006;

theta_initial = deg2rad(5);

initial_state = [0;
    0;
    theta_initial;
    0];

tspan = [0 3];

options = odeset('RelTol',1e-7,'AbsTol',1e-9);

[t, states] = ode45( ...
    @(t,state) cartpole_dynamics(t,state,p), ...
    tspan, initial_state, options);

x = states(:,1);
x_dot = states(:,2);
theta = states(:,3);
theta_dot = states(:,4);

fprintf('\nOPEN-LOOP CART-POLE SIMULATION\n');

fprintf('Initial angle: %.2f degrees\n', ...
    rad2deg(theta_initial));

fprintf('Final cart position: %.4f m\n',x(end));

fprintf('Final pendulum angle: %.2f degrees\n', ...
    rad2deg(theta(end)));

fprintf('Maximum absolute angle: %.2f degrees\n', ...
    max(abs(rad2deg(theta))));

plot_results(t,states);

animate_cartpole(t,states,p);
