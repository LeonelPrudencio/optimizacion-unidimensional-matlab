function x_iteraciones = incu(f, intervalo, x_0, delta, max_iter)
    % INCU: Función que implementa el método de interpolación cuadrática
    %
    % ENTRADAS:
    %   f:        Función objetivo a minimizar (handle de función)
    %   intervalo: Vector [a, b] que define el intervalo inicial de búsqueda
    %   x_0:      Punto inicial dentro del intervalo (primera aproximación)
    %   delta:    Tolerancia para criterio de parada (diferencia entre iteraciones)
    %   max_iter: Máximo número de iteraciones permitidas (opcional, default: 25)
    %
    % SALIDAS:
    %   x_iteraciones: Vector con todas las aproximaciones del mínimo calculadas


    % Asignación de valor por defecto para max_iter si no se proporciona
    if nargin < 5
        max_iter = 25;
    end

    % Inicialización de puntos
    a = intervalo(1);
    b = intervalo(2);
    x1 = a;
    x3 = b;
    x2 = (a + b)/2;  % Punto medio inicial
    
    % Evaluación inicial de la función
    f1 = f(x1);
    f2 = f(x2);
    f3 = f(x3);
    
    % Almacenamiento de iteraciones
    x_iteraciones = zeros(1, max_iter);
    x_iteraciones(1) = x_0;
    x_prev = x_0;
    
    % Bucle principal de optimización
    for k = 2:max_iter
        % Calcular nuevo punto mediante interpolación cuadrática
        numerador = f1*(x2^2 - x3^2) + f2*(x3^2 - x1^2) + f3*(x1^2 - x2^2);
        denominador = 2*(f1*(x2 - x3) + f2*(x3 - x1) + f3*(x1 - x2));
        
        % Evitar división por cero
        if abs(denominador) < eps
            x_new = (x1 + x2 + x3)/3;  % Fallback a promedio si denominador ≈ 0
        else
            x_new = numerador / denominador;
        end
        
        % Asegurar que el nuevo punto está dentro del intervalo
        x_new = max(min(x_new, x3), x1);
        
        % Evaluar función en el nuevo punto
        f_new = f(x_new);
        
        % Almacenar aproximación actual
        x_iteraciones(k) = x_new;
        
        % Verificar criterio de convergencia
        if abs(x_new - x_prev) < delta
            x_iteraciones = x_iteraciones(1:k);  % Truncar a iteraciones efectivas
            return;
        end
        
        % Seleccionar nuevos 3 puntos (los que tengan menores valores de f)
        puntos = [x1, x2, x3, x_new];
        valores = [f1, f2, f3, f_new];
        
        % Ordenar por valor de función y seleccionar los 3 mejores
        [~, idx] = sort(valores);
        mejores = puntos(idx(1:3));
        mejores = sort(mejores);  % Asegurar orden x1 < x2 < x3
        
        % Actualizar puntos para siguiente iteración
        x1 = mejores(1);
        x2 = mejores(2);
        x3 = mejores(3);
        f1 = f(x1);
        f2 = f(x2);
        f3 = f(x3);
        
        % Actualizar referencia para criterio de parada
        x_prev = x_new;
    end
end
