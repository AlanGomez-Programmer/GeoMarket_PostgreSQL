-- 1. Acceso a una propiedad con -> (devuelve JSON)
SELECT nombre, otros -> 'marca' AS marca_json, otros -> 'nutricion' AS nutricion
FROM producto;

-- 2. Acceso a una propiedad como texto con ->> - marca de cada producto.
SELECT nombre, otros ->> 'marca' AS marca
FROM producto
ORDER BY marca;

-- 3. Acceso a objetos anidados
SELECT nombre, (otros -> 'nutricion' ->> 'calorias')::INT AS calorias
FROM producto
WHERE otros ? 'nutricion'
ORDER BY calorias DESC;

-- 4. Filtrado por contenido JSON con ->>
SELECT nombre, precio
FROM producto
WHERE otros ->> 'marca' = 'Nike';

-- 5. Filtrado por contenido JSON con @>
SELECT nombre, precio, otros -> 'promocion' ->> 'descuento' AS descuento
FROM producto
WHERE otros @> '{"promocion": {"vigente": true}}';

-- 6. Acceso a arreglos dentro del JSON
SELECT nombre, otros -> 'colores' ->> 0 AS primer_color,
    jsonb_array_length(otros -> 'colores') AS total_colores
FROM producto
WHERE otros ? 'colores';

-- 7. Precio final aplicando el descuento de la promoción guardada en el JSON.
SELECT nombre, precio,
    (otros #>> '{promocion,descuento}')::NUMERIC AS descuento,
    ROUND(precio * (1 - (otros #>> '{promocion,descuento}')::NUMERIC / 100), 2) AS precio_final
FROM producto
WHERE otros @> '{"promocion": {"vigente": true}}';