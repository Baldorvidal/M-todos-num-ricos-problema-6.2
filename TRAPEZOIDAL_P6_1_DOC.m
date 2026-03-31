clc; clear; close all;

% =========================================================
% PROBLEMA 6.2 - REGULADOR DE VELOCIDAD
% METODO TRAPEZOIDAL
% SOLO GRAFICAS DE SALIDA y(t)
% CASOS:
% 1) Entrada escalon unitario
% 2) Entrada cuadrada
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

H = [0.1 0.01 0.001];

% =========================================================
% ENTRADAS
% =========================================================
u_step   = @(t) 1;
u_square = @(t) sign(sin(0.1*t));   % cuadrada simple sin toolbox

% =========================================================
% GRAFICA 1: SALIDA CON ENTRADA ESCALON UNITARIO
% =========================================================
figure;
hold on; grid on;

for m = 1:length(H)

    h = H(m);
    N = round((tf - t0)/h);

    t = zeros(1,N+1);
    x = zeros(6,N+1);
    y = zeros(1,N+1);

    t(1) = t0;
    x(:,1) = x0;
    y(1) = C*x(:,1) + D*u_step(t(1));

    I = eye(size(A));
    M1 = I - (h/2)*A;
    M2 = I + (h/2)*A;

    for i = 1:N
        t(i+1) = t(i) + h;

        un   = u_step(t(i));
        un1  = u_step(t(i+1));

        rhs = M2*x(:,i) + (h/2)*B*(un + un1);
        x(:,i+1) = M1 \ rhs;

        y(i+1) = C*x(:,i+1) + D*un1;
    end

    salto = max(1, round((N+1)/3000));
    plot(t(1:salto:end), y(1:salto:end), 'LineWidth', 1.5);
end

title('Salida y(t) con entrada escalon unitario - Metodo trapezoidal');
xlabel('Tiempo (s)');
ylabel('y(t)');
legend('h = 0.1', 'h = 0.01', 'h = 0.001', 'Location', 'best');

% =========================================================
% GRAFICA 2: SALIDA CON ENTRADA CUADRADA
% =========================================================
figure;
hold on; grid on;

for m = 1:length(H)

    h = H(m);
    N = round((tf - t0)/h);

    t = zeros(1,N+1);
    x = zeros(6,N+1);
    y = zeros(1,N+1);

    t(1) = t0;
    x(:,1) = x0;
    y(1) = C*x(:,1) + D*u_square(t(1));

    I = eye(size(A));
    M1 = I - (h/2)*A;
    M2 = I + (h/2)*A;

    for i = 1:N
        t(i+1) = t(i) + h;

        un   = u_square(t(i));
        un1  = u_square(t(i+1));

        rhs = M2*x(:,i) + (h/2)*B*(un + un1);
        x(:,i+1) = M1 \ rhs;

        y(i+1) = C*x(:,i+1) + D*un1;
    end

    salto = max(1, round((N+1)/3000));
    plot(t(1:salto:end), y(1:salto:end), 'LineWidth', 1.5);
end

title('Salida y(t) con entrada cuadrada - Metodo trapezoidal');
xlabel('Tiempo (s)');
ylabel('y(t)');
legend('h = 0.1', 'h = 0.01', 'h = 0.001', 'Location', 'best');