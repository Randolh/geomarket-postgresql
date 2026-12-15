-- Consultas para extraer nodos y atributos de documentos XML
-- almacenados en productos.ficha_tecnica mediante xpath().

-- Consulta 7.1: Extraer el texto de nodos especificos con xpath()
-- Permite consultar el origen, las condiciones de conservacion y las certificaciones
-- de cada producto desde su ficha tecnica XML.
SELECT id_producto,
       nombre,
       (xpath('/ficha_tecnica/origen/text()', ficha_tecnica))[1]::TEXT AS origen,
       (xpath('/ficha_tecnica/conservacion/text()', ficha_tecnica))[1]::TEXT AS conservacion,
       xpath('/ficha_tecnica/certificaciones/certificacion/text()', ficha_tecnica) AS certificaciones
FROM productos
WHERE ficha_tecnica IS NOT NULL;

-- Consulta 7.2: Extraer atributos XML y filtrar por contenido de nodos
-- Permite obtener los productos cuyo origen tenga atributo pais="Colombia"
-- junto con su peso o volumen y la unidad de medida.
SELECT id_producto,
       nombre,
       (xpath('/ficha_tecnica/origen/@pais', ficha_tecnica))[1]::TEXT AS pais_origen,
       (xpath('/ficha_tecnica/peso/text()', ficha_tecnica))[1]::TEXT AS peso,
       (xpath('/ficha_tecnica/peso/@unidad', ficha_tecnica))[1]::TEXT AS unidad_peso
FROM productos
WHERE xmlexists('/ficha_tecnica/origen[@pais="Colombia"]' PASSING BY REF ficha_tecnica);
