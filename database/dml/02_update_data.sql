UPDATE producto
SET precio = ROUND(precio * 1.10, 2)
WHERE categoria_id = (SELECT id FROM categoria WHERE nombre = 'Electrónica');

UPDATE producto
SET precio = 2.50
WHERE nombre = 'Tortrix de Chile';

UPDATE pedido
SET estado_pedido = 'ENTREGADO'
WHERE id = 5;

UPDATE pedido
SET estado_pedido = 'CONFIRMADO'
WHERE id = 10;

UPDATE pedido
SET estado_pedido = 'EN_PREPARACIÓN'
WHERE id = 7;

UPDATE sucursal
SET horario_atencion = ROW('08:00', '20:00')
WHERE nombre = 'La lejana Shop';

UPDATE sucursal
SET ubicacion = '(-73.110500, 7.126900)'
WHERE nombre = 'Busca Emoción';

UPDATE producto
SET caracteristicas = array_append(caracteristicas, 'Oferta')
WHERE nombre IN ('Laptop HP', 'Smart TV 55 pulgadas');

UPDATE producto
SET caracteristicas = array_remove(caracteristicas, 'Maíz')
WHERE nombre = 'Tortrix de Chile';

UPDATE producto
SET otros = jsonb_set(otros, '{promocion,descuento}', '20')
WHERE nombre = 'Laptop HP';

UPDATE producto
SET otros = otros || '{"garantia_meses": 24}'
WHERE nombre = 'Bicicleta de Montaña';

UPDATE sucursal_producto
SET stock = stock - 1
WHERE sucursal_id = 6
  AND producto_id = 9;