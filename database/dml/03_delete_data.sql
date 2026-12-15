DELETE FROM detalle_pedido
WHERE pedido_id = 3;

DELETE FROM pedido
WHERE id = 3
AND estado_pedido = 'CANCELADO';

DELETE FROM sucursal_producto
WHERE sucursal_id = 1
AND producto_id = 14;

DELETE FROM sucursal_producto
WHERE sucursal_id = 1
AND producto_id = 7;