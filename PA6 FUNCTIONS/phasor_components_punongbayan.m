% PROBLEM B: PHASOR COMPONENT SCRIPT
% Name: PUNONGBAYAN, AJ ANDRIZ J.
% Section: 2ECE-A

V = 20;
Theta = 35;

%phasor components
Vx = V*cosd(Theta);
Vy = V*sind(Theta);

V_check = sqrt(Vx^2 + Vy^2);
Theta_check = atan2d(Vy, Vx);

fprintf('Vx          = %.6f\n', Vx);
fprintf('Vy          = %.6f\n', Vy);
fprintf('V_check     = %.6f\n', V_check);
fprintf('theta_check = %.6f degrees\n', Theta_check);