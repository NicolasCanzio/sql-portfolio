/* ============================================================================
   PROYECTO: Optimización de Consultas mediante Estrategias de Indexación
   MOTOR: SQL Server (T-SQL)
   DESCRIPCIÓN: Creación de índices No Clúster (Non-Clustered Indexes) para
                eliminar escaneos completos de tabla (Full Table Scans) en
                búsquedas frecuentes y filtros por rango de fechas.
============================================================================ */

-- 1. OPTIMIZACIÓN DE BÚSQUEDAS POR CLIENTE
-- Problema: Buscar clientes por apellido obliga al motor a leer millones de filas.
-- Solución: Crear un índice No Clúster sobre la columna de filtrado frecuente.
CREATE NONCLUSTERED INDEX idx_clientes_apellido 
ON clientes (apellido);

-- Consulta beneficiada por el índice (Index Seek en lugar de Table Scan):
SELECT id_cliente, nombre, apellido, email
FROM clientes
WHERE apellido = 'Pérez';


-- 2. OPTIMIZACIÓN DE REPORTES POR RANGO DE FECHAS
-- Problema: Los reportes mensuales de ventas tardan demasiado en agrupar períodos.
-- Solución: Indexar la fecha de transacción para acelerar cortes temporales.
CREATE NONCLUSTERED INDEX idx_ventas_fecha 
ON ventas (fecha_transaccion);

-- Consulta beneficiada por el índice:
SELECT id_venta, id_cliente, fecha_transaccion, monto_total
FROM ventas
WHERE fecha_transaccion BETWEEN '2026-09-01' AND '2026-09-30';