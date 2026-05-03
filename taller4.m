clc; clear; close all;

R = 100;      
L = 0.1;      
Cap = 1e-6;   
A = [0 1/Cap; -1/L -R/L];
B = [0; 1/L];

% Nueva matriz de salida (ambos estados)
C = [1 0; 0 1];
D = [0 ; 0];

sys = ss(A,B,C,D);

figure

subplot(2,1,1)
step(sys)
title('Respuesta al escalón')
grid on

subplot(2,1,2)
impulse(sys)
title('Respuesta al impulso')
grid on


% TRANSFORMACION A FUNCION DE TRANSFERENCIA



[num , den] = ss2tf(A,B,C,D);
tf1 = tf(num(1,:), den);
tf2 = tf(num(2,:), den); 


tf(num(1,:), den)


tf(num(2,:), den)


figure
subplot(2,1,1)
impulse(tf1)
title('Respuesta al escalón voltaje')
grid on

subplot(2,1,2)
impulse(tf2)
title('Respuesta al escalón corriente')
grid on





