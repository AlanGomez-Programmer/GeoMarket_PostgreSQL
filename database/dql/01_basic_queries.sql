-- 1. Filtro por valor exacto
SELECT id, nombre, precio
FROM producto
WHERE categoria_id = (SELECT id FROM categoria WHERE nombre = 'Electrónica');

-- 2. Rango numérico
SELECT nombre, precio
FROM producto
WHERE precio BETWEEN 100 AND 1000;

-- 3. Comparación de fechas
SELECT sucursal_id, producto_id, stock, fecha_ingreso
FROM sucursal_producto
WHERE fecha_ingreso >= '2026-10-15';

-- 4. Comparación de fechas
SELECT id, estado_pedido, (xpath('/factura/fecha/text()', factura))[1]::TEXT::DATE AS fecha_factura
FROM pedido
WHERE (xpath('/factura/fecha/text()', factura))[1]::TEXT::DATE BETWEEN '2026-12-01' AND '2026-12-31';

-- 5. Combinación de condiciones
SELECT s.nombre, (s.horario_atencion).inicia AS abre
FROM sucursal s
WHERE (s.horario_atencion).inicia <= '09:00'
  AND s.ciudad_id IN (SELECT id FROM ciudades WHERE pais = 'Guatemala');

-- 6. Búsqueda por estado
SELECT id, cliente_id, estado_pedido
FROM pedido
WHERE estado_pedido IN ('PENDIENTE', 'CONFIRMADO', 'EN_PREPARACIÓN', 'EN_CAMINO');

-- 7. Búsqueda por estado
SELECT id, cliente_id, vendedor_id
FROM pedido
WHERE estado_pedido = 'CANCELADO';

-- 8. Tipo personalizado
SELECT nombre, telefono, (telefono_alternativo).telefono_alterno AS telefono_alterno
FROM cliente
WHERE telefono_alternativo IS NOT NULL;

-- 9. Orden ascendente
SELECT nombre, precio
FROM producto
ORDER BY precio ASC;

-- 10. Orden descendente
SELECT sucursal_id, producto_id, fecha_ingreso
FROM sucursal_producto
ORDER BY fecha_ingreso DESC;

-- 11. Orden por más de una columna
SELECT c.nombre AS categoria, p.nombre AS producto, p.precio
FROM producto p
INNER JOIN categoria c ON c.id = p.categoria_id
ORDER BY c.nombre ASC, p.precio DESC;

-- 12. Orden por resultado calculado
SELECT pedido_id, SUM(cantidad * precio_producto) AS total
FROM detalle_pedido
GROUP BY pedido_id
ORDER BY total DESC;

-- 13. Orden por resultado calculado
SELECT s.nombre AS sucursal, SUM(sp.stock * p.precio) AS valor_inventario
FROM sucursal_producto sp
INNER JOIN sucursal s ON s.id = sp.sucursal_id
INNER JOIN producto p ON p.id = sp.producto_id
GROUP BY s.nombre
ORDER BY valor_inventario DESC;