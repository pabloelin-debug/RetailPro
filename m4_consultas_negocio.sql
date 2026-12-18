SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;
WITH facturacion_productos AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_productos
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS clasificacion
FROM facturacion_productos;
-- HALLAZGOS DE NEGOCIO

-- 1. El producto 1 concentra el 55,87% de
-- la facturacion total de marzo de 2024.

-- 2. El 100% de los clientes registrados
-- realizaron dos pedidos durante el periodo.

-- 3. Solo dos de los seis productos superan
-- el promedio de facturacion por producto.
-- Ambos concentran el 76,82% de los ingresos.