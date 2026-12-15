-- Sentencias DELETE que demuestran el respeto por la integridad
-- referencial sin desactivar restricciones.

-- 1. Demostracion controlada de integridad referencial:
-- Intentar eliminar una ciudad que tiene clientes y establecimientos asociados
-- provoca una violacion de clave foranea.
-- Se captura la excepcion en un bloque DO para documentar el comportamiento
-- sin interrumpir la ejecucion completa del script.
DO $$
BEGIN
    DELETE FROM ciudades WHERE id_ciudad = 1;
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'Integridad referencial verificada: no se puede eliminar la ciudad 1 porque tiene registros relacionados.';
END $$;

-- 2. Eliminar un detalle especifico de un pedido cancelado
DELETE FROM detalles_pedido
WHERE id_pedido = 4 AND id_producto = 8;

-- 3. Eliminar el resto de detalles del pedido cancelado
-- para luego poder eliminar el pedido sin violar la clave foranea
DELETE FROM detalles_pedido
WHERE id_pedido = 16;

-- 4. Eliminar el pedido cancelado una vez liberadas sus dependencias
DELETE FROM pedidos
WHERE id_pedido = 16 AND estado = 'CANCELADO';
