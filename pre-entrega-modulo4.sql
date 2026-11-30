-- CONSULTA 1: Rentabilidad por categoria.
-- Permite identificar las categorias con mayor actividad
-- comercial para orientar las decisiones de inventario.
-- Umbral definido en 1 unidad porque la base contiene
-- pocos registros de ventas.
-- Los ingresos se estiman usando el precio unitario actual.

SELECT
    c.nombre AS categoria,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio_unitario) AS ingreso_total
FROM public.ventas AS v
INNER JOIN public.productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN public.categorias AS c
    ON p.id_categoria = c.id_categoria
GROUP BY c.nombre
HAVING SUM(v.cantidad) > 1
ORDER BY ingreso_total DESC;

-- CONSULTA 2: Clientes sin compras.
-- Identifica clientes registrados que nunca realizaron
-- una compra, permitiendo orientar campañas comerciales
-- para incentivar su primera transaccion.

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    COALESCE(SUM(v.cantidad), 0) AS unidades_compradas
FROM public.clientes AS c
LEFT JOIN public.ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY c.id_cliente;

-- CONSULTA 3: Top de compras por cliente.
-- Identifica el producto comprado con mayor frecuencia
-- y la fecha de la ultima transaccion de cada cliente.
-- Permite personalizar ofertas y acciones de fidelizacion.
-- En caso de empate, se prioriza el menor id de producto.

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    (
        SELECT p.nombre
        FROM public.ventas AS v2
        INNER JOIN public.productos AS p
            ON v2.id_producto = p.id_producto
        WHERE v2.id_cliente = c.id_cliente
        GROUP BY p.id_producto, p.nombre
        ORDER BY COUNT(*) DESC, p.id_producto ASC
        LIMIT 1
    ) AS producto_mas_comprado,
    MAX(v.fecha_venta) AS ultima_transaccion
FROM public.clientes AS c
INNER JOIN public.ventas AS v
    ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY c.id_cliente;