-- 1. INNER JOIN entre dos tablas: sucursales con su ciudad.
SELECT s.nombre AS sucursal, c.nombre AS ciudad, c.pais
FROM sucursal s
INNER JOIN ciudades c ON c.id = s.ciudad_id;

-- 2. INNER JOIN entre tres o más tablas
SELECT pe.id AS pedido, cl.nombre AS cliente, v.nombre AS vendedor, s.nombre AS sucursal, pe.estado_pedido
FROM pedido pe
INNER JOIN cliente cl ON cl.id = pe.cliente_id
INNER JOIN vendedor v ON v.id = pe.vendedor_id
INNER JOIN sucursal_vendedor sv ON sv.vendedor_id = v.id
INNER JOIN sucursal s ON s.id = sv.sucursal_id
ORDER BY pe.id;

-- 3. Pedidos junto con los datos de sus clientes.
SELECT pe.id AS pedido, pe.estado_pedido,
       cl.documento, cl.nombre AS cliente, cl.correo, cl.telefono,
       ci.nombre AS ciudad_cliente
FROM pedido pe
INNER JOIN cliente cl ON cl.id = pe.cliente_id
INNER JOIN ciudades ci ON ci.id = cl.ciudad_id
ORDER BY pe.id;

-- 4. Productos junto con sus categorías y los establecimientos que los ofrecen.
SELECT p.nombre AS producto, c.nombre AS categoria, s.nombre AS sucursal, sp.stock
FROM producto p
INNER JOIN categoria c ON c.id = p.categoria_id
INNER JOIN sucursal_producto sp ON sp.producto_id = p.id
INNER JOIN sucursal s ON s.id = sp.sucursal_id
ORDER BY p.nombre, s.nombre;

-- 5. Detalle de un pedido
SELECT d.pedido_id, p.nombre AS producto, d.cantidad, d.precio_producto,
       d.cantidad * d.precio_producto AS subtotal
FROM detalle_pedido d
INNER JOIN producto p ON p.id = d.producto_id
WHERE d.pedido_id = 2;

-- 6. Resumen por cliente
SELECT cl.nombre AS cliente, COUNT(DISTINCT pe.id) AS pedidos,
       SUM(d.cantidad * d.precio_producto) AS total_comprado
FROM cliente cl
INNER JOIN pedido pe ON pe.cliente_id = cl.id
INNER JOIN detalle_pedido d ON d.pedido_id = pe.id
WHERE pe.estado_pedido <> 'CANCELADO'
GROUP BY cl.nombre
ORDER BY total_comprado DESC;

-- 7. Ventas por sucursal
SELECT s.nombre AS sucursal, COUNT(DISTINCT pe.id) AS pedidos,
       SUM(d.cantidad * d.precio_producto) AS total_vendido
FROM sucursal s
INNER JOIN sucursal_vendedor sv ON sv.sucursal_id = s.id
INNER JOIN pedido pe ON pe.vendedor_id = sv.vendedor_id
INNER JOIN detalle_pedido d ON d.pedido_id = pe.id
WHERE pe.estado_pedido <> 'CANCELADO'
GROUP BY s.nombre
ORDER BY total_vendido DESC;