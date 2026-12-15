-- Consultas sobre columnas de tipo ARRAY en establecimientos y productos.

-- Consulta 4.1: Comprobar si un arreglo contiene determinado elemento
-- Permite buscar productos que tengan la etiqueta 'vegano' y establecimientos
-- que atiendan los dias 'Domingo'.
SELECT id_producto, nombre, etiquetas
FROM productos
WHERE 'vegano' = ANY(etiquetas);

SELECT id_establecimiento, nombre, dias_atencion
FROM establecimientos
WHERE dias_atencion @> ARRAY['Domingo']::VARCHAR[];

-- Consulta 4.2: Buscar registros que compartan elementos con otro arreglo
-- Permite encontrar productos que compartan al menos una etiqueta con
-- el conjunto ['organico', 'sin_azucar', 'artesanal'].
SELECT id_producto, nombre, etiquetas
FROM productos
WHERE etiquetas && ARRAY['organico', 'sin_azucar', 'artesanal']::TEXT[];

-- Consulta 4.3: Consultar la cantidad de elementos almacenados en un arreglo
-- Permite conocer cuantas etiquetas tiene cada producto y cuantos dias a la semana
-- atiende cada establecimiento.
SELECT id_producto,
       nombre,
       etiquetas,
       cardinality(etiquetas) AS cantidad_etiquetas
FROM productos
ORDER BY cantidad_etiquetas DESC, nombre;

SELECT id_establecimiento,
       nombre,
       dias_atencion,
       array_length(dias_atencion, 1) AS total_dias_atencion
FROM establecimientos
ORDER BY total_dias_atencion DESC;
