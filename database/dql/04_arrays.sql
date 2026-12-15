-- 1. Comprobar si un arreglo contiene un elemento con ANY
SELECT nombre, caracteristicas
FROM producto
WHERE 'Snack' = ANY (caracteristicas);

-- 2. Comprobar si un arreglo contiene un elemento con @>: productos que son 'Gamer'.
SELECT nombre, caracteristicas
FROM producto
WHERE caracteristicas @> ARRAY['Gamer'];

-- 3. Registros que comparten elementos con otro arreglo (&&)
SELECT nombre, caracteristicas
FROM producto
WHERE caracteristicas && ARRAY['Cómodo', 'Elegante', 'Oferta'];

-- 4. Cantidad de elementos almacenados con cardinality().
SELECT nombre, cardinality(caracteristicas) AS total_caracteristicas
FROM producto
ORDER BY total_caracteristicas DESC, nombre;

-- 5. Cantidad de elementos con array_length()
SELECT nombre, array_length(caracteristicas, 1) AS total_caracteristicas
FROM producto
WHERE array_length(caracteristicas, 1) > 2;

-- 6. Acceso por posición
SELECT nombre, caracteristicas[1] AS primera_caracteristica
FROM producto;

-- 7. unnest() - Características distintas y cuántos productos las tienen.
SELECT caracteristica, COUNT(*) AS productos
FROM producto, unnest(caracteristicas) AS caracteristica
GROUP BY caracteristica
ORDER BY productos DESC, caracteristica;