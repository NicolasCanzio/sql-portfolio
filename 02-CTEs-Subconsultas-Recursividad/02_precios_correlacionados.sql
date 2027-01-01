/* ============================================================================
   CONSULTA 2: Filtros Contextuales por Categoría (Subconsulta Correlacionada)
   MOTOR: Google BigQuery
============================================================================ */

WITH inventario_productos AS (
  SELECT 'Televisor 4K' AS producto, 'Tecnología' AS categoria, 800.00 AS precio UNION ALL
  SELECT 'Teléfono Celular' AS producto, 'Tecnología' AS categoria, 600.00 AS precio UNION ALL
  SELECT 'Teclado Básico' AS producto, 'Tecnología' AS categoria, 50.00 AS precio UNION ALL
  SELECT 'Sillón 3 Cuerpos' AS producto, 'Hogar' AS categoria, 1200.00 AS precio UNION ALL
  SELECT 'Lámpara de Mesa' AS producto, 'Hogar' AS categoria, 40.00 AS precio UNION ALL
  SELECT 'Almohada premium' AS producto, 'Hogar' AS categoria, 90.00 AS precio
)

SELECT
  p_externa.producto,
  p_externa.categoria,
  p_externa.precio
FROM inventario_productos p_externa
WHERE p_externa.precio > (
  -- Inicio de la subconsulta correlacionada
  SELECT AVG(p_interna.precio)
  FROM inventario_productos p_interna
  WHERE p_interna.categoria = p_externa.categoria
  -- Fin de la subconsulta correlacionada
);
