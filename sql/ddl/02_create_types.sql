-- Define los tipos de datos personalizados (compuesto y ENUM).

-- Tipo compuesto para almacenar informacion de contacto reutilizable
CREATE TYPE info_contacto AS (
    telefono_principal VARCHAR(20),
    correo_electronico VARCHAR(120),
    telefono_alternativo VARCHAR(20)
);

-- Tipo enumerado para controlar el ciclo de vida de los pedidos
CREATE TYPE estado_pedido AS ENUM (
    'PENDIENTE',
    'CONFIRMADO',
    'EN_PREPARACION',
    'EN_CAMINO',
    'ENTREGADO',
    'CANCELADO'
);
