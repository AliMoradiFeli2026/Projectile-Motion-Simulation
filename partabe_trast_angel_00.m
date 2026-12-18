% % Projectile movement with the effect of air friction, numerical solution + thrust + angle
clc
clear
close all

g = 9.81; 
rho = 1.2; 
Cd = 0.47; 
r = input('Enter r: '); 
S = pi*r^2; 
m = input('mass: '); 
k = 1/2*rho*S*Cd/m; 
W = input('V wind: '); 

t_thrust = input('Enter thrust time(s): ');
F_thrust = input('Enter thrust force(N): ');
theta_rail = input('Angle on rail: ');
h = input('Enter desired altitude(m): ');

Vy0 = sqrt(2*g*h*sind(theta_rail));

Isp = F_thrust*t_thrust/m;

Vf = Isp*g*log((m+F_thrust*t_thrust)/m) - g*t_thrust;

V_rail = sqrt(Vf^2 - Vy0^2);

disp(['Required initial speed on the rail: ', num2str(V_rail), ' m/s']);

x0 = 0;
y0 = 0;

Vx0 = V_rail*cosd(theta_rail);
Vy0 = V_rail*sind(theta_rail);

f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)*sqrt((Z(3)+W)^2 + Z(4)^2) + F_thrust*cosd(theta_rail)*(t<=t_thrust)/m; ...
             -g-k*Z(4)*sqrt((Z(3)+W)^2 + Z(4)^2) + F_thrust*sind(theta_rail)*(t<=t_thrust)/m];

tf = input('Enter total time(s): ');
tspan = [0, tf];

[t,Z] = ode45(f, tspan, [x0; y0; Vx0; Vy0]);

figure
xlim([0, max(Z(:,1))*1.1])
ylim([0, max(Z(:,2))*1.1])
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

figure
subplot(2,1,1)
plot(t,Z(:,3),'r')
xlabel('t (s)')
ylabel('v_{x} (m/s)')
title('Velocity')

subplot(2,1,2)
plot(t,Z(:,4),'b')
xlabel('t (s)')
ylabel('v_{y} (m/s)')

figure
plot(Z(:,1),Z(:,2),'r','LineWidth',1.5)
xlabel('x (m)')
ylabel('y (m)')
title('Trajectory of the object')