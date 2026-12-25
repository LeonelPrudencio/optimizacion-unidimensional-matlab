function x_iteraciones = rein(f, intervalo, x_0, epsilon, alpha, beta, max_iter)
    % REIN: Método de Raíces Inexactas con búsqueda de línea de Wolfe
    %
    % ENTRADAS:
    %   f:        Función objetivo (handle)
    %   intervalo: Límites de búsqueda [a, b]
    %   x_0:      Punto inicial de iteración
    %   epsilon:  Tolerancia para norma del gradiente
    %   alpha:    Parámetro de Armijo (0 < alpha < 1, típico 1e-4)
    %   beta:     Parámetro de curvatura (alpha < beta < 1, típico 0.9)
    %   max_iter: Máximo iteraciones (opcional, default: 25)
    %
    % SALIDA:
    %   x_iteraciones: Vector con todas las aproximaciones del mínimo
    
    % Validación de entradas
    if nargin < 7
        max_iter = 25;
    end
    
    a = intervalo(1);
    b = intervalo(2);
    
    % Verificar que x_0 está dentro del intervalo
    if x_0 < a || x_0 > b
        error('El punto inicial x_0 debe estar dentro del intervalo [a, b]');
    end
    
    % Función para cálculo numérico del gradiente (diferencias centradas)
    function grad = calcular_gradiente(x)
        h = 1e-8; % Paso óptimo para precisión numérica
        grad = (f(x + h) - f(x - h))/(2*h);
    end
    
    % Inicialización
    xk = x_0;
    grad_k = calcular_gradiente(xk);
    x_iteraciones = zeros(1, max_iter + 1);
    x_iteraciones(1) = xk;
    
    % Algoritmo principal
    iter = 0;
    while norm(grad_k) >= epsilon && iter < max_iter
        % Dirección de descenso
        dk = -grad_k;
        
        % Búsqueda de línea con condiciones de Wolfe
        lambda = 1;
        wolfe_satisfecho = false;
        iter_linea = 0;
        max_iter_linea = 20; % Evitar bucles infinitos
        
        while ~wolfe_satisfecho && iter_linea < max_iter_linea
            x_candidate = xk + lambda*dk;
            
            % Proyección al intervalo
            x_candidate = max(min(x_candidate, b), a);
            
            % Evaluar condiciones
            f_candidate = f(x_candidate);
            grad_candidate = calcular_gradiente(x_candidate);
            
            % Condición de Armijo (decremento suficiente)
            armijo = f_candidate <= f(xk) + alpha*lambda*(grad_k'*dk);
            
            % Condición de curvatura
            curvatura = grad_candidate'*dk >= beta*(grad_k'*dk);
            
            if armijo && curvatura
                wolfe_satisfecho = true;
            else
                lambda = lambda/2;
                iter_linea = iter_linea + 1;
            end
        end
        
        % Actualizar punto
        xk = xk + lambda*dk;
        grad_k = calcular_gradiente(xk);
        iter = iter + 1;
        x_iteraciones(iter + 1) = xk;
    end
    
    % Ajustar tamaño del vector de salida
    x_iteraciones = x_iteraciones(1:iter+1);
end