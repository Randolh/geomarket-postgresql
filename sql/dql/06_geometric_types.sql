-- Consultas sobre tipos geometricos nativos POINT y POLYGON.
-- Operadores utilizados:
-- <-> : distancia euclidiana en el plano entre dos geometrias
-- <@ : verifica si un POINT esta contenido dentro de un POLYGON
-- @> : verifica si un POLYGON contiene un POINT

-- Consulta 6.1: Consultar las coordenadas geograficas de los establecimientos
-- Permite obtener el punto completo y extraer por separado latitud (indice 0) y longitud (indice 1).
SELECT id_establecimiento,
       nombre,
       ubicacion,
       ubicacion[0] AS latitud,
       ubicacion[1] AS longitud
FROM establecimientos
ORDER BY id_establecimiento;

-- Consulta 6.2: Comparacion y distancia entre ubicaciones usando operador geometrico (<->)
-- Permite calcular la distancia plana entre cada establecimiento y un punto de referencia
-- en Bogota (4.6500, -74.0600), ordenando del mas cercano al mas lejano.
SELECT id_establecimiento,
       nombre,
       ubicacion,
       ROUND((ubicacion <-> POINT(4.6500, -74.0600))::NUMERIC, 6) AS distancia_plana
FROM establecimientos
ORDER BY distancia_plana ASC;

-- Consulta 6.3: Verificar si una ubicacion se encuentra dentro de una zona de cobertura (POLYGON)
-- A) Comprueba que establecimientos tienen su propia sede dentro de su zona de cobertura (<@).
SELECT id_establecimiento,
       nombre,
       ubicacion,
       (ubicacion <@ zona_cobertura) AS sede_dentro_de_cobertura
FROM establecimientos;

-- B) Identifica que entregas a domicilio cayeron dentro de la zona de cobertura
-- del establecimiento correspondiente (@>).
SELECT en.id_entrega,
       p.id_pedido,
       e.nombre AS establecimiento,
       en.punto_entrega,
       (e.zona_cobertura @> en.punto_entrega) AS dentro_zona_cobertura
FROM entregas en
INNER JOIN pedidos p ON en.id_pedido = p.id_pedido
INNER JOIN establecimientos e ON p.id_establecimiento = e.id_establecimiento
ORDER BY en.id_entrega;
