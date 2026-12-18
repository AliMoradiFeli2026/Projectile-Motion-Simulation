% % The motion of the projectile is accompanied by the effect of air friction and the numerical solution
clc
clear
close all

g = 9.81;
rho = 1.2;
Cd = 0.47;
r = input('Enter r: ');
S = pi*r^2;
m = input('mass: ');
k = 1/2*rho*S*Cd/m*10;
W = input('V wind: ');

x0 = 0;
y0 = 0;
V_rail = input('Enter V0 on rail: '); 
theta_rail = input('Angle on rail: ');
Vx0 = V_rail*cosd(theta_rail);
Vy0 = V_rail*sind(theta_rail);

t_thrust = input('Enter thrust time(s): ');
F_thrust = input('Enter thrust force(N): ');

f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)*sqrt((Z(3)+W)^2 + Z(4)^2) + F_thrust*cosd(theta_rail)*heaviside(t_thrust-t); ...
    -g-k*Z(4)*sqrt((Z(3)+W)^2 + Z(4)^2) + F_thrust*sind(theta_rail)*heaviside(t_thrust-t)];


tf = input('Enter total time(s): ');
tspan = [0, tf];

[t,Z] = ode45(f, tspan, [x0; y0; Vx0; Vy0]);

figure(1)
subplot(2,1,1)
plot(t,Z(:,3),'r')
xlabel('t (s)')
ylabel('v_{x} (m/s)')
title('Velocity')

subplot(2,1,2)
plot(t,Z(:,4),'b')
xlabel('t (s)')
ylabel('v_{y} (m/s)')

figure(2)
plot(Z(:,1),Z(:,2),'k')
xlabel('x (m)')
ylabel('y (m)')
title('Projectile motion')
