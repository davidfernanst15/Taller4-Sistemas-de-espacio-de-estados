% Parámetros
R = 100;
L = 0.1;
Cap = 1e-6;

A = [0 1/Cap; -1/L -R/L];

B = [0; 1/L];
C = [1 0];
D = [0];

u = 1;
x0 = [0; 0];
ts = 0.015;

% Resolver sistema
[t, x] = ode45(@(t,x) modelRLC(t,x,A,B,u), [0 ts], x0);

% Salida
y = (C*x')' + D*u;

% Gráficas
figure
subplot(2,1,1)
plot(t, x)
title('Estados (v_c e i)')
legend('v_c','i')
grid on

subplot(2,1,2)
plot(t, y)
title('Salida')
grid on