/* ============================================================================
   CONSULTA 3: Mapeo de Organigramas y Jerarquías (CTE Recursiva)
   MOTOR: Google BigQuery
============================================================================ */

-- Agregamos RECURSIVE para que BigQuery sepa que la tabla se llamará a sí misma
WITH RECURSIVE organigrama AS (

  -- PARTE 1: EL ANCLA (Buscamos al jefe máximo, cuyo id_jefe es NULL)
  SELECT
    id_empleado,
    nombre,
    puesto,
    id_jefe,
    1 AS nivel -- El CEO arranca en el nivel 1
  FROM (
    SELECT 1 AS id_empleado, 'Santiago (CEO)' AS nombre, 'Director Ejecutivo' AS puesto, CAST(NULL AS INT64) AS id_jefe UNION ALL
    SELECT 2 AS id_empleado, 'Andrea' AS nombre, 'Gerente de Tecnología' AS puesto, 1 AS id_jefe UNION ALL
    SELECT 3 AS id_empleado, 'Mariano' AS nombre, 'Gerente de Marketing' AS puesto, 1 AS id_jefe UNION ALL
    SELECT 4 AS id_empleado, 'Nicolás' AS nombre, 'Analista de Datos' AS puesto, 2 AS id_jefe UNION ALL
    SELECT 5 AS id_empleado, 'Sofía' AS nombre, 'Especialista SEO' AS puesto, 3 AS id_jefe
  )
  WHERE id_jefe IS NULL

  UNION ALL

  -- PARTE 2: EL MIEMBRO RECURSIVO (Conectamos empleados con sus jefes del nivel anterior)
  SELECT
    e.id_empleado,
    e.nombre,
    e.puesto,
    e.id_jefe,
    o.nivel + 1 AS nivel -- Cada vez que bajamos un escalón, sumamos 1 al nivel
  FROM (
    SELECT 1 AS id_empleado, 'Santiago (CEO)' AS nombre, 'Director Ejecutivo' AS puesto, CAST(NULL AS INT64) AS id_jefe UNION ALL
    SELECT 2 AS id_empleado, 'Andrea' AS nombre, 'Gerente de Tecnología' AS puesto, 1 AS id_jefe UNION ALL
    SELECT 3 AS id_empleado, 'Mariano' AS nombre, 'Gerente de Marketing' AS puesto, 1 AS id_jefe UNION ALL
    SELECT 4 AS id_empleado, 'Nicolás' AS nombre, 'Analista de Datos' AS puesto, 2 AS id_jefe UNION ALL
    SELECT 5 AS id_empleado, 'Sofía' AS nombre, 'Especialista SEO' AS puesto, 3 AS id_jefe
  ) e
  INNER JOIN organigrama o ON e.id_jefe = o.id_empleado
)

-- PARTE 3: CONSULTA FINAL (Mostramos la jerarquía ordenada)
SELECT * 
FROM organigrama 
ORDER BY nivel, id_empleado;
