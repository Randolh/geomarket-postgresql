-- Crea las 9 tablas del modelo con sus restricciones (PK, FK, UNIQUE, CHECK, NOT NULL y DEFAULT).

CREATE TABLE ciudades (
    id_ciudad SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(20) NOT NULL UNIQUE,
    activa BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE vendedores (
    id_vendedor SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    documento VARCHAR(30) NOT NULL UNIQUE,
    contacto info_contacto NOT NULL,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    id_ciudad INTEGER NOT NULL REFERENCES ciudades (id_ciudad) ON UPDATE CASCADE ON DELETE RESTRICT,
    nombre_completo VARCHAR(150) NOT NULL,
    documento VARCHAR(30) NOT NULL UNIQUE,
    contacto info_contacto NOT NULL,
    direccion TEXT NOT NULL,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE establecimientos (
    id_establecimiento SERIAL PRIMARY KEY,
    id_ciudad INTEGER NOT NULL REFERENCES ciudades (id_ciudad) ON UPDATE CASCADE ON DELETE RESTRICT,
    id_vendedor INTEGER NOT NULL REFERENCES vendedores (id_vendedor) ON UPDATE CASCADE ON DELETE RESTRICT,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    contacto info_contacto NOT NULL,
    ubicacion POINT NOT NULL,
    zona_cobertura POLYGON NOT NULL,
    dias_atencion VARCHAR(20)[] NOT NULL,
    configuracion JSONB,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    activa BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    id_establecimiento INTEGER NOT NULL REFERENCES establecimientos (id_establecimiento) ON UPDATE CASCADE ON DELETE RESTRICT,
    id_categoria INTEGER NOT NULL REFERENCES categorias (id_categoria) ON UPDATE CASCADE ON DELETE RESTRICT,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_actual NUMERIC(10, 2) NOT NULL CHECK (precio_actual > 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    etiquetas TEXT[] NOT NULL,
    atributos_extra JSONB,
    ficha_tecnica XML,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes (id_cliente) ON UPDATE CASCADE ON DELETE RESTRICT,
    id_establecimiento INTEGER NOT NULL REFERENCES establecimientos (id_establecimiento) ON UPDATE CASCADE ON DELETE RESTRICT,
    fecha_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado estado_pedido NOT NULL DEFAULT 'PENDIENTE',
    direccion_entrega TEXT NOT NULL,
    observaciones TEXT
);

CREATE TABLE detalles_pedido (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES pedidos (id_pedido) ON UPDATE CASCADE ON DELETE RESTRICT,
    id_producto INTEGER NOT NULL REFERENCES productos (id_producto) ON UPDATE CASCADE ON DELETE RESTRICT,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10, 2) NOT NULL CHECK (precio_unitario > 0),
    UNIQUE (id_pedido, id_producto)
);

CREATE TABLE entregas (
    id_entrega SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL UNIQUE REFERENCES pedidos (id_pedido) ON UPDATE CASCADE ON DELETE RESTRICT,
    nombre_repartidor VARCHAR(150) NOT NULL,
    vehiculo VARCHAR(60) NOT NULL,
    punto_entrega POINT NOT NULL,
    fecha_salida TIMESTAMP,
    fecha_entrega TIMESTAMP,
    entregado BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK (fecha_entrega IS NULL OR fecha_salida IS NULL OR fecha_entrega >= fecha_salida)
);
