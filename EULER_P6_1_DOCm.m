clc; clear; close all;

% =========================================================
% PROBLEMA 6.2 - REGULADOR DE VELOCIDAD
% METODO DE EULER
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
D = 0;

t0 = 0;
tf = 90;
x0 = zeros(6,1);

u_step   = @(t) 1;
u_square = @(t) 2*(sin(0.1*t) >= 0) - 1;

% =========================================================
% FUNCION AUXILIAR: EULER
% =========================================================
euler_sim = @(h,u) simular_euler(A,B,C,D,t0,tf,x0,h,u);

% =========================================================
% 1) ENTRADA CUADRADA CON h = 0.001
% =========================================================
h = 0.001;
[t1,y1] = euler_sim(h,u_square);

figure;
plot(t1,y1,'LineWidth',1.5);
grid on;
title('Salida y(t) - Euler con h = 0.001 (Entrada cuadrada)');
xlabel('Tiempo (s)');
ylabel('y(t)');

% =========================================================
% 2) ENTRADA ESCALON UNITARIO CON h = 0.001
% =========================================================
h = 0.001;
[t2,y2] = euler_sim(h,u_step);

figure;
plot(t2,y2,'LineWidth',1.5);
grid on;
title('Salida y(t) - Euler con h = 0.001 (Entrada escalon unitario)');
xlabel('Tiempo (s)');
ylabel('y(t)');

% =========================================================
% 3) ENTRADA CUADRADA CON h = 0.1 y h = 0.01
% =========================================================
[t3a,y3a] = euler_sim(0.1,u_square);
[t3b,y3b] = euler_sim(0.01,u_square);

figure;
hold on; grid on;
plot(t3a,y3a,'LineWidth',1.5);
plot(t3b,y3b,'LineWidth',1.5);
title('Salida y(t) - Euler con entrada cuadrada');
xlabel('Tiempo (s)');
ylabel('y(t)');
legend('h = 0.1','h = 0.01','Location','best');

% =========================================================
% 4) ENTRADA ESCALON UNITARIO CON h = 0.1 y h = 0.01
% =========================================================
[t4a,y4a] = euler_sim(0.1,u_step);
[t4b,y4b] = euler_sim(0.01,u_step);

figure;
hold on; grid on;
plot(t4a,y4a,'LineWidth',1.5);
plot(t4b,y4b,'LineWidth',1.5);
title('Salida y(t) - Euler con entrada escalon unitario');
xlabel('Tiempo (s)');
ylabel('y(t)');
legend('h = 0.1','h = 0.01','Location','best');

% =========================================================
% FUNCION LOCAL
% =========================================================
function [t,y] = simular_euler(A,B,C,D,t0,tf,x0,h,u)

    N = round((tf-t0)/h);

    t = zeros(1,N+1);
    x = zeros(length(x0),N+1);
    y = zeros(1,N+1);

    t(1) = t0;
    x(:,1) = x0;
    y(1) = C*x(:,1) + D*u(t(1));

    for i = 1:N
        t(i+1) = t(i) + h;

        x(:,i+1) = x(:,i) + h*(A*x(:,i) + B*u(t(i)));
        y(i+1) = C*x(:,i+1) + D*u(t(i+1));

        % Cortar si explota demasiado
        if any(isnan(x(:,i+1))) || any(isinf(x(:,i+1))) || norm(x(:,i+1)) > 1e12
            y(i+1:end) = NaN;
            break;
        end
    end
end