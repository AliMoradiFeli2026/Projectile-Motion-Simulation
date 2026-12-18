% % Projectile motion with the effect of air friction, numerical solution
clc
clear
close all
x0 = 0;     y0 = 0;
V0 = input('Enter V0: ');
angle = input('Angle: ');
Vx0 = V0*cosd(angle);
Vy0 = V0*sind(angle);
g = 9.81;
m = input('mass:');
rho=1.2;
r = input('Enter r:');
S=pi*r^2;
Cd=0.47;
k=1/2*rho*S*Cd/m*10;
W = input('V wind :');

tf=input('Enter Time(s): ');
tspan = [0, tf];

f = @(t,Z) [Z(3); Z(4); -k*(Z(3)+W)^2; -g];
[t,Z] = ode45(f, tspan, [x0; y0; Vx0; Vy0]);

figure(1);              subplot(2,1,1)
plot(t,Z(:,3),'r');     hold on
xlabel('t (s)');        ylabel('v_{x} (m/s)');

figure(1);              subplot(2,1,2)
plot(t,Z(:,4),'b');     hold on
xlabel('t (s)');        ylabel('v_{y} (m/s)');
sgtitle('Velosity');

figure(2);
plot(Z(:,1),Z(:,2),'k'); hold on  
xlabel('x (m)');         ylabel('y (m)');
title('Projectile motion');
