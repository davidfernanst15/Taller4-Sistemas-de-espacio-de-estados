clc; clear; close all;

% --- Parámetros del Sistema ---
R = 100;      
L = 0.1;      
Cap = 1e-6;   
A = [0 1/Cap; -1/L -R/L];
B = [0; 1/L];
C = [1 0]; 
D = [0];

% --- Configuración de la simulación ---
ts = 0.05;                  
N = 1000;                   
tspan = linspace(0, ts, N); 

% 1. Señal activa: Dos escalones 
u = zeros(1, N); % Inicia en 0V
u(tspan >= ts/3 & tspan < 2*ts/3) = 5; 
u(tspan >= 2*ts/3) = 10;                

% --- Inicialización para integración por tramos ---
x0 = [0; 0];    
t_out = [];   
x_out = [];  

% --- Integración por tramos con ode45 ---
for k = 2:N
    t_interval = [tspan(k-1), tspan(k)];
    u_k = u(k-1); 
    
    [t_temp, x_temp] = ode45(@(t,x) modelRLC(t, x, A, B, u_k), t_interval, x0);
    
    if k == 2
        t_out = [t_out; t_temp];
        x_out = [x_out; x_temp];
    else
        t_out = [t_out; t_temp(2:end)];
        x_out = [x_out; x_temp(2:end, :)];
    end
    
    x0 = x_temp(end, :)';
end

% --- Cálculo de la salida y = C*x + D*u ---
u_out = interp1(tspan, u, t_out, 'previous', 'extrap'); 
y = zeros(length(t_out), 1);
for i = 1:length(t_out)
    y(i) = C * x_out(i,:)' + D * u_out(i);
end

% --- Generación de las Gráficas ---
figure('Color', 'w');

% Subplot 1: Señal de entrada (u)
subplot(2, 1, 1);
plot(tspan, u, 'LineWidth', 2, 'Color', 'r'); 
grid on;
title('Señal de Entrada (u)'); 
xlabel('Time [s]');
ylabel('Voltage [V]');
xlim([0 0.05]);
ylim([-1 12]);

% Subplot 2: Respuesta del sistema (y)
subplot(2, 1, 2);
plot(t_out, y, 'LineWidth', 2, 'Color', 'b'); 
grid on;
title('Respuesta del Sistema (Vc)'); 
xlabel('Time [s]');
ylabel('Vc [V]');
xlim([0 0.05]);
ylim([0 14]);

% --- Función del Modelo ---
function dx = modelRLC(t, x, A, B, u)
    dx = A*x + B*u;
end