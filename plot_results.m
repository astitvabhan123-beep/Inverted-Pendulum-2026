
function plot_results(t,states)

x = states(:,1);
x_dot = states(:,2);

theta = rad2deg(states(:,3));
theta_dot = rad2deg(states(:,4));

figure('Name','Open Loop Cart-Pole Results', ...
    'Color','w');

subplot(2,2,1);

plot(t,theta,'LineWidth',1.8);

grid on;

xlabel('Time (s)');
ylabel('Angle (degrees)');

title('Pendulum Angular Displacement');

subplot(2,2,2);

plot(t,x,'LineWidth',1.8);

grid on;

xlabel('Time (s)');
ylabel('Position (m)');

title('Cart Position');

subplot(2,2,3);

plot(t,theta_dot,'LineWidth',1.8);

grid on;

xlabel('Time (s)');
ylabel('Angular Velocity (deg/s)');

title('Pendulum Angular Velocity');

subplot(2,2,4);

plot(t,x_dot,'LineWidth',1.8);

grid on;

xlabel('Time (s)');
ylabel('Velocity (m/s)');

title('Cart Velocity');

sgtitle('Single Inverted Pendulum - Open Loop Control');
set(gcf, 'Color', 'w');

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

end
