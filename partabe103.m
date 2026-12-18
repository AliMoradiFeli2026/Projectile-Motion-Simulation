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

tf=input('Enter Time(s): ');
tspan = [0, tf];

%% -----------------------------------------------------------------------
f = @(t,v) [0; -g];
[t,v] = ode45(f, tspan, [Vx0; Vy0]);

figure(1);              subplot(2,1,1)
plot(t,v(:,1),'r');     hold on
xlabel('t (s)');        ylabel('v_{x} (m/s)');

figure(1);              subplot(2,1,2)
plot(t,v(:,2),'b');     hold on
xlabel('t (s)');        ylabel('v_{y} (m/s)');
sgtitle('Velosity');

%% ----------------------------------------------------------------------
f = @(t,y) [Vx0; Vy0-g*t];

[t,y] = ode45(f, tspan, [x0; y0]);

figure(2);
plot(y(:,1),y(:,2),'k'); hold on
xlabel('x (m)');         ylabel('y (m)');
title('Projectile motion');
