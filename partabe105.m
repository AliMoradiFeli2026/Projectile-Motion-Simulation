% % Analytical solution of projectile motion with the effect of air friction
clc
clear
close all

x0 = 0; y0 = 0;
v0 = input('Enter v0: ');
angle = input('Angle: ');
vx0 = v0*cosd(angle) ;
vy0 = v0*sind(angle);
g = 9.81;
dt = 0.01;
tf=input('Enter Time(s): ');
t = 0:dt:tf;
m = input('mass:');
rho=1.2;
r = input('Enter r:');
S=pi*r^2;
Cd=0.47;
k=1/2*rho*S*Cd/m*10;

vy = -g*t+vy0;
y = -1/2*g*t.^2+vy0*t+y0;

figure(1); subplot(2,1,1)
plot(t,vy,'r'); hold on
xlabel('t (s)'); ylabel('v_y (m/s)');

vx = 1./(t*k+1/vx0);
x = 1/k*log(abs(vx0)*abs(1/vx0+k*t))+x0;

figure(1); subplot(2,1,2)
plot(t,vx,'b'); hold on
xlabel('t (s)'); ylabel('v_x(m/s)');
sgtitle('Velosity');

figure(2);
plot(x,y,'k'); hold on
xlabel('x (m)'); ylabel('y (m)');
title('Projectile motion');