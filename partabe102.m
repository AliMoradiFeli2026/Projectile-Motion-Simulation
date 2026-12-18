% % Analytical solution of projectile motion with the effect of air friction
clc
clear
close all
syms t

x0 = 0;     y0 = 0;
v0 = input('Enter v0: ');
angle = input('Angle: ');
vx0 = v0*cosd(angle) ;
vy0 = v0*sind(angle);
g = -9.81;

dt = 0.01;
tf=input('Enter Time(s): ');
T = 0:dt:tf;

vy = int(g,t) + vy0;    Vy = subs(vy,t,T);
y = int(vy,t) + y0 ;    Y = subs(y,t,T);
figure(1);              subplot(2,1,1)
plot(T,Vy,'r');         hold on
xlabel('t (s)');        ylabel('v (m/s)');

vx = int(0,t) + vx0;    Vx = subs(vx,t,T);
x = int(vx,t) + x0 ;    X = subs(x,t,T);
figure(1);  subplot(2,1,2)
plot(T,Vx,'b');         hold on
xlabel('t (s)');        ylabel('v (m/s)');
sgtitle('Velosity');

figure(2);
plot(X,Y,'k');           hold on
xlabel('x (m)');         ylabel('y (m)');
title('Projectile motion');
