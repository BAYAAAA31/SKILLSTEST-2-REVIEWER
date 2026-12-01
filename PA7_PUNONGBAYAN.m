% EXPERIMENT 7: PLOTTING IN MATLAB
% Name: Punongbayan, AJ Andriz J.
% Section : 2ECE-A

% PROBLEM A. POLAR CURVE COMPARISON

theta = linspace (0, 2*pi, 500);

r1 = 2 + 1.5*cos (theta);
r2 = 2 - 1.5*cos (theta);
r3 = 1 + sin (2*theta);

% plot all curves in polar coordinates
figure;
polarplot (theta, r1, 'b--');
hold on;
polarplot (theta, r2, 'm-');
hold on;
polarplot (theta, r3, 'g-.');
hold on;

% formatting
title ('PROBLEM A: POLAR CURVE COMPARISON');
legend ('r1', 'r2', 'r3');
hold off;

% PROBLEM B. PROJECTILE RANGE AND MAXIMUM

% define angle theta from 0 to 90 degrees with 500 equal spaces
theta = linspace (0, 90, 500);

% define the the horizontal range of a projectile launched and landing at
% the same height
Vo = 25;
g = 9.81;
R = ((Vo.^2)./g).*sind(2.*theta);

% Find maximum range and launch angle
[max_R, idx] = max (R);
max_theta = theta(idx);

% Plot R vs Theta maximum point
figure;
plot (theta, R, 'k-', 'LineWidth', 1.5);
hold on;
plot (max_theta, max(R), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerFaceColor', 'r');
hold off;
grid on;
title ('PROBLEM B. PROJECTILE RANGE AND MAXIMUM')
xlabel ('Angle Theta in Degrees') 
ylabel ('Range R ')

% Display the maximizing angle and maximum range with units
disp ('PROBLEM B')
fprintf ('The maximizing angle is %.2f degrees. \n', max_theta)
fprintf ('The maximum range is %.2f meters. \n', max_R)

%  PROBLEM C. PARAMETRIC 3D CURVES

% define time at 0 to 2 pi
t = linspace (0, 2*pi, 1000);

% define the parameters
pairs = [
    2, 3;
    3, 4;
    ];
figure;
sgtitle('PROBLEM C. PARAMETRIC 3D CURVES');

% loop through each parameter set to generate subplots
for i = 1:2
    p = pairs (i, 1);
    q = pairs (i, 2);
    
    % Calculate x, y, and z coordinates
    x = (2 + 0.5.*cos(q.*t)).*cos(p.*t);
    y = (2 + 0.5.*cos(q.*t)).*sin(p.*t);
    z = 0.5.*sin (q.*t);
    
    % Create subplot and plot 3
    subplot (1, 2, i);
    plot3 (x, y, z, 'LineWidth', 1.5);
    grid on;
    axis equal;
    
    % Formatting
    title (sprintf('p = %.1f and q = %.1f', p, q));
    xlabel ('x');
    ylabel ('y');
    zlabel ('z');
end

