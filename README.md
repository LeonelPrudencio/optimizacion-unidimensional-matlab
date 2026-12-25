# Optimización unidimensional mediante métodos numéricos en MATLAB

## Descripción

Proyecto de implementación, experimentación y comparación de algoritmos numéricos para la optimización de funciones unidimensionales, desarrollado en MATLAB.

Se implementan cuatro métodos de optimización y se evalúa su comportamiento mediante diferentes funciones de prueba, considerando aspectos como convergencia, precisión, número de iteraciones y tiempo de ejecución.

El proyecto integra algoritmos computacionales, visualización de trayectorias de optimización y análisis comparativo de resultados.

## Métodos implementados

### 1. Búsqueda dicotómica (BUDI)

Método de búsqueda basado en la reducción progresiva del intervalo que contiene el mínimo de la función objetivo.

### 2. Interpolación cuadrática (INCU)

Método que aproxima localmente la función objetivo mediante un polinomio cuadrático para estimar nuevas aproximaciones del mínimo.

### 3. Método de Newton (NEW)

Implementación del método de Newton para optimización, utilizando aproximaciones numéricas de la primera y segunda derivada mediante diferencias finitas.

### 4. Método de rectas inexactas (REIN)

Implementación de un algoritmo de optimización basado en dirección de descenso y búsqueda lineal, incorporando las condiciones de Armijo y Wolfe para determinar el tamaño del paso.

## Funciones de prueba

Se consideran cuatro funciones objetivo:

- Función polinómica.
- Función trascendental exponencial-trigonométrica.
- Función trascendental trigonométrica-logarítmica.
- Función numérica definida mediante un archivo MATLAB independiente.

## Análisis comparativo

Para evaluar el comportamiento de los algoritmos se consideran:

- Aproximación del punto óptimo.
- Número de iteraciones realizadas.
- Tiempo de ejecución.
- Trayectoria de convergencia de los métodos.
- Comparación de resultados entre algoritmos.

Se generan representaciones gráficas de las funciones objetivo y de las iteraciones realizadas durante el proceso de optimización.

## Herramientas utilizadas

- MATLAB.
- MATLAB Live Editor.
- Algoritmos de optimización numérica.
- Visualización gráfica mediante MATLAB.

## Estructura del repositorio

- `src/`: archivo principal `.mlx` y funciones independientes `.m`.
- `docs/`: informe generado a partir del proyecto.
- `results/`: gráficos y resultados de las experimentaciones.

## Ejecución

1. Descargar o clonar el repositorio.
2. Abrir MATLAB.
3. Establecer la carpeta `src/` como directorio de trabajo.
4. Abrir y ejecutar `optimizacion_funciones_unidimensionales.mlx`.
5. Verificar que todos los archivos de funciones `.m` estén disponibles en el directorio de trabajo o en el MATLAB Path.

## Autor

Leonel Antonio Prudencio Castro

## Licencia

Este proyecto se distribuye bajo la licencia MIT. Consultar el archivo `LICENSE` para conocer las condiciones de uso y distribución.
