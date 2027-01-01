# 🤖 Automatización de Lógica de Negocio: Stored Procedures y Funciones (UDFs)

Este módulo reúne scripts avanzados en **SQL Server (T-SQL)** diseñados para encapsular cálculos repetitivos, automatizar actualizaciones masivas y estandarizar reglas de negocio directamente en el motor de la base de datos.

## 🛠️ Herramientas Utilizadas
* **Motor:** Microsoft SQL Server (SSMS - T-SQL)
* **Objetos del Servidor:** Procedimientos Almacenados (`CREATE PROCEDURE`), Funciones Escalares Definidas por el Usuario (`CREATE FUNCTION`) y parámetros dinámicos.

---

## 🧠 Soluciones Implementadas

### 1. Actualización Masiva de Precios (`01_stored_procedure_precios.sql`)
* **Archivo:** [`01_stored_procedure_precios.sql`](./01_stored_procedure_precios.sql)
* **Problema:** Aplicar ajustes porcentuales de precios por inflación o promociones de forma manual aumenta el riesgo de error humano y exige reescribir consultas repetitivas.
* **Solución:** Se diseñó un **Procedimiento Almacenado (`ActualizarPreciosPorCategoria`)** que recibe como parámetros dinámicos el nombre de la categoría y el porcentaje de aumento, ejecutando el `UPDATE` de forma segura y devolviendo confirmación del proceso.

### 2. Cálculo Impositivo Dinámico (`02_funcion_calculo_iva.sql`)
* **Archivo:** [`02_funcion_calculo_iva.sql`](./02_funcion_calculo_iva.sql)
* **Problema:** Replicar fórmulas fiscales (como el cálculo del 21% de IVA) en decenas de reportes distintos dificulta el mantenimiento si la alícuota cambia en el futuro.
* **Solución:** Se encapsuló la regla matemática dentro de una **Función Escalar Definida por el Usuario (`dbo.CalcularIVA`)**, permitiendo invocarla de manera nativa fila por fila dentro de cualquier consulta `SELECT` sin riesgo de alterar datos físicos de las tablas.

---

## 📐 Criterio de Selección Técnica: ¿Procedimiento o Función?
Para mantener buenas prácticas de arquitectura en bases de datos:
* **Procedimientos Almacenados (`Stored Procedures`):** Se utilizan para flujos operativos, tareas programadas y operaciones que modifican el estado de los datos (`INSERT`, `UPDATE`, `DELETE`).
* **Funciones (`UDFs`):** Se reservan estrictamente para cálculos puros en caliente que necesitan integrarse columna por columna dentro de consultas estándar (`SELECT`).