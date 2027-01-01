/* ============================================================================
   PROYECTO: Análisis de Ventas Retail con Window Functions
   MOTOR: Google BigQuery
   DESCRIPCIÓN: Cálculo de variación diaria (DoD), ranking de mejores días y 
                ingresos acumulados segmentados por categoría.
============================================================================ */

WITH base_ventas_real AS (
  -- Ventas de la categoría 'Tecnología'
  SELECT DATE('2026-09-01') AS fecha, 'Tecnología' AS categoria, 1500.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-02') AS fecha, 'Tecnología' AS categoria, 1850.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-03') AS fecha, 'Tecnología' AS categoria, 1200.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-04') AS fecha, 'Tecnología' AS categoria, 2100.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-05') AS fecha, 'Tecnología' AS categoria, 2450.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-06') AS fecha, 'Tecnología' AS categoria, 1900.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-07') AS fecha, 'Tecnología' AS categoria, 3100.00 AS ingresos UNION ALL

  -- Ventas de la categoría 'Hogar'
  SELECT DATE('2026-09-01') AS fecha, 'Hogar' AS categoria, 600.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-02') AS fecha, 'Hogar' AS categoria, 550.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-03') AS fecha, 'Hogar' AS categoria, 800.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-04') AS fecha, 'Hogar' AS categoria, 1250.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-05') AS fecha, 'Hogar' AS categoria, 900.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-06') AS fecha, 'Hogar' AS categoria, 750.00 AS ingresos UNION ALL
  SELECT DATE('2026-09-07') AS fecha, 'Hogar' AS categoria, 1100.00 AS ingresos
)

SELECT
  fecha,
  categoria,
  ingresos AS ingresos_hoy,

  -- 1. DESPLAZAMIENTO: Ingreso del día anterior por categoría
  LAG(ingresos) OVER(
    PARTITION BY categoria
    ORDER BY fecha
  ) AS ingresos_ayer,

  -- 2. VARIACIÓN ABSOLUTA: Diferencia monetaria día contra día
  ingresos - LAG(ingresos) OVER(
    PARTITION BY categoria
    ORDER BY fecha
  ) AS variacion_diaria,

  -- 3. CRECIMIENTO PORCENTUAL (% DoD): Variación relativa redondeada a 2 decimales
  ROUND(
    ((ingresos - LAG(ingresos) OVER(PARTITION BY categoria ORDER BY fecha))
    / LAG(ingresos) OVER(PARTITION BY categoria ORDER BY fecha)) * 100,
    2
  ) AS porcentaje_crecimiento,

  -- 4. RANKING: Posición de ventas de mayor a menor dentro de cada categoría
  DENSE_RANK() OVER(
    PARTITION BY categoria
    ORDER BY ingresos DESC
  ) AS rank_mejores_ventas,

  -- 5. TOTAL ACUMULADO: Suma progresiva de ingresos según calendario
  SUM(ingresos) OVER(
    PARTITION BY categoria
    ORDER BY fecha
  ) AS ingresos_acumulados

FROM base_ventas_real
ORDER BY categoria, fecha;
