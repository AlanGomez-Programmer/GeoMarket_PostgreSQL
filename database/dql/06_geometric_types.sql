-- 1. Coordenadas de los establecimientos (x = longitud, y = latitud).
SELECT nombre, ubicacion, ubicacion[0] AS longitud, ubicacion[1] AS latitud
FROM sucursal;

-- 2. Operador <-> distancia.
SELECT nombre, ROUND((ubicacion <-> point '(-90.513500, 14.642000)')::NUMERIC, 6) AS distancia_grados
FROM sucursal
ORDER BY ubicacion <-> point '(-90.513500, 14.642000)'
LIMIT 3;

-- 3. Operador <-> entre establecimientos
SELECT a.nombre AS sucursal_a, b.nombre AS sucursal_b,
       ROUND((a.ubicacion <-> b.ubicacion)::NUMERIC, 6) AS distancia_grados
FROM sucursal a
INNER JOIN sucursal b ON a.ciudad_id = b.ciudad_id AND a.id < b.id;

-- 4. Operadores >^ y <<: sucursales al norte (latitud mayor) y al oeste (longitud menor) de 'Max'.
SELECT s.nombre,
       s.ubicacion >^ m.ubicacion AS esta_al_norte,
       s.ubicacion << m.ubicacion AS esta_al_oeste
FROM sucursal s
CROSS JOIN (SELECT ubicacion FROM sucursal WHERE nombre = 'Max') m
WHERE s.nombre <> 'Max';

-- 5. Operador @> (contiene).
SELECT cs.nombre_zona, dueno.nombre AS sucursal_de_la_zona, s.nombre AS sucursal_dentro
FROM cobertura_sucursal cs
INNER JOIN sucursal dueno ON dueno.id = cs.sucursal_id
INNER JOIN sucursal s ON cs.cobertura @> s.ubicacion
ORDER BY cs.nombre_zona, s.nombre;

-- 6. Operador <@ (está contenido en) - qué zonas cubren una dirección de entrega?
SELECT s.nombre AS sucursal, cs.nombre_zona
FROM cobertura_sucursal cs
INNER JOIN sucursal s ON s.id = cs.sucursal_id
WHERE point '(-90.500000, 14.630000)' <@ cs.cobertura;

-- 7. Funciones geométricas: número de vértices, centro aproximado y área de cada zona.
SELECT nombre_zona,
       npoints(cobertura) AS vertices,
       center(box(cobertura)) AS centro_aproximado,
       ROUND(area(box(cobertura))::NUMERIC, 6) AS area_caja_grados2
FROM cobertura_sucursal
ORDER BY nombre_zona;

-- 8. Operador && (se superponen) - zonas de cobertura que se cruzan entre sí.
SELECT a.nombre_zona AS zona_a, b.nombre_zona AS zona_b
FROM cobertura_sucursal a
INNER JOIN cobertura_sucursal b ON a.id < b.id AND a.cobertura && b.cobertura;