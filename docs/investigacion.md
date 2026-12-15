## Investigación

### Tipos geométricos

PostgreSQL tiene tipos para guardar figuras sin tener que instalar nada, como `POINT`, `LINE`, `LSEG`, `BOX`, `PATH`, `POLYGON` y `CIRCLE`.

En el proyecto usé:

- **POINT** para guardar la ubicación de cada sucursal. Se escribe como `(longitud, latitud)`, al revés de como sale en Google Maps.
- **POLYGON** para las zonas de cobertura de cada sucursal. Se pone cada esquina de la zona en orden y PostgreSQL cierra la figura solo.

Los operadores que usé fueron:

- `<->` para sacar la distancia entre dos puntos.
- `@>` para saber si una zona contiene un punto.
- `<@` para saber si un punto está dentro de una zona.
- `&&` para saber si dos zonas se cruzan.
- `>^` y `<<` para saber si un punto está más al norte o más al oeste que otro.

Algo importante que aprendí es que estos tipos trabajan como si todo fuera plano, por eso la distancia sale en grados y no en metros. Si se necesitara algo más real, como distancias en kilómetros, se tendría que usar PostGIS.

### Tipo XML

El tipo `XML` sirve para guardar documentos XML. La ventaja vs guardarlo como `TEXT` es que en PostgreSQL revisa que el XML esté bien escrito, y si le falta cerrar una etiqueta no lo deja guardar.

En el proyecto lo usé para la factura de cada pedido. Ahí guardo el número de factura, la fecha, el método de pago, el subtotal, el IVA, el descuento y el total.

### Funciones para consultar XML

- **`xpath()`**: sirve para sacar un dato del XML indicando la ruta, por ejemplo `/factura/total/text()`. Siempre devuelve un arreglo, por eso hay que poner `[1]` para tomar el primer valor y convertirlo a `TEXT` o a número.
- **`xpath()` con `@`**: sirve para leer un atributo, por ejemplo `/factura/@numero`.
- **`xpath_exists()`**: devuelve `true` o `false` dependiendo de si existe lo que se busca dentro del XML.
- **`XMLTABLE`**: convierte el XML en columnas, como si fuera una tabla normal.

### Diferencias entre JSON y XML

| JSON | XML |
|---|---|
| Es más corto y fácil de leer | Es más largo porque usa etiquetas que abren y cierran |
| Se consulta con `->`, `->>` y `@>` | Se consulta con `xpath()` y `XMLTABLE` |
| Guarda números, texto, `true`/`false`, arreglos y objetos | Todo lo guarda como texto y hay que convertirlo |
| No tiene atributos | Sí tiene atributos, como `numero="F-0001"` |
| Con `JSONB` se puede modificar una parte con `jsonb_set()` | Para cambiar algo hay que reemplazar todo el documento |
| Es más rápido de consultar | Es más lento de consultar |

Yo usé JSON para la información extra de los productos porque cada producto tiene datos diferentes, y XML para la factura porque es un documento con una estructura fija.

### Ventajas y limitaciones de los tipos especiales

- **Tipo personalizado** (`horario_atencion`, `telefono_alternativo`): la ventaja es que junta datos que van juntos y se puede reutilizar. La limitación es que no se le puede poner `NOT NULL` ni `UNIQUE` a lo que va adentro.
- **ENUM** (`estado_pedido`, `pais`): la ventaja es que solo deja guardar los valores que definí. La limitación es que después es complicado quitar o cambiar un valor.
- **POINT y POLYGON**: la ventaja es que no se necesita instalar nada. La limitación es que no miden en metros.
- **ARRAY** (`caracteristicas`): la ventaja es que no hay que hacer otra tabla para listas cortas. La limitación es que no se le pueden poner llaves foráneas a lo que va adentro.
- **JSONB** (`otros`): la ventaja es que cada producto puede tener datos diferentes. La limitación es que no obliga a que todos tengan la misma estructura.
- **XML** (`factura`): la ventaja es que revisa que el documento esté bien escrito. La limitación es que es más largo y más lento que JSON.

### Fuentes

- https://www.postgresql.org/docs/16/datatype-geometric.html
- https://www.postgresql.org/docs/16/functions-geometry.html
- https://www.postgresql.org/docs/16/datatype-xml.html
- https://www.postgresql.org/docs/16/functions-xml.html
- https://www.postgresql.org/docs/16/datatype-json.html
- https://www.postgresql.org/docs/16/functions-json.html
- https://www.postgresql.org/docs/16/arrays.html
- https://www.postgresql.org/docs/16/rowtypes.html
- https://www.postgresql.org/docs/16/datatype-enum.html