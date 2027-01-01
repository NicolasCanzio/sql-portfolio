/* ============================================================================
   PROYECTO: Automatización de Ajustes de Precios por Categoría
   MOTOR: SQL Server (T-SQL)
   DESCRIPCIÓN: Creación y ejecución de un Procedimiento Almacenado (Stored
                Procedure) parametrizado para actualizaciones masivas.
============================================================================ */

-- 1. DEFINICIÓN DEL PROCEDIMIENTO ALMACENADO
CREATE PROCEDURE ActualizarPreciosPorCategoria
    @CategoriaNombre VARCHAR(50),
    @PorcentajeAumento DECIMAL(5,2)
AS
BEGIN
    -- Lógica de negocio automatizada
    UPDATE productos
    SET precio = precio * (1 + (@PorcentajeAumento / 100))
    WHERE categoria = @CategoriaNombre;
    
    -- Mensaje de confirmación en consola
    PRINT 'Precios actualizados con éxito para la categoría ' + @CategoriaNombre;
END;
GO

-- 2. EJECUCIÓN DE PRUEBA
-- Aplica un incremento del 15% a toda la categoría 'Tecnología'
EXEC ActualizarPreciosPorCategoria 
    @CategoriaNombre = 'Tecnología', 
    @PorcentajeAumento = 15.00;