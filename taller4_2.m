clc; clear; close all;

R = 100;      
L = 0.1;      
Cap = 1e-6;   


A = [0 1/Cap; -1/L -R/L];
B = [0; 1/L];
C = [1 0]; 
D = [0];

% Configuración de la simulación
ts = 0.015;     
u = 1;          
x0 = [0, 0];    

% Solución numérica con ode45
[t, X] = ode45(@(t,x) modelRLC(t, x, A, B, u), [0 ts], x0);

% Cálculo de la salida y = C*x + D*u
y = C * X' + D * u;

% --- Generación de la Gráfica ---
figure('Color', 'w');
plot(t, y(1,:), 'LineWidth', 2, 'DisplayName', 'Voltaje C (V)');
grid on;
title('Respuesta del Voltaje en el Circuito RLC');
xlabel('Tiempo (s)');
ylabel('Voltaje (V)');
legend('Location', 'best');


function dx = modelRLC(t, x, A, B, u)
    dx = A*x + B*u;
end