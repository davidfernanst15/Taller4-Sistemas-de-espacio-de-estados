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

% 1. Señal activa: Senoidal (Oscila entre +10V y -10V)
%f_sin = 100; % Frecuencia de 100 Hz (veremos 5 ciclos en 0.05s)
%u = 10 * sin(2*pi*f_sin*tspan); 
% 1. Señal activa: Dos escalones 
u = zeros(1, N); % Inicia en 0V
u(tspan >= ts/4 & tspan < 2*ts/4) = 2.5; 
u(tspan >= 2*ts/4) = 0;  


% 2. Señal: Diente de sierra
%f_saw = 100; 
% u = 10 * sawtooth(2*pi*f_saw*tspan, 0.5); 

% 3. Señal aleatorio
 %u = 5 * randn(1, N); % Genera ruido con valores positivos y negativos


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

% Subplot 1: Entrada
subplot(2,1,1);
plot(tspan, u, 'r', 'LineWidth', 2);
grid on;
title('Señal de Entrada (Senoidal)');
xlabel('Tiempo [s]');
ylabel('Amplitud [V]');
ylim([min(u)-2, max(u)+2]); 

% Subplot 2: Salida Vc
subplot(2,1,2);
plot(t_out, y, 'LineWidth', 2, 'Color', '#0072BD');
grid on;
title('Respuesta del sistema Vc');
xlabel('Tiempo [s]');
ylabel('Vc [V]');
ylim([min(y)-2, max(y)+2]); 

% --- Función del Modelo ---
function dx = modelRLC(t, x, A, B, u)
    dx = A*x + B*u;
end