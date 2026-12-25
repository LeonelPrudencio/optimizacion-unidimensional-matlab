function x_iteraciones = budi(f, intervalo, x_0, epsilon, delta, max_iter)
    % BUDI: Función que implementa el método de búsqueda dicotómica para minimización
    %
    % ENTRADAS:
    %   f:        Función objetivo a minimizar (handle de función)
    %   intervalo: Vector [a, b] que define el intervalo inicial de búsqueda
    %   x_0:      Punto inicial dentro del intervalo (primera aproximación)
    %   epsilon:  Ancho de evaluación alrededor del punto medio (valor pequeño positivo)
    %   delta:    Tolerancia para criterio de parada (ancho mínimo del intervalo)
    %   max_iter: Máximo número de iteraciones permitidas (opcional, valor por defecto: 25)
    %
    % SALIDAS:
    %   x_iteraciones: Vector con todas las aproximaciones del mínimo calculadas
    %                  (punto medio del intervalo en cada iteración)

    % Asignación de valor por defecto para max_iter si no se proporciona
    if nargin < 6
        max_iter = 25;
    end
    
    % Inicialización de variables
    a = intervalo(1);
    b = intervalo(2);
    x_iteraciones = zeros(1, max_iter);
    x_iteraciones(1) = x_0;
    
    % Búsqueda dicotómica
    for k = 2:max_iter
        % Calcular puntos de evaluación simétricos alrededor del punto medio
        x1 = (a + b)/2 - epsilon;
        x2 = (a + b)/2 + epsilon;
        
        % Evaluar la función en los puntos de prueba
        f_x1 = f(x1);
        f_x2 = f(x2);
        
        % Actualizar el intervalo según la comparación de valores
        if f_x1 < f_x2
            b = x2;  % El mínimo está en el subintervalo izquierdo
        else
            a = x1;  % El mínimo está en el subintervalo derecho
        end
        
        % Guardar la nueva aproximación (punto medio del intervalo actual)
        x_iteraciones(k) = (a + b)/2;
        
        % Verificar criterio de parada (tamaño del intervalo menor que delta)
        if (b - a) < delta
            x_iteraciones = x_iteraciones(1:k); % Truncar el vector a iteraciones efectivas
            return;
        end
    end
end