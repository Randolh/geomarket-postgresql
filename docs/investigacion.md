# Investigacion Adicional - GeoMarket PostgreSQL

Documento de investigacion sobre tipos de datos geometricos nativos, tipo `XML`, funciones de consulta y comparativa tecnica frente a `JSON` en PostgreSQL 17.

---

## 1. Tipos Geometricos Nativos en PostgreSQL

PostgreSQL incluye de forma nativa (sin instalar extensiones como PostGIS) un conjunto de tipos geometricos bidimensionales pensados para representar figuras en un plano cartesiano `(x, y)`:

- **`POINT`:** representa un punto `(x, y)`. En GeoMarket se utiliza en `establecimientos.ubicacion` y `entregas.punto_entrega`.
- **`LINE`, `LSEG`, `BOX`, `PATH`, `CIRCLE`:** representan rectas, segmentos, rectangulos, rutas y circulos respectivamente.
- **`POLYGON`:** representa un poligono cerrado definido por una lista de puntos `((x1, y1), (x2, y2), ...)`. En GeoMarket se utiliza en `establecimientos.zona_cobertura`.

### Operadores geometricos utilizados
- **`<->` (distancia):** calcula la distancia euclidiana en el plano entre dos geometrias (por ejemplo, entre dos `POINT`).
- **`<@` (contenido en):** verifica si un `POINT` esta dentro de un `POLYGON` (`ubicacion <@ zona_cobertura`).
- **`@>` (contiene):** verifica si un `POLYGON` contiene a un `POINT` (`zona_cobertura @> punto_entrega`).

### Alcance y limitaciones frente a un sistema GIS (PostGIS)
Los tipos nativos trabajan en coordenadas planas euclidianas. No consideran la curvatura de la Tierra, proyecciones geograficas (SRID como WGS84/EPSG:4326) ni calculan distancias reales en metros o kilometros sobre la superficie terrestre. Para un sistema GIS de produccion con calculos geodesicos exactos se requeriria la extension **PostGIS**.

---

## 2. Tipo de Dato `XML` en PostgreSQL

El tipo `XML` de PostgreSQL permite almacenar documentos y fragmentos XML validos directamente en una columna, validando automaticamente que la sintaxis este bien formada al momento de insertar o actualizar.

- A diferencia de `TEXT`, una columna `XML` rechaza etiquetas sin cerrar o mal anidadas.
- Permite ejecutar consultas XPath nativas sobre la estructura jerarquica del documento.

### Funciones utilizadas para consultar XML
1. **`xpath(text, xml)`:** evalua una expresion XPath 1.0 sobre un documento `XML` y retorna un arreglo de valores `xml[]` con los nodos o atributos coincidentes.
   - Ejemplo: `xpath('/ficha_tecnica/origen/text()', ficha_tecnica)` extrae el texto del nodo `<origen>`.
   - Ejemplo: `xpath('/ficha_tecnica/origen/@pais', ficha_tecnica)` extrae el atributo `pais`.
2. **`xmlexists(text PASSING BY REF xml)`:** devuelve `TRUE` si la expresion XPath encuentra al menos un nodo coincidente; resulta muy util en clausulas `WHERE` para filtrar registros por contenido XML.

---

## 3. Diferencias entre `JSON` y `XML` en PostgreSQL

| Criterio | `JSON` (y `JSONB`) | `XML` |
| :--- | :--- | :--- |
| **Sintaxis y tamano** | Ligera, basada en pares clave-valor y arreglos. | Mas verbosa, basada en etiquetas de apertura/cierre y atributos. |
| **Validacion nativa** | Valida formato JSON; `JSONB` ademas optimiza almacenamiento binario e indexacion GIN. | Valida que el documento XML este bien formado (well-formed). |
| **Consultas** | Operadores directos `->`, `->>`, `#>` y funciones como `jsonb_set()`. | Funciones basadas en XPath: `xpath()`, `xmlexists()`, `xmltable()`. |
| **Atributos y metadatos** | No distingue entre atributo y elemento (todo son propiedades). | Distingue entre nodos/elementos (`<peso>`) y atributos (`unidad="g"`). |
| **Uso habitual** | Configuraciones, respuestas de APIs REST y atributos flexibles. | Documentos formales, fichas tecnicas, estandares de intercambio (facturacion, catalogos). |

---

## 4. Ventajas y Limitaciones de los Tipos Especiales Utilizados

- **`CREATE TYPE` compuesto (`info_contacto`):** evita repetir multiples columnas de contacto en varias tablas (`vendedores`, `clientes`, `establecimientos`), aunque requiere usar parentesis `(columna).campo` al consultar sus atributos.
- **`ENUM` (`estado_pedido`):** restringe los estados posibles a nivel de motor y mejora la legibilidad; como limitacion, agregar o reordenar valores posteriormente requiere `ALTER TYPE`.
- **`ARRAY`:** simplifica listas cortas como etiquetas o dias de atencion sin crear tablas intermedias, pero no permite definir claves foraneas por elemento.

---

## 5. Fuentes Consultadas

1. PostgreSQL Global Development Group. *PostgreSQL 17 Documentation - Geometric Types (Section 8.8)*. https://www.postgresql.org/docs/17/datatype-geometric.html
2. PostgreSQL Global Development Group. *PostgreSQL 17 Documentation - Geometric Functions and Operators (Section 9.11)*. https://www.postgresql.org/docs/17/functions-geometry.html
3. PostgreSQL Global Development Group. *PostgreSQL 17 Documentation - XML Type (Section 8.13)*. https://www.postgresql.org/docs/17/datatype-xml.html
4. PostgreSQL Global Development Group. *PostgreSQL 17 Documentation - XML Functions (Section 9.15)*. https://www.postgresql.org/docs/17/functions-xml.html
5. PostgreSQL Global Development Group. *PostgreSQL 17 Documentation - JSON Types and Functions (Sections 8.14 y 9.16)*. https://www.postgresql.org/docs/17/datatype-json.html
