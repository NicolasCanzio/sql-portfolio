/* ============================================================================
   CONSULTA 1: Segmentación de Clientes VIP con Multi-CTEs
   MOTOR: Google BigQuery
============================================================================ */

-- 1. PRIMERA CTE: Calculamos el total gastado y compras por cada cliente
WITH ventas_por_cliente AS (
  SELECT 'Juan Pérez' AS cliente, 3 AS compras, 4500.00 AS total_gastado UNION ALL
  SELECT 'María López' AS cliente, 5 AS compras, 8200.00 AS total_gastado UNION ALL
  SELECT 'Carlos Gómez' AS cliente, 1 AS compras, 1200.00 AS total_gastado UNION ALL
  SELECT 'Ana Rodríguez' AS cliente, 2 AS compras, 3100.00 AS total_gastado UNION ALL
  SELECT 'Luis Martínez' AS cliente, 4 AS compras, 5000.00 AS total_gastado
),

-- 2. SEGUNDA CTE: Calcula el promedio general de gasto (toma datos de la primera CTE)
promedio_general AS (
  SELECT AVG(total_gastado) AS monto_promedio 
  FROM ventas_por_cliente
)

-- 3. CONSULTA FINAL: Filtramos solo a los clientes que superaron ese promedio
SELECT
  v.cliente,
  v.compras,
  v.total_gastado,
  ROUND(p.monto_promedio, 2) AS promedio_empresa,
  ROUND(v.total_gastado - p.monto_promedio, 2) AS cuanto_supero_al_promedio
FROM ventas_por_cliente v
CROSS JOIN promedio_general p
WHERE v.total_gastado > p.monto_promedio
ORDER BY v.total_gastado DESC;
