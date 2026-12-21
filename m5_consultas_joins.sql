-- Consulta 1: Vista base del proyecto
-- Proposito: integrar la informacion comercial para Power BI.

SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.ciudad,
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;


-- Hallazgo: Las 10 ventas registradas corresponden
-- a 5 clientes de distintas ciudades y 4 categorias.

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Proposito: identificar clientes para acciones de CRM.

SELECT
    c.nombre AS cliente,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;


-- Hallazgo: 2 de los 7 clientes registrados nunca compraron.
-- CRM puede realizar acciones para incentivar su primera compra.

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Proposito: identificar productos sin movimiento comercial.

SELECT
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos AS p
INNER JOIN categorias AS cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;


-- Hallazgo: 1 de los 7 productos no registra ventas.
-- Producto debe evaluar la promocion comercial de Webcam HD.

-- Consulta 4: Consolidado por canal (UNION ALL)
-- Proposito: comparar la facturacion de dos periodos.

SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primer periodo' AS canal
    FROM ventas
    WHERE fecha_venta >= '2024-03-01'
      AND fecha_venta < '2024-03-11'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segundo periodo' AS canal
    FROM ventas
    WHERE fecha_venta >= '2024-03-11'
      AND fecha_venta < '2024-04-01'
) AS consolidado
GROUP BY canal;


-- Hallazgo: El primer periodo concentra el 56,18%
-- de la facturacion total, superando al segundo periodo.