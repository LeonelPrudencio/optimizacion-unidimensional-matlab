function x_iteraciones = new(f, intervalo, x_0, delta, max_iter)
    % NEW: Método de Newton con derivadas numéricas para minimización
    %
    % ENTRADAS:
    %   f:        Función objetivo a minimizar (handle de función)
    %   intervalo: Vector [a, b] que define el dominio de búsqueda
    %   x_0:      Punto inicial (usualmente el punto medio del intervalo)
    %   delta:    Tolerancia para criterio de parada (|f'| < delta)
    %   max_iter: Máximo número de iteraciones (opcional, default: 25)
    %
    % SALIDAS:
    %   x_iteraciones: Vector con todas las aproximaciones del mínimo

    % Parámetros y valores por defecto
    if nargin < 5
        max_iter = 25;
    end
    h = 1e-6;  % Paso para derivadas numéricas
    
    % Inicialización
    a = intervalo(1);
    b = intervalo(2);
    x_current = x_0;
    x_iteraciones = x_0;  % Inicializamos con el punto de partida
    
    % Bucle de optimización
    for k = 1:max_iter
        % Cálculo de derivadas numéricas
        f_der = (f(x_current + h) - f(x_current - h)) / (2*h);  % Primera derivada
        f_der2 = (f(x_current + h) - 2*f(x_current) + f(x_current - h)) / h^2;  % Segunda derivada
        
        % Criterios de parada
        if abs(f_der) < delta
            break;  % Hemos encontrado un punto crítico
        end
        
        if abs(f_der2) < 1e-10
            break;  % Evitar división por cero o curvatura casi nula
        end
        
        % Actualización de Newton (con proyección al intervalo)
        x_new = x_current - f_der/f_der2;
        x_new = max(min(x_new, b), a);  % Asegurar que está dentro del intervalo
        
        % Almacenar nueva aproximación
        x_iteraciones(end+1) = x_new;
        
        % Actualizar para siguiente iteración
        x_current = x_new;
    end
end
