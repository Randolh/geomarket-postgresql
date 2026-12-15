-- Consultas con operadores aritmeticos, de comparacion y logicos.

-- A. Operadores aritmeticos

-- Consulta 2.1: Valor total de cada detalle de pedido
-- Permite calcular el subtotal multiplicando la cantidad por el precio unitario registrado.
SELECT id_detalle,
       id_pedido,
       id_producto,
       cantidad,
       precio_unitario,
       (cantidad * precio_unitario) AS valor_total_detalle
FROM detalles_pedido;

-- Consulta 2.2: Valor total de cada pedido
-- Permite sumar los subtotales de todos los productos incluidos en cada pedido.
SELECT id_pedido,
       SUM(cantidad * precio_unitario) AS valor_total_pedido
FROM detalles_pedido
GROUP BY id_pedido
ORDER BY id_pedido;

-- Consulta 2.3: Simulacion de incremento porcentual sin modificar datos
-- Permite proyectar un incremento del 10% sobre el precio actual de los productos.
SELECT id_producto,
       nombre,
       precio_actual AS precio_vigente,
       ROUND(precio_actual * 1.10, 2) AS precio_proyectado_10_pct
FROM productos;

-- Consulta 2.4: Valor de un pedido aplicando un descuento
-- Permite calcular el total de cada pedido aplicando un 15% de descuento promocional.
SELECT id_pedido,
       SUM(cantidad * precio_unitario) AS total_bruto,
       ROUND(SUM(cantidad * precio_unitario) * 0.15, 2) AS descuento_15_pct,
       ROUND(SUM(cantidad * precio_unitario) * 0.85, 2) AS total_con_descuento
FROM detalles_pedido
GROUP BY id_pedido
ORDER BY id_pedido;

-- B. Operadores de comparacion (=, <>, >, <, >=, <=)

-- Consulta 2.5: Uso de = y <>
-- Permite consultar productos de la categoria 1 excluyendo aquellos con stock igual a 0.
SELECT id_producto, nombre, id_categoria, stock
FROM productos
WHERE id_categoria = 1
  AND stock <> 0;

-- Consulta 2.6: Uso de > y <
-- Permite filtrar detalles de pedido con cantidad mayor a 1 y precio unitario menor a 15,000.
SELECT id_detalle, id_pedido, id_producto, cantidad, precio_unitario
FROM detalles_pedido
WHERE cantidad > 1
  AND precio_unitario < 15000;

-- Consulta 2.7: Uso de >= y <=
-- Permite listar productos con precio entre 10,000 y 25,000 inclusive y establecimientos activos desde 2026.
SELECT id_producto, nombre, precio_actual
FROM productos
WHERE precio_actual >= 10000
  AND precio_actual <= 25000;

SELECT id_establecimiento, nombre, fecha_registro
FROM establecimientos
WHERE id_ciudad >= 2
  AND id_ciudad <= 4;

-- C. Operadores logicos (AND, OR, NOT)

-- Consulta 2.8: Uso de AND
-- Permite encontrar productos organicos o de despensa con precio menor o igual a 15,000 y stock >= 40.
SELECT id_producto, nombre, id_categoria, precio_actual, stock
FROM productos
WHERE id_categoria IN (1, 6)
  AND precio_actual <= 15000
  AND stock >= 40;

-- Consulta 2.9: Uso de OR
-- Permite identificar establecimientos ubicados en Bogota (ciudad 1) o Medellin (ciudad 2).
SELECT id_establecimiento, nombre, id_ciudad, activo
FROM establecimientos
WHERE id_ciudad = 1
   OR id_ciudad = 2;

-- Consulta 2.10: Uso de NOT
-- Permite consultar pedidos que NO estan cancelados ni pendientes.
SELECT id_pedido, id_cliente, estado, fecha_pedido
FROM pedidos
WHERE NOT (estado = 'CANCELADO' OR estado = 'PENDIENTE')
ORDER BY fecha_pedido DESC;
