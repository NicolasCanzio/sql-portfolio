# 🏗️ Estructuras de Datos Avanzadas: CTEs Complejas, Subconsultas e Indexación Jerárquica

Este módulo contiene soluciones analíticas para problemas complejos de negocio utilizando modularización de código, bucles declarativos y filtros dependientes del contexto.

## 🛠️ Herramientas Utilizadas
* **Motor:** Google Cloud BigQuery (Sintaxis Estándar ANSI SQL)
* **Conceptos Avanzados:** Multi-CTEs Encadenadas, Subconsultas Correlacionadas, CTEs Recursivas (`WITH RECURSIVE`).

## 🧠 Desafíos de Negocio Resueltos

### 1. Segmentación de Clientes VIP (Multi-CTEs)
* **Archivo:** [`01_clientes_vip_multicte.sql`](./01_clientes_vip_multicte.sql)
* **Problema:** Filtrar registros basados en una métrica agregada dinámica (el promedio de la empresa) sin generar bloqueos ni consultas repetitivas.
* **Solución:** Se encadenaron dos expresiones de tabla comunes (CTEs). La segunda consumió los datos procesados por la primera para aislar el cálculo del promedio general de forma eficiente en memoria.

### 2. Filtros Contextuales por Categoría (Subconsultas Correlacionadas)
* **Archivo:** [`02_precios_correlacionados.sql`](./02_precios_correlacionados.sql)
* **Problema:** Evaluar si un producto supera una métrica específica de su propia categoría, evitando cruces masivos globales (`JOINs` pesados).
* **Solución:** Se implementó una subconsulta interna que se ejecuta fila por fila utilizando los alias descriptivos `p_externa` y `p_interna`, variando su filtro dinámicamente según el contexto del registro evaluado.

### 3. Mapeo de Organigramas y Jerarquías (CTEs Recursivas)
* **Archivo:** [`03_organigrama_recursivo.sql`](./03_organigrama_recursivo.sql)
* **Problema:** Rastrear y clasificar el nivel de profundidad de una estructura organizacional donde los empleados están conectados únicamente por un identificador de jefatura (`id_jefe`).
* **Solución:** Se diseñó un algoritmo recursivo compuesto por una consulta **Ancla** (para identificar la raíz/CEO) y un **Miembro Recursivo** conectado mediante `INNER JOIN`, el cual incrementa automáticamente el indicador numérico de jerarquía (`nivel + 1`) hasta agotar los nodos del árbol.

---

## 📈 Impacto Profesional
El uso de estas estructuras optimiza el rendimiento de los motores de bases de datos al reducir los escaneos de tablas completas (*Full Table Scans*) y transforma scripts largos e ilegibles en bloques limpios, mantenibles y listos para producción.
