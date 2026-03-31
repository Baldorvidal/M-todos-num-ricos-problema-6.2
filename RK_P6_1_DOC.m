clc; clear; close all;

% =========================================================
% PROBLEMA 6.2 - REGULADOR DE VELOCIDAD
% SOLO GRAFICAS DE SALIDA y(t)
% =========================================================

A = [-1.29032   1        -0.41493   0         0         0;
      0         0         0.2677    0         0         0;
      0         0        -5         0         0         5;
      0         0         0        -0.08928   0        -0.071424;
     -1.29032   1        -0.41493   0       -10         0;
    -33.3333    0         0       -33.3333  -33.3333  -28];

B = [0; 0; 0; 0; 0; 33.3333];
C = [1 0 0 0 0 0];

t0 = 0;
tf = 90;

x0 = zeros(6,1);

H = [0.1 0.01 0.001];

% =========================================================
% DEFINICION DE ENTRADAS
% =========================================================

u_step = @(t) 1;                 % Escalon unitario
u_square = @(t) square(0.1*t);   % Señal cuadrada (periodo largo)

% =========================================================
% FUNCION DEL SISTEMA
% =========================================================
f = @(t,x,u) A*x + B*u(t);

% =========================================================
% ================== GRAFICA ESCALON ======================
% =========================================================
figure;
hold on; grid on;

for m = 1:length(H)

    h = H(m);
    N = round((tf - t0)/h);

    t = linspace(t0,tf,N+1);
    x = zeros(6,N+1);
    y = zeros(1,N+1);

    x(:,1) = x0;
    y(1) = C*x(:,1);

    for i = 1:N

        k1 = f(t(i), x(:,i), u_step);
        k2 = f(t(i)+h/2, x(:,i)+h/2*k1, u_step);
        k3 = f(t(i)+h/2, x(:,i)+h/2*k2, u_step);
        k4 = f(t(i)+h, x(:,i)+h*k3, u_step);

        x(:,i+1) = x(:,i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
        y(i+1) = C*x(:,i+1);
    end

    % Reducir puntos para graficar
    stepPlot = max(1, round(N/2000));
    plot(t(1:stepPlot:end), y(1:stepPlot:end), 'LineWidth',1.5);
end

title('Salida y(t) - Entrada Escalon Unitario');
xlabel('Tiempo (s)');
ylabel('Salida y(t)');
legend('h=0.1','h=0.01','h=0.001');

% =========================================================
% ================== GRAFICA CUADRADA =====================
% =========================================================
figure;
hold on; grid on;

for m = 1:length(H)

    h = H(m);
    N = round((tf - t0)/h);

    t = linspace(t0,tf,N+1);
    x = zeros(6,N+1);
    y = zeros(1,N+1);

    x(:,1) = x0;
    y(1) = C*x(:,1);

    for i = 1:N

        k1 = f(t(i), x(:,i), u_square);
        k2 = f(t(i)+h/2, x(:,i)+h/2*k1, u_square);
        k3 = f(t(i)+h/2, x(:,i)+h/2*k2, u_square);
        k4 = f(t(i)+h, x(:,i)+h*k3, u_square);

        x(:,i+1) = x(:,i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
        y(i+1) = C*x(:,i+1);
    end

    % Reducir puntos para graficar
    stepPlot = max(1, round(N/2000));
    plot(t(1:stepPlot:end), y(1:stepPlot:end), 'LineWidth',1.5);
end

title('Salida y(t) - Entrada Cuadrada');
xlabel('Tiempo (s)');
ylabel('Salida y(t)');
legend('h=0.1','h=0.01','h=0.001');