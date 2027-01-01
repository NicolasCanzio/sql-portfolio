# 📈 Análisis de Series Temporales y KPIs de Crecimiento Retail

Este proyecto implementa **Window Functions (Funciones de Ventana)** en BigQuery para analizar la evolución diaria de ingresos, identificar picos de venta y calcular acumulados en un entorno multicategoría sin mezclar departamentos.

## 🛠️ Herramientas Utilizadas
* **Motor:** Google Cloud BigQuery
* **Conceptos Clave:** CTEs (`WITH`), Funciones de desplazamiento (`LAG`), Rankings (`DENSE_RANK`), Totales acumulados (`SUM() OVER`), Particionado (`PARTITION BY`) y Redondeo (`ROUND`).

## 💼 Caso de Negocio
En el análisis de retail, evaluar métricas globales oculta el rendimiento real de cada departamento. Este script segmenta las ventas diarias de **Tecnología** y **Hogar** de forma aislada para responder tres preguntas clave de negocio:

1. **Tendencia Diaria (`LAG`):** ¿Cuánto crecieron o cayeron los ingresos respecto al día anterior (variación absoluta y porcentual `% DoD`)?
2. **Días Pico (`DENSE_RANK`):** ¿Qué días registraron el mayor volumen de facturación dentro de cada categoría?
3. **Progreso Semanal (`SUM` acumulado):** ¿Cómo evoluciona la caja acumulada día tras día durante la semana?

## 💡 Principales Hallazgos (Datos de Muestra)
* **Tecnología:** Alcanzó su pico máximo el `2026-09-07` con **$3.100** (un crecimiento del **+63,16%** respecto al día anterior), cerrando la semana con un acumulado de **$14.100**.
* **Hogar:** Tuvo su mejor día el `2026-09-04` con **$1.250** (**+56,25%** vs. día previo), acumulando **$5.950** al cierre del período.

## 📄 Código SQL
* [`analisis_ventas_window_functions.sql`](./analisis_ventas_window_functions.sql): Script completo con las consultas paso a paso y el reporte consolidado final.
