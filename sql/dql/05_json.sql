-- Consultas sobre columnas JSON usando operadores -> y ->>.

-- Consulta 5.1: Acceso a una propiedad manteniendo el formato JSON (->)
-- Permite obtener la seccion 'horario' y el arreglo 'metodos_pago' como objetos JSON.
SELECT id_establecimiento,
       nombre,
       configuracion -> 'horario' AS horario_json,
       configuracion -> 'metodos_pago' AS metodos_pago_json
FROM establecimientos;

-- Consulta 5.2: Acceso a una propiedad como texto (->>)
-- Permite extraer en texto plano el origen, la hora de apertura y valores anidados.
SELECT id_producto,
       nombre,
       atributos_extra ->> 'origen' AS origen_texto,
       atributos_extra -> 'nutricion' ->> 'calorias' AS calorias
FROM productos
WHERE atributos_extra ->> 'origen' IS NOT NULL
   OR atributos_extra -> 'nutricion' IS NOT NULL;

-- Consulta 5.3: Filtrado de registros utilizando el contenido del JSON
-- Permite buscar productos cuyo origen sea 'Antioquia' y establecimientos
-- cuya hora de apertura sea '07:00'.
SELECT id_producto,
       nombre,
       atributos_extra ->> 'origen' AS origen,
       precio_actual
FROM productos
WHERE atributos_extra ->> 'origen' = 'Antioquia';

SELECT id_establecimiento,
       nombre,
       configuracion -> 'horario' ->> 'apertura' AS apertura,
       configuracion -> 'horario' ->> 'cierre' AS cierre
FROM establecimientos
WHERE configuracion -> 'horario' ->> 'apertura' = '07:00';
