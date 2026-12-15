-- Consultas relacionales utilizando INNER JOIN entre 2 o mas tablas.

-- Consulta 3.1: INNER JOIN entre dos tablas (clientes y ciudades)
-- Permite listar cada cliente junto con el nombre de la ciudad y departamento donde reside.
SELECT c.id_cliente,
       c.nombre_completo AS cliente,
       ci.nombre AS ciudad,
       ci.departamento
FROM clientes c
INNER JOIN ciudades ci ON c.id_ciudad = ci.id_ciudad
ORDER BY ci.nombre, c.nombre_completo;

-- Consulta 3.2: INNER JOIN entre tres o mas tablas (establecimientos, vendedores y ciudades)
-- Permite consultar cada establecimiento con su vendedor responsable y su ciudad.
SELECT e.id_establecimiento,
       e.nombre AS establecimiento,
       v.nombre_completo AS vendedor,
       ci.nombre AS ciudad
FROM establecimientos e
INNER JOIN vendedores v ON e.id_vendedor = v.id_vendedor
INNER JOIN ciudades ci ON e.id_ciudad = ci.id_ciudad
ORDER BY e.id_establecimiento;

-- Consulta 3.3: Pedidos junto con los datos de sus clientes
-- Permite ver cada pedido con el nombre, telefono y correo del cliente que lo realizo.
SELECT p.id_pedido,
       p.fecha_pedido,
       p.estado,
       c.nombre_completo AS cliente,
       (c.contacto).telefono_principal AS telefono_cliente,
       (c.contacto).correo_electronico AS correo_cliente,
       p.direccion_entrega
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente
ORDER BY p.fecha_pedido DESC;

-- Consulta 3.4: Productos junto con sus categorias y establecimientos
-- Permite explorar el catalogo completo indicando categoria y negocio que ofrece cada producto.
SELECT pr.id_producto,
       pr.nombre AS producto,
       ca.nombre AS categoria,
       e.nombre AS establecimiento,
       pr.precio_actual,
       pr.stock
FROM productos pr
INNER JOIN categorias ca ON pr.id_categoria = ca.id_categoria
INNER JOIN establecimientos e ON pr.id_establecimiento = e.id_establecimiento
ORDER BY e.nombre, ca.nombre, pr.nombre;

-- Consulta 3.5: Detalle de pedidos con producto, cantidad y precio historico registrado
-- Permite auditar cada linea de compra mostrando el precio registrado al momento del pedido
-- frente al precio actual del producto.
SELECT dp.id_pedido,
       pr.nombre AS producto,
       dp.cantidad,
       dp.precio_unitario AS precio_historico_compra,
       pr.precio_actual AS precio_actual_catalogo,
       (dp.cantidad * dp.precio_unitario) AS subtotal
FROM detalles_pedido dp
INNER JOIN productos pr ON dp.id_producto = pr.id_producto
ORDER BY dp.id_pedido, dp.id_detalle;

-- Consulta 3.6: Pedidos con sus entregas a domicilio
-- Permite consultar los pedidos despachados junto con el repartidor y vehiculo asignado.
SELECT p.id_pedido,
       p.estado,
       c.nombre_completo AS cliente,
       en.nombre_repartidor,
       en.vehiculo,
       en.fecha_salida,
       en.fecha_entrega,
       en.entregado
FROM entregas en
INNER JOIN pedidos p ON en.id_pedido = p.id_pedido
INNER JOIN clientes c ON p.id_cliente = c.id_cliente
ORDER BY en.fecha_salida DESC;
