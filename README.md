# Pre-entrega Módulo 4 — SQL

## Consultas multicapa para análisis de negocio

### Objetivo

Extraer información de valor para la toma de decisiones comerciales mediante consultas SQL sobre una base de datos de retail.

### Herramientas utilizadas

- PostgreSQL 18
- pgAdmin 4
- GitHub

### Base de datos

`retail_project`

Tablas utilizadas:

- clientes
- productos
- ventas
- categorias

### Consultas desarrolladas

**1. Rentabilidad por categoría**

Identificación de categorías con mayor volumen de ventas e ingresos estimados para orientar decisiones de inventario.

**2. Clientes sin compras**

Identificación de clientes registrados sin transacciones para desarrollar estrategias de captación comercial.

**3. Top de compras por cliente**

Identificación del producto comprado con mayor frecuencia y de la fecha de última transacción para personalizar ofertas y estrategias de fidelización.

### Técnicas SQL aplicadas

- INNER JOIN y LEFT JOIN
- GROUP BY y HAVING
- SUM, COUNT y MAX
- COALESCE
- Subconsultas correlacionadas
- ORDER BY y LIMIT
- Alias de tablas y columnas

### Instrucciones de ejecución

1. Disponer de la base de datos `retail_project` del módulo anterior.
2. Ejecutar el script complementario de preparación si todavía no existe la estructura de categorías.
3. Ejecutar `pre-entrega-modulo4.sql`.

### Consideraciones

Los ingresos se estiman utilizando el precio unitario actual de los productos. No representan ganancias netas, debido a que la base de datos no contiene información de costos.

Las tres consultas fueron ejecutadas y verificadas correctamente en PostgreSQL.
