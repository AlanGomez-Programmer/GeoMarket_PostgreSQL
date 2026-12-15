-- 1. xpath() - número de factura (atributo) y total de cada pedido.
SELECT id,
       (xpath('/factura/@numero', factura))[1]::TEXT AS numero_factura,
       (xpath('/factura/total/text()', factura))[1]::TEXT::NUMERIC AS total
FROM pedido
ORDER BY id;

-- 2. xpath() - método de pago y fecha de cada factura.
SELECT id,
       (xpath('/factura/metodo_pago/text()', factura))[1]::TEXT AS metodo_pago,
       (xpath('/factura/fecha/text()', factura))[1]::TEXT::DATE AS fecha
FROM pedido
ORDER BY fecha;

-- 3. Filtrar por un valor del XML - facturas con descuento mayor a 0.
SELECT id, estado_pedido,
       (xpath('/factura/descuento/text()', factura))[1]::TEXT::NUMERIC AS descuento
FROM pedido
WHERE (xpath('/factura/descuento/text()', factura))[1]::TEXT::NUMERIC > 0;

-- 4. xpath_exists() -  facturas pagadas en efectivo.
SELECT id, estado_pedido
FROM pedido
WHERE xpath_exists('/factura[metodo_pago="Efectivo"]', factura);

-- 5. XMLTABLE - convierte la factura en columnas.
SELECT pe.id, f.numero, f.fecha, f.subtotal, f.iva, f.descuento, f.total
FROM pedido pe,
     XMLTABLE('/factura' PASSING pe.factura
              COLUMNS numero TEXT PATH '@numero',
                      fecha DATE PATH 'fecha',
                      subtotal NUMERIC PATH 'subtotal',
                      iva NUMERIC PATH 'iva',
                      descuento NUMERIC PATH 'descuento',
                      total NUMERIC PATH 'total') AS f
ORDER BY pe.id;