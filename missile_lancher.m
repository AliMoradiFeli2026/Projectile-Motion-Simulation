% % Projectile movement with the effect of air friction numerical solution
% with thrust  angle  and animations
clc
clear
close all

g = 9.81;
rho = 1.2;
Cd = 0.47;
r = input('Enter r: ');
S = pi*r^2;
m = input('mass: ');
m_p = input('mass of fuel: ');
k = 1/2*rho*S*Cd/m;
W = input('V wind: ');
t_thrust = input('Enter thrust time(s): ');
F_thrust = input('Enter thrust force(N): ');
theta_rail = input('Angle on rail: ');
L = input('Launcher length(m): ');
h=L*sind(theta_rail);

Vy0 = sqrt(2*g*h);

Isp = F_thrust*t_thrust/(m_p*g);

Vf = Isp*g - g*t_thrust;

V_rail = sqrt(Vf^2 - Vy0^2);

disp(['Required initial speed on the rail: ', num2str(V_rail), ' m/s']);

x0 = 0;
y0 = 0;
Vx0 = V_rail*cosd(theta_rail);
Vy0 = V_rail*sind(theta_rail);

f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)^2  + F_thrust*cosd(theta_rail)*(t<=t_thrust)/m; ...
    -g-k*Z(4)^2 + F_thrust*sind(theta_rail)*(t<=t_thrust)/m];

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
Luncher = line([0 L*cosd(theta_rail)],[0 h]);hold on
for i=1:length(t)
    axis equal
    addpoints(rocket,Z(i,1),Z(i,2)); hold on
    plot(Z(i,1),Z(i,2),'k.');
    drawnow
    pause(0.05)
end

figure
axis equal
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
axis equal
plot(t,Z(:,2),'r','LineWidth',1.5)
xlabel('t (s)')
ylabel('y (m)')
title('Height of the object')