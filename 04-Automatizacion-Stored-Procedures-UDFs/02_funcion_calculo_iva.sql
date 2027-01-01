/* ============================================================================
   PROYECTO: Encapsulación de Reglas Fiscales mediante Funciones (UDF)
   MOTOR: SQL Server (T-SQL)
   DESCRIPCIÓN: Creación de una función escalar para calcular el IVA (21%)
                y su integración nativa dentro de reportes comerciales.
============================================================================ */

-- 1. DEFINICIÓN DE LA FUNCIÓN ESCALAR
CREATE FUNCTION dbo.CalcularIVA (@MontoNeto DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @MontoNeto * 0.21; -- Cálculo impositivo estandarizado (21%)
END;
GO

-- 2. INTEGRACIÓN EN CONSULTA DE REPORTE
SELECT 
    producto, 
    precio_neto, 
    dbo.CalcularIVA(precio_neto) AS impuesto_iva,
    precio_neto + dbo.CalcularIVA(precio_neto) AS precio_total
FROM productos;