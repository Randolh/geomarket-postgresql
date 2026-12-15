-- Consultas con clausulas WHERE y ORDER BY.

-- Consultas con WHERE (minimo 5)

-- Consulta 1.1: Filtro por valor exacto
-- Permite obtener todos los establecimientos ubicados en la ciudad con id 1 (Bogota).
SELECT id_establecimiento, nombre, ubicacion
FROM establecimientos
WHERE id_ciudad = 1;

-- Consulta 1.2: Filtro por rango numerico
-- Permite consultar productos cuyo precio actual esta entre 8,000 y 20,000.
SELECT id_producto, nombre, precio_actual, stock
FROM productos
WHERE precio_actual BETWEEN 8000 AND 20000;

-- Consulta 1.3: Filtro por comparacion de fechas
-- Permite obtener los pedidos realizados a partir del 15 de noviembre de 2026.
SELECT id_pedido, id_cliente, fecha_pedido, estado
FROM pedidos
WHERE fecha_pedido >= '2026-11-15 00:00:00';

-- Consulta 1.4: Combinacion de condiciones
-- Permite buscar productos disponibles con stock superior a 30 unidades y precio menor a 15,000.
SELECT id_producto, nombre, precio_actual, stock
FROM productos
WHERE disponible = TRUE
  AND stock > 30
  AND precio_actual < 15000;

-- Consulta 1.5: Busqueda de registros segun su estado
-- Permite listar los pedidos que se encuentran actualmente en camino o en preparacion.
SELECT id_pedido, id_cliente, id_establecimiento, estado, direccion_entrega
FROM pedidos
WHERE estado IN ('EN_CAMINO', 'EN_PREPARACION');

-- Consultas con ORDER BY (minimo 4)

-- Consulta 1.6: Orden ascendente (ASC)
-- Permite listar las categorias ordenadas alfabeticamente de la A a la Z.
SELECT id_categoria, nombre, activa
FROM categorias
ORDER BY nombre ASC;

-- Consulta 1.7: Orden descendente (DESC)
-- Permite ver los productos ordenados del mas costoso al mas economico.
SELECT id_producto, nombre, precio_actual
FROM productos
ORDER BY precio_actual DESC;

-- Consulta 1.8: Ordenamiento por mas de una columna
-- Permite ordenar los pedidos primero por estado (ASC) y luego por fecha mas reciente (DESC).
SELECT id_pedido, estado, fecha_pedido, id_cliente
FROM pedidos
ORDER BY estado ASC, fecha_pedido DESC;

-- Consulta 1.9: Ordenamiento de resultados calculados
-- Permite ordenar los detalles de pedido de mayor a menor valor total (cantidad * precio_unitario).
SELECT id_detalle,
       id_pedido,
       id_producto,
       cantidad,
       precio_unitario,
       (cantidad * precio_unitario) AS subtotal
FROM detalles_pedido
ORDER BY subtotal DESC;
