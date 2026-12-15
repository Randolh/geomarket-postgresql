# GeoMarket - Plataforma de Gestion de Mercados y Entregas (PostgreSQL)

## 1. Nombre y Descripcion del Proyecto

**GeoMarket** es una base de datos relacional disenada en PostgreSQL para gestionar la operacion de una plataforma de mercados locales y entregas a domicilio. Permite administrar ciudades, vendedores, clientes, establecimientos comerciales, categorias, catalogos de productos, pedidos con historico de precios, detalles de compra y entregas a domicilio, combinando datos estructurados y semiestructurados (`ARRAY`, `JSON`, `XML`) junto con tipos geometricos nativos (`POINT`, `POLYGON`).

---

## 2. Tecnologias Utilizadas

- **Motor de base de datos:** PostgreSQL
- **Version utilizada:** PostgreSQL 17 (ejecutado en contenedor Docker)
- **Herramientas de administracion:** pgAdmin 4 (Docker) y consola `psql`

---

## 3. Modelo de Datos

El modelo esta compuesto por **9 tablas** principales:

- `ciudades`: ciudades donde opera GeoMarket (1:N con `clientes` y `establecimientos`).
- `vendedores`: duenos o responsables de los negocios (1:N con `establecimientos`).
- `clientes`: usuarios que realizan pedidos (1:N con `pedidos`).
- `establecimientos`: comercios con ubicacion `POINT`, zona de cobertura `POLYGON`, dias de atencion y configuracion `JSON` (1:N con `productos` y `pedidos`).
- `categorias`: clasificacion de productos (1:N con `productos`).
- `productos`: catalogo ofrecido por cada establecimiento; incluye precio vigente, stock, etiquetas `ARRAY`, atributos `JSON` y ficha tecnica `XML`.
- `pedidos`: ordenes de compra realizadas por clientes a un establecimiento con ciclo de vida controlado por `ENUM`.
- `detalles_pedido`: tabla asociativa que resuelve la relacion muchos a muchos (N:M) entre `pedidos` y `productos`, conservando `cantidad` y el `precio_unitario` historico al momento de la compra.
- `entregas`: registro logistico de entrega a domicilio asociado a un pedido (1:1 mediante `UNIQUE (id_pedido)`), con repartidor, vehiculo y `punto_entrega` (`POINT`).

### Diagrama Entidad-Relacion
![Modelo Entidad-Relacion](docs/modelo_entidad_relacion.png)

### Diagrama Relacional
![Modelo Relacional](docs/modelo_relacional.png)

---

## 4. Tipos de Datos Especiales Implementados

- **Tipo personalizado (`info_contacto`):** tipo compuesto con `telefono_principal`, `correo_electronico` y `telefono_alternativo`, utilizado en `vendedores`, `clientes` y `establecimientos` para estandarizar los datos de contacto.
- **Tipo enumerado (`estado_pedido`):** `ENUM` con los estados `PENDIENTE`, `CONFIRMADO`, `EN_PREPARACION`, `EN_CAMINO`, `ENTREGADO` y `CANCELADO` para garantizar estados validos en `pedidos.estado`.
- **`POINT`:** utilizado en `establecimientos.ubicacion` y `entregas.punto_entrega` para almacenar coordenadas bidimensionales.
- **`POLYGON`:** utilizado en `establecimientos.zona_cobertura` para delimitar el area de cobertura de cada establecimiento.
- **`ARRAY`:** utilizado en `establecimientos.dias_atencion` (`VARCHAR(20)[]`) y `productos.etiquetas` (`TEXT[]`) para almacenar listas de valores y consultar por coincidencia de elementos.
- **`JSONB`:** utilizado en `establecimientos.configuracion` y `productos.atributos_extra` (variante binaria de `JSON` en PostgreSQL) para guardar propiedades variables, arreglos y objetos anidados con mejor rendimiento en consultas y actualizaciones.
- **`XML`:** utilizado en `productos.ficha_tecnica` para almacenar fichas tecnicas estructuradas con nodos y atributos validados por el motor.

---

## 5. Estructura del Proyecto

```text
geomarket-postgresql/
├── README.md
├── docs/
│   ├── modelo_entidad_relacion.png
│   ├── modelo_relacional.png
│   └── investigacion.md
├── sql/
│   ├── ddl/
│   │   ├── 01_create_database.sql    # Creacion de la base de datos geomarket
│   │   ├── 02_create_types.sql       # Tipos info_contacto y estado_pedido
│   │   └── 03_create_tables.sql      # Definicion de las 9 tablas y restricciones (PK, FK, UNIQUE, CHECK)
│   ├── dml/
│   │   ├── 01_insert_data.sql        # Carga inicial de datos de prueba
│   │   ├── 02_update_data.sql        # 5+ sentencias UPDATE (precios, estados, ARRAY, JSON)
│   │   └── 03_delete_data.sql        # Demostracion controlada de FK y sentencias DELETE
│   └── dql/
│       ├── 01_basic_queries.sql      # Consultas con WHERE y ORDER BY
│       ├── 02_operators.sql          # Operadores aritmeticos, comparacion y logicos
│       ├── 03_joins.sql              # Consultas con INNER JOIN (2 y 3+ tablas)
│       ├── 04_arrays.sql             # Consultas sobre columnas ARRAY
│       ├── 05_json.sql               # Consultas JSON con -> y ->>
│       ├── 06_geometric_types.sql    # Consultas sobre POINT y POLYGON
│       └── 07_xml.sql                # Consultas XML con xpath() y xmlexists()
└── evidences/
    ├── database_created.png
    ├── tables_created_01.png
    ├── tables_created_02.png
    ├── queries_executed_01.png
    └── queries_executed_02.png
```

---

## 6. Instrucciones de Instalacion y Ejecucion

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/Randolh/geomarket-postgresql.git
   cd geomarket-postgresql
   ```

Ejecutar los scripts estrictamente en el siguiente orden desde `psql` (o en el Query Tool de pgAdmin 4):

2. **Crear la base de datos** (conectado a `postgres`):
   ```bash
   psql -U root -d postgres -f sql/ddl/01_create_database.sql
   ```
3. **Ejecutar los scripts DDL** (conectado a `geomarket`):
   ```bash
   psql -U root -d geomarket -f sql/ddl/02_create_types.sql
   psql -U root -d geomarket -f sql/ddl/03_create_tables.sql
   ```
4. **Ejecutar los scripts DML** (conectado a `geomarket`):
   ```bash
   psql -U root -d geomarket -f sql/dml/01_insert_data.sql
   psql -U root -d geomarket -f sql/dml/02_update_data.sql
   psql -U root -d geomarket -f sql/dml/03_delete_data.sql
   ```
5. **Ejecutar los scripts DQL** (conectado a `geomarket`):
   ```bash
   psql -U root -d geomarket -f sql/dql/01_basic_queries.sql
   psql -U root -d geomarket -f sql/dql/02_operators.sql
   psql -U root -d geomarket -f sql/dql/03_joins.sql
   psql -U root -d geomarket -f sql/dql/04_arrays.sql
   psql -U root -d geomarket -f sql/dql/05_json.sql
   psql -U root -d geomarket -f sql/dql/06_geometric_types.sql
   psql -U root -d geomarket -f sql/dql/07_xml.sql
   ```
6. **Verificar la creacion e insercion:**
   ```sql
   \dt
   SELECT COUNT(*) FROM productos;
   SELECT COUNT(*) FROM pedidos;
   ```

---

## 7. Consultas Desarrolladas

- `01_basic_queries.sql`: filtros por valores exactos, rangos, fechas, condiciones combinadas y estados (`WHERE`), ademas de ordenamientos simples, multiples y calculados (`ORDER BY`).
- `02_operators.sql`: calculo de subtotales, totales por pedido, proyecciones porcentuales y descuentos (aritmeticos), filtros de comparacion y combinaciones logicas (`AND`, `OR`, `NOT`).
- `03_joins.sql`: cruce de informacion entre clientes, ciudades, vendedores, establecimientos, categorias, productos, pedidos, detalles historicos y entregas.
- `04_arrays.sql`: busqueda de etiquetas y dias de atencion con `ANY`, `@>`, `&&` y conteo de elementos con `cardinality()` y `array_length()`.
- `05_json.sql`: extraccion de objetos (`->`), valores en texto (`->>`) y filtrado sobre configuraciones y atributos anidados.
- `06_geometric_types.sql`: lectura de coordenadas, calculo de distancias planas (`<->`) y validacion de puntos dentro de zonas de cobertura (`<@`, `@>`).
- `07_xml.sql`: extraccion de nodos y atributos de fichas tecnicas XML mediante `xpath()` y `xmlexists()`.

---

## 8. Investigacion Adicional

El detalle completo de la investigacion sobre tipos geometricos nativos, tipo `XML`, funciones XPath, comparativa tecnica entre `JSON` y `XML`, ventajas, limitaciones y fuentes consultadas se encuentra en [docs/investigacion.md](docs/investigacion.md).

---

## 9. Evidencias

Las capturas de verificacion de la base de datos creada, las tablas pobladas y la ejecucion de las consultas se encuentran en `evidences/`:

### Base de datos creada
![Base de datos creada](evidences/database_created.png)

### Tablas creadas y registros cargados
![Tablas creadas 1](evidences/tables_created_01.png)
![Tablas creadas 2](evidences/tables_created_02.png)

### Consultas DQL ejecutadas
![Consultas ejecutadas 1](evidences/queries_executed_01.png)
![Consultas ejecutadas 2](evidences/queries_executed_02.png)
