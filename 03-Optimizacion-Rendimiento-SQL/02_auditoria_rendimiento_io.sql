/* ============================================================================
   PROYECTO: Auditoría de Rendimiento y Consumo de Recursos (I/O y Tiempo)
   MOTOR: SQL Server (T-SQL / SSMS)
   DESCRIPCIÓN: Uso de comandos nativos STATISTICS IO y STATISTICS TIME para
                medir lecturas lógicas en memoria RAM, lecturas físicas en disco
                y tiempo de ejecución en milisegundos antes y después de indexar.
============================================================================ */

-- 1. ACTIVACIÓN DE MÉTRICAS DE DIAGNÓSTICO
-- Habilita el reporte de lecturas de páginas (RAM/Disco) y tiempos de CPU
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- 2. CONSULTA AUDITADA
-- Nota: Al activar 'Include Actual Execution Plan' (Ctrl + M) en SSMS,
-- se verifica visualmente si la operación realiza un 'Index Seek' óptimo
-- en lugar de un 'Table Scan' costoso.
SELECT 
  id_cliente, 
  nombre, 
  apellido 
FROM clientes 
WHERE apellido = 'Gómez';

-- 3. CIERRE DE AUDITORÍA (Buenas prácticas de administración)
-- Desactivamos las estadísticas para no sobrecargar la sesión con mensajes extra
SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;