# ⚡ Optimización y Rendimiento en SQL Server (Performance Tuning)

Este módulo reúne técnicas avanzadas de **ingeniería y optimización de consultas** en SQL Server (T-SQL) orientadas a reducir tiempos de respuesta, minimizar el consumo de memoria RAM/disco y evitar bloqueos en tablas de gran volumen.

## 🛠️ Herramientas Utilizadas
* **Motor:** Microsoft SQL Server (SSMS - T-SQL)
* **Conceptos Avanzados:** Índices No Clúster (`NONCLUSTERED INDEX`), Planes de Ejecución (*Execution Plans*), Auditoría de I/O (`STATISTICS IO` y `STATISTICS TIME`).

---

## 🧠 Metodología y Soluciones Implementadas

### 1. Estrategias de Indexación (`01_creacion_indices.sql`)
* **Archivo:** [`01_creacion_indices.sql`](./01_creacion_indices.sql)
* **Problema:** Las búsquedas frecuentes por apellido de cliente y los reportes por rangos de fechas obligaban al motor a recorrer millones de registros secuencialmente (*Full Table Scan*), degradando el rendimiento general.
* **Solución:** Se diseñaron **Índices No Clúster (`NONCLUSTERED INDEX`)** específicos sobre las columnas críticas de filtrado (`clientes.apellido` y `ventas.fecha_transaccion`), creando estructuras de acceso directo que apuntan a la ubicación exacta de los registros sin alterar el orden físico de la tabla (*Clustered Index*).

### 2. Diagnóstico de Cuellos de Botella (`02_auditoria_rendimiento_io.sql`)
* **Archivo:** [`02_auditoria_rendimiento_io.sql`](./02_auditoria_rendimiento_io.sql)
* **Problema:** Necesidad de cuantificar con métricas objetivas el costo real de ejecución de una consulta más allá de la percepción visual de demora.
* **Solución:** Se implementó un flujo de auditoría técnica combinando dos herramientas nativas de SSMS:
  * **Estadísticas de Entrada/Salida (`SET STATISTICS IO ON`):** Permite auditar las **Logical Reads** (páginas leídas en memoria RAM), **Physical Reads** (accesos lentos a disco duro) y el **Scan Count** (cantidad de recorridos sobre la tabla).
  * **Planes de Ejecución (*Actual Execution Plan*):** Permite confirmar gráficamente la transición de un costoso **`Table Scan`** a un **`Index Seek`** eficiente tras la creación de los índices.

---

## 📈 Impacto en Producción
Combinar la lectura de planes de ejecución con el análisis de `Logical Reads` permite validar matemáticamente cada mejora aplicada, garantizando consultas escalables y listas para entornos productivos de alta concurrencia.