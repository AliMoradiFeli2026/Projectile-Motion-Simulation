% % Projectile movement 
clc
clear

x0 = 0; 
y0 = 0; 
v0 = 10;
angle = 45;
g = 9.81;
tspan = [0, 10];

f = @(t,y) [v0*cosd(angle); v0*sind(angle) - g*t];

[t,y] = ode45(f, tspan, [x0; y0]);

plot(y(:,1),y(:,2));
xlabel('x');
ylabel('y ');
title('حرکت پرتابه');
grid on;
