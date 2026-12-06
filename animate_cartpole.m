
function animate_cartpole(t,states,p)

%% EXTRACT STATES

x = states(:,1);
theta = states(:,3);

%% OUTPUT SETTINGS

gif_file = 'open_loop_animation.gif';
folder = 'animation_frames';

if ~exist(folder,'dir')
    mkdir(folder);
end

fps = 30;
frame_times = linspace(t(1),t(end),90);

%% CREATE FIGURE

fig = figure('Name','Open Loop Cart-Pole Animation', ...
    'Color','w', ...
    'Position',[100 100 800 600]);

hold on;
grid on;
axis equal;

plot([-10 10],[0.1 0.1],'k','LineWidth',3);

cart = rectangle('Position',[-0.2 0.1 0.4 0.2], ...
    'FaceColor',[0.2 0.5 0.9], ...
    'EdgeColor','k');

pivot_y = 0.3;

pivot = plot(0,pivot_y,'ko', ...
    'MarkerFaceColor','k','MarkerSize',7);

rod = plot([0 0], ...
    [pivot_y pivot_y+p.l], ...
    'r-','LineWidth',4);

bob = plot(0,pivot_y+p.l,'ro', ...
    'MarkerFaceColor','r','MarkerSize',14);

xlabel('Horizontal Position (m)','Color','k');
ylabel('Vertical Position (m)','Color','k');

xlim([min(x)-1.5 max(x)+1.5]);
ylim([-0.8 1.2]);

%% GRAPH APPEARANCE

set(gca,'Color','w', ...
    'XColor','k', ...
    'YColor','k', ...
    'FontSize',12, ...
    'FontWeight','bold', ...
    'GridColor',[0.5 0.5 0.5], ...
    'GridAlpha',0.3);

%% ANIMATION LOOP

for k = 1:length(frame_times)

    current_time = frame_times(k);

    cart_x = interp1(t,x,current_time);
    angle = interp1(t,theta,current_time);

    bob_x = cart_x + p.l*sin(angle);
    bob_y = pivot_y + p.l*cos(angle);

    set(cart,'Position', ...
        [cart_x-0.2 0.1 0.4 0.2]);

    set(pivot,'XData',cart_x, ...
        'YData',pivot_y);

    set(rod,'XData',[cart_x bob_x], ...
        'YData',[pivot_y bob_y]);

    set(bob,'XData',bob_x, ...
        'YData',bob_y);

    title(sprintf( ...
        'OPEN LOOP | Time = %.2f s | Angle = %.1f deg', ...
        current_time,rad2deg(angle)), ...
        'Color','k', ...
        'FontWeight','bold');

    drawnow;

    %% SAVE PNG FRAME

    filename = fullfile(folder, ...
        sprintf('frame_%03d.png',k));

    exportgraphics(fig,filename, ...
        'Resolution',100, ...
        'BackgroundColor','white');

    %% CREATE GIF

    img = imread(filename);
    [im,map] = rgb2ind(img,256);

    if k == 1

        imwrite(im,map,gif_file,'gif', ...
            'LoopCount',Inf, ...
            'DelayTime',1/fps);

    else

        imwrite(im,map,gif_file,'gif', ...
            'WriteMode','append', ...
            'DelayTime',1/fps);

    end

    fprintf('Exporting frame %d of %d\n', ...
        k,length(frame_times));

end

fprintf('\nAnimation exported successfully!\n');
fprintf('GIF: open_loop_animation.gif\n');
fprintf('90 PNG frames saved in animation_frames\n');

end
