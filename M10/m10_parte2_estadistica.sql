SELECT TOP 5 *
FROM ventas;

SELECT
    AVG(cantidad * precio_unitario) AS media
FROM ventas;

SELECT DISTINCT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY cantidad * precio_unitario)
    OVER () AS mediana
FROM ventas;

SELECT DISTINCT
    PERCENTILE_CONT(0.25)
        WITHIN GROUP (ORDER BY cantidad * precio_unitario)
        OVER () AS Q1,
    PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY cantidad * precio_unitario)
        OVER () AS Q3
FROM ventas;

SELECT
    900 - 190 AS IQR,
    190 - 1.5 * (900 - 190) AS limite_inferior,
    900 + 1.5 * (900 - 190) AS limite_superior;


SELECT
    id_venta,
    cantidad,
    precio_unitario,
    cantidad * precio_unitario AS total_venta
FROM ventas
WHERE cantidad * precio_unitario < -875
   OR cantidad * precio_unitario > 1965;

SELECT
    v.id_venta,
    p.nombre_producto,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN productos p
    ON v.id_producto = p.id_producto
WHERE v.cantidad * v.precio_unitario > 1965;