-- Sentencias UPDATE para modificar precios, estados,
-- establecimientos, arreglos y documentos JSON.

-- 1. Actualizar el precio actual de algunos productos
UPDATE productos
SET precio_actual = 8200.00
WHERE nombre = 'Aguacate Hass x 500g';

UPDATE productos
SET precio_actual = 13500.00
WHERE nombre = 'Pan Masa Madre 600g';

-- 2. Cambiar el estado de varios pedidos
UPDATE pedidos
SET estado = 'CONFIRMADO'
WHERE id_pedido = 15 AND estado = 'PENDIENTE';

UPDATE pedidos
SET estado = 'EN_CAMINO'
WHERE id_pedido = 10 AND estado = 'EN_PREPARACION';

-- 3. Modificar informacion de un establecimiento
UPDATE establecimientos
SET descripcion = 'Frutas, verduras organicas, jugos prensados en frio y productos locales.',
    contacto = ROW('3001112233', 'atencion@mercadoverde.co', '6012223399')::info_contacto
WHERE id_establecimiento = 1;

-- 4. Actualizar un arreglo: agregar nueva etiqueta a un producto
UPDATE productos
SET etiquetas = array_append(etiquetas, 'recomendado')
WHERE id_producto = 1
  AND NOT ('recomendado' = ANY(etiquetas));

-- 5. Modificar una propiedad dentro de un documento JSONB
UPDATE productos
SET atributos_extra = jsonb_set(
    atributos_extra,
    '{presentacion}',
    '"malla compostable"'::jsonb
)
WHERE id_producto = 2;
