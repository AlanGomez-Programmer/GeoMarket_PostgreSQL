-- 1. Valor total de cada detalle de pedido (cantidad * precio unitario)
SELECT id, pedido_id, producto_id, cantidad, precio_producto,
       cantidad * precio_producto AS subtotal
FROM detalle_pedido
ORDER BY pedido_id, id;

-- 2. Valor total de cada pedido
SELECT pedido_id, SUM(cantidad * precio_producto) AS total_pedido
FROM detalle_pedido
GROUP BY pedido_id
ORDER BY pedido_id;

-- 3. Incremento del 15 % sobre el precio sin modificar la información almacenada.
SELECT nombre, precio AS precio_actual,
       ROUND(precio * 1.15, 2) AS precio_con_incremento,
       ROUND(precio * 1.15 - precio, 2) AS diferencia
FROM producto;

-- 4. Valor de cada pedido aplicando un descuento del 10 %.
SELECT pedido_id,
       SUM(cantidad * precio_producto) AS total,
       ROUND(SUM(cantidad * precio_producto) * 0.10, 2) AS descuento,
       ROUND(SUM(cantidad * precio_producto) * 0.90, 2) AS total_con_descuento
FROM detalle_pedido
GROUP BY pedido_id
ORDER BY pedido_id;

-- 5. Precio histórico vs. precio actual
SELECT d.pedido_id, p.nombre, d.precio_producto AS precio_compra, p.precio AS precio_actual,
       p.precio - d.precio_producto AS variacion
FROM detalle_pedido d
INNER JOIN producto p ON p.id = d.producto_id
WHERE p.precio <> d.precio_producto;


-- 6. Igual =
SELECT nombre, precio FROM producto WHERE precio = 350;

-- 7. Distinto <>
SELECT id, estado_pedido FROM pedido WHERE estado_pedido <> 'ENTREGADO';

-- 8. Mayor que >
SELECT nombre, precio FROM producto WHERE precio > 1000;

-- 9. Menor que <
SELECT nombre, precio FROM producto WHERE precio < 50;

-- 10. Mayor o igual >=
SELECT pedido_id, producto_id, cantidad FROM detalle_pedido WHERE cantidad >= 5;

-- 11. Menor o igual <=
SELECT s.nombre AS sucursal, p.nombre AS producto, sp.stock
FROM sucursal_producto sp
INNER JOIN sucursal s ON s.id = sp.sucursal_id
INNER JOIN producto p ON p.id = sp.producto_id
WHERE sp.stock <= 10
ORDER BY sp.stock;

-- 12. Comparación sobre establecimientos
SELECT nombre, (horario_atencion).finaliza AS cierra
FROM sucursal
WHERE (horario_atencion).finaliza >= '21:00';

-- 13. AND
SELECT p.nombre, p.precio
FROM producto p
INNER JOIN categoria c ON c.id = p.categoria_id
WHERE p.precio >= 20
  AND p.precio <= 500
  AND c.nombre = 'Juguetes';

-- 14. OR
SELECT nombre, (horario_atencion).inicia AS abre, (horario_atencion).finaliza AS cierra
FROM sucursal
WHERE (horario_atencion).inicia < '08:00'
   OR (horario_atencion).finaliza >= '22:00';

-- 15. NOT
SELECT p.nombre, c.nombre AS categoria
FROM producto p
INNER JOIN categoria c ON c.id = p.categoria_id
WHERE NOT c.nombre = 'Alimentos';

-- 16. AND + OR + NOT
SELECT pe.id, ci.nombre AS ciudad, pe.estado_pedido, SUM(d.cantidad * d.precio_producto) AS total
FROM pedido pe
INNER JOIN sucursal_vendedor sv ON sv.vendedor_id = pe.vendedor_id
INNER JOIN sucursal s ON s.id = sv.sucursal_id
INNER JOIN ciudades ci ON ci.id = s.ciudad_id
INNER JOIN detalle_pedido d ON d.pedido_id = pe.id
WHERE NOT pe.estado_pedido = 'CANCELADO'
GROUP BY pe.id, ci.nombre, ci.pais, pe.estado_pedido
HAVING ci.pais = 'Colombia'
    OR SUM(d.cantidad * d.precio_producto) > 5000
ORDER BY pe.id;