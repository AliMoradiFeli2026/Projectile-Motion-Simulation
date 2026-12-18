clc
clear
close all

% g = 9.81; 
% rho = 1.2; 
% Cd = 0.47; 
% r = input('Enter r: '); 
% S = pi*r^2; 
% m = input('mass: '); 
% k = 1/2*rho*S*Cd/m; 
% W = input('V wind: '); 

g = 9.81; 
rho = 1.2; 
Cd = 0.33; 
r = 5; 
S = pi*r^2; 
m = 1550; 
k = 1/2*rho*S*Cd/m; 
W = 3;

t_thrust =0:0.1:2;
F_thrust = 20000;

h = 6;

theta_rail = 66;
for i = 1:length(t_thrust)

Isp = F_thrust*t_thrust(i)/(m*g);
V_rail = g*Isp-g*t_thrust(i);
y_rail= -1/2*g*Isp^2+V_rail*sind(theta_rail)*Isp;
x_rail= V_rail*sind(theta_rail)*Isp;

figure(3)
plot(x_rail,-y_rail,'.r')
hold on
end
disp(['Required initial speed on the rail: ', num2str(V_rail), ' m/s']);

x0 = x_rail;
y0 = -y_rail;

% theta_rail = input('Angle on rail: ');

Vx0 = V_rail*cosd(theta_rail);
Vy0 = V_rail*sind(theta_rail);

% f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)^2 ;-g-k*Z(4)];
f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)^2 + F_thrust*cosd(theta_rail)*(t<=t_thrust)/m; ...
             -g-k*Z(4)^2 + F_thrust*sind(theta_rail)*(t<=t_thrust)/m];
tf = input('Enter total time(s): ');
tspan = [0, tf];

[t,Z] = ode45(f, tspan, [x0; y0; Vx0; Vy0]);

figure(1)
axis padded
% xlim([0, max(Z(:,1))*1.1])
% ylim([0, max(Z(:,2))*1.1])
ax = gca;
ax.XAxisLocation = 'origin';
ax.YAxisLocation = 'origin';
xlabel('x (m)')
ylabel('y (m)')
title('Projectile motion')
rocket = animatedline('Color','r','Marker','o','MarkerFaceColor','r','MaximumNumPoints',1);

for i=1:length(t)
    addpoints(rocket,Z(i,1),Z(i,2));
    drawnow
    pause(0.01)
end

figure(2)
subplot(2,1,1)
plot(t,Z(:,3),'r')
xlabel('t (s)')
ylabel('v_{x} (m/s)')
title('Velocity')

subplot(2,1,2)
plot(t,Z(:,4),'b')
xlabel('t (s)')
ylabel('v_{y} (m/s)')

figure(3)
plot(Z(:,1),Z(:,2),'r','LineWidth',1.5)
xlabel('x (m)')
ylabel('y (m)')
title('Trajectory of the object')
% 
%  F_thrust*cosd(theta_rail)*(t<=t_thrust)/m
%  F_thrust*sind(theta_rail)*(t<=t_thrust)/m]