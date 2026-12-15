<div align="center">

# 🗺️ GeoMarket DB

### Plataforma de gestión de mercados y entregas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![pgAdmin](https://img.shields.io/badge/pgAdmin-4-326690?style=for-the-badge&logo=postgresql&logoColor=white)

</div>

---

## 📑 Contenido

1. [Nombre y descripción del proyecto](#-1-nombre-y-descripción-del-proyecto)
2. [Tecnologías utilizadas](#-2-tecnologías-utilizadas)
3. [Modelo de datos](#-3-modelo-de-datos)
4. [Tipos de datos implementados](#-4-tipos-de-datos-implementados)
5. [Estructura del proyecto](#-5-estructura-del-proyecto)
6. [Instalación y ejecución con Docker](#-6-instalación-y-ejecución-con-docker)
7. [Consultas desarrolladas](#-7-consultas-desarrolladas)
8. [Investigación adicional](#-8-investigación-adicional)
9. [Evidencias](#-9-evidencias)

---

## 📌 1. Nombre y descripción del proyecto

**GeoMarket** es una plataforma de gestión de mercados y entregas a domicilio. Funciona en varias ciudades de **Guatemala** y **Colombia**. Los clientes pueden ver las sucursales que tienen cerca, ver sus productos y hacer pedidos.

En este repositorio está la base de datos de GeoMarket hecha en **PostgreSQL**. La base de datos sirve para:

- Guardar las **ciudades** donde funciona GeoMarket.
- Guardar las **sucursales** con su ubicación, su horario y sus **zonas de cobertura**.
- Guardar los **productos** de cada categoría con sus características y su información extra.
- Guardar los **clientes** y los **vendedores**.
- Guardar los **pedidos** con sus productos, cantidades y el **precio que tenía el producto cuando se compró**.
- Manejar los **estados** de cada pedido.

---

## 🛠️ 2. Tecnologías utilizadas

| Herramienta | Uso |
|---|---|
| **PostgreSQL 17** | Motor de base de datos |
| **Docker** y **Docker Compose** | Para levantar PostgreSQL y pgAdmin sin instalarlos en la computadora |
| **pgAdmin 4** | Para administrar la base de datos y ejecutar los scripts |
| **psql** | Consola de PostgreSQL que viene dentro del contenedor |

---

## 🧩 3. Modelo de datos

### Diagrama entidad-relación

![Diagrama entidad-relación](docs/diagrama_entidad_relacion.png)

### Modelo relacional

![Modelo relacional](docs/modelo_relacional.png)

### Entidades principales

| Tabla | Qué guarda |
|---|---|
| `ciudades` | Las ciudades donde funciona GeoMarket y su país |
| `categoria` | Las categorías de los productos |
| `sucursal` | Las sucursales con su ubicación (`POINT`) y su horario |
| `cobertura_sucursal` | Las zonas de cobertura de cada sucursal (`POLYGON`) |
| `producto` | Los productos con su precio, características (`ARRAY`) e información extra (`JSONB`) |
| `vendedor` | Los vendedores de las sucursales |
| `cliente` | Los clientes que hacen pedidos |
| `pedido` | Los pedidos de cada cliente, con su estado (`ENUM`) y su factura (`XML`) |
| `detalle_pedido` | Los productos de cada pedido con la cantidad y el precio con el que se compró |
| `sucursal_producto` | Los productos que tiene cada sucursal y su stock |
| `sucursal_vendedor` | La sucursal en la que trabaja cada vendedor |

### Relaciones

- Una **ciudad** tiene muchos **clientes** y muchas **sucursales**.
- Una **categoría** tiene muchos **productos**.
- Una **sucursal** tiene muchas **zonas de cobertura**.
- Un **cliente** puede hacer muchos **pedidos**.
- Un **pedido** tiene uno o varios productos en **detalle_pedido**.
- **Sucursal y producto** es una relación de muchos a muchos, que se resuelve con `sucursal_producto`.
- **Sucursal y vendedor** se relacionan con `sucursal_vendedor`.
- **Pedido y producto** es una relación de muchos a muchos, que se resuelve con `detalle_pedido`.

El pedido guarda al **vendedor**, y con `sucursal_vendedor` se sabe de qué sucursal salió el pedido.

---

## 🧬 4. Tipos de datos implementados

| Tipo | Dónde lo usé | Para qué |
|---|---|---|
| **Tipo personalizado** `horario_atencion` | `sucursal` | Guarda la hora en que abre (`inicia`) y la hora en que cierra (`finaliza`) la sucursal |
| **Tipo personalizado** `telefono_alternativo` | `cliente` | Guarda el teléfono alternativo del cliente |
| **ENUM** `estado_pedido` | `pedido` | Solo deja guardar `PENDIENTE`, `CONFIRMADO`, `EN_PREPARACIÓN`, `EN_CAMINO`, `ENTREGADO` y `CANCELADO` |
| **ENUM** `pais` | `ciudades` | Solo deja guardar `Guatemala` y `Colombia` |
| **POINT** | `sucursal.ubicacion` | Guarda la ubicación de la sucursal como `(longitud, latitud)` |
| **POLYGON** | `cobertura_sucursal.cobertura` | Guarda la zona hasta donde llega cada sucursal |
| **ARRAY** | `producto.caracteristicas` | Guarda una lista de características del producto |
| **JSONB** | `producto.otros` | Guarda información extra del producto, que puede ser diferente en cada uno |
| **XML** | `pedido.factura` | Guarda la factura del pedido |
| **NUMERIC** | `producto.precio`, `detalle_pedido.precio_producto` | Guarda los precios con dos decimales |
| **TIMESTAMP** | `sucursal_producto.fecha_ingreso` | Guarda la fecha y hora en que entró el producto a la sucursal |
| **VARCHAR** | Nombres, documentos y correos | Textos con un largo máximo |
| **BIGINT / INT** | Los `id`, el stock y la cantidad | Números enteros |

---

## 📂 5. Estructura del proyecto

```
GeoMarket_PostgreSQL/
├── README.md
│
├── database/
│   ├── ddl/
│   │   ├── 01_create_database.sql   → Crea la base de datos geomarket_db
│   │   ├── 02_create_types.sql      → Crea los tipos personalizados y los ENUM
│   │   ├── 03_create_tables.sql     → Crea las tablas
│   │   └── 04_constraints.sql       → Agrega las llaves, UNIQUE, CHECK y NOT NULL
│   │
│   ├── dml/
│   │   ├── 01_insert_data.sql       → Inserta los datos de prueba
│   │   ├── 02_update_data.sql       → Actualiza datos
│   │   └── 03_delete_data.sql       → Elimina datos
│   │
│   └── dql/
│       ├── 01_basic_queries.sql     → Consultas con WHERE y ORDER BY
│       ├── 02_operators.sql         → Operadores aritméticos, de comparación y lógicos
│       ├── 03_joins.sql             → Consultas con JOIN
│       ├── 04_arrays.sql            → Consultas sobre arreglos
│       ├── 05_json.sql              → Consultas sobre JSON
│       ├── 06_geometric_types.sql   → Consultas sobre POINT y POLYGON
│       └── 07_xml.sql               → Consultas sobre XML
│
├── docs/
│   ├── diagrama_entidad_relacion.png
│   ├── modelo_relacional.png
│   └── investigacion.md
│
└── evidences/
    ├── base_datos_creada.png
    ├── tablas_creadas.png
    └── types_personalizados_creados.png
```

---

## 🐳 6. Instalación y ejecución con Docker

### Requisitos

- Tener instalado [Docker Desktop](https://www.docker.com/products/docker-desktop/).
- Tener Git para clonar el repositorio.

### Paso 1: Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd GeoMarket_PostgreSQL
```

### Paso 2: Crear el archivo `docker-compose.yml`

En la carpeta del proyecto, crea un archivo llamado `docker-compose.yml` y pega esto:

```yaml
services:
  postgres:
    image: postgres:17
    container_name: postgres_db
    restart: unless-stopped
    environment:
      POSTGRES_USER: root
      POSTGRES_PASSWORD: tu_contraseña
    ports:
      - "127.0.0.1:5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U root"]
      interval: 5s
      timeout: 5s
      retries: 10

  pg_admin:
    image: dpage/pgadmin4:latest
    container_name: pgadmin_web
    restart: unless-stopped
    environment:
      PGADMIN_DEFAULT_EMAIL: admin@local.dev
      PGADMIN_DEFAULT_PASSWORD: tu_contraseña
    ports:
      - "127.0.0.1:5050:80"
    volumes:
      - pgadmin_data:/var/lib/pgadmin
    depends_on:
      postgres:
        condition: service_healthy

volumes:
  postgres_data:
  pgadmin_data:
```

> ⚠️ **Cambia `tu_contraseña`** por una contraseña tuya, tanto en `POSTGRES_PASSWORD` como en `PGADMIN_DEFAULT_PASSWORD`. Si quieres, también puedes cambiar el usuario `root` y el correo `admin@local.dev`.
>
> Si cambias el usuario `root`, cámbialo también en el `healthcheck` (`pg_isready -U tu_usuario`) y en los comandos de los siguientes pasos.

¿Qué hace cada parte?

| Parte | Qué hace |
|---|---|
| `postgres` | Levanta PostgreSQL 17 en el contenedor `postgres_db` |
| `pg_admin` | Levanta pgAdmin en el contenedor `pgadmin_web` |
| `127.0.0.1:5432:5432` | Deja usar PostgreSQL solo desde tu computadora, en el puerto 5432 |
| `127.0.0.1:5050:80` | Deja entrar a pgAdmin desde el navegador en el puerto 5050 |
| `postgres_data` y `pgadmin_data` | Volúmenes para que los datos no se pierdan cuando se apaga el contenedor |
| `healthcheck` | Revisa que PostgreSQL ya esté listo |
| `depends_on` | Hace que pgAdmin espere a que PostgreSQL esté listo para iniciar |

### Paso 3: Levantar los contenedores

```bash
docker compose up -d
```

Revisa que los dos contenedores estén funcionando:

```bash
docker compose ps
```

`postgres_db` debe salir como `healthy`.

### Paso 4: Ejecutar los scripts

Los scripts se pueden ejecutar de dos formas. Usa la que prefieras.

#### Opción A: Desde la terminal

1. Copia la carpeta `database` al contenedor:

```bash
docker cp database postgres_db:/database
```

2. Crea la base de datos. Este script se ejecuta conectado a la base `postgres`:

```bash
docker exec -it postgres_db psql -U root -d postgres -f /database/ddl/01_create_database.sql
```

3. Ejecuta los scripts **DDL** en este orden:

```bash
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/ddl/02_create_types.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/ddl/03_create_tables.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/ddl/04_constraints.sql
```

4. Ejecuta los scripts **DML** en este orden:

```bash
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dml/01_insert_data.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dml/02_update_data.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dml/03_delete_data.sql
```

5. Ejecuta los scripts **DQL**:

```bash
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/01_basic_queries.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/02_operators.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/03_joins.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/04_arrays.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/05_json.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/06_geometric_types.sql
docker exec -it postgres_db psql -U root -d geomarket_db -f /database/dql/07_xml.sql
```

#### Opción B: Desde pgAdmin

1. Entra a <http://localhost:5050> con el correo y la contraseña que pusiste en `PGADMIN_DEFAULT_EMAIL` y `PGADMIN_DEFAULT_PASSWORD`.
2. Clic derecho en **Servers** → **Register** → **Server...**
3. En la pestaña **General**, ponle de nombre `GeoMarket`.
4. En la pestaña **Connection**, llena:

| Campo | Valor |
|---|---|
| Host name/address | `postgres` |
| Port | `5432` |
| Maintenance database | `postgres` |
| Username | `root` |
| Password | La contraseña que pusiste en `POSTGRES_PASSWORD` |

> En **Host** se pone `postgres` (el nombre del servicio en el compose), **no** `localhost`, porque pgAdmin está dentro de otro contenedor.

5. Abre el **Query Tool** sobre la base `postgres` y ejecuta `database/ddl/01_create_database.sql`.
6. Actualiza la lista de bases de datos, abre el **Query Tool** sobre `geomarket_db` y ejecuta los demás archivos **en este orden**:

| Orden | Archivo |
|:---:|---|
| 1 | `ddl/02_create_types.sql` |
| 2 | `ddl/03_create_tables.sql` |
| 3 | `ddl/04_constraints.sql` |
| 4 | `dml/01_insert_data.sql` |
| 5 | `dml/02_update_data.sql` |
| 6 | `dml/03_delete_data.sql` |
| 7 | Los archivos de `dql/`, del `01` al `07` |

### Paso 5: Verificar que todo se creó bien

Entra a la consola de la base de datos:

```bash
docker exec -it postgres_db psql -U root -d geomarket_db
```

Y ejecuta:

```sql
\dt
\dT
SELECT 'ciudades' AS tabla, COUNT(*) FROM ciudades
UNION ALL SELECT 'categoria', COUNT(*) FROM categoria
UNION ALL SELECT 'sucursal', COUNT(*) FROM sucursal
UNION ALL SELECT 'cobertura_sucursal', COUNT(*) FROM cobertura_sucursal
UNION ALL SELECT 'producto', COUNT(*) FROM producto
UNION ALL SELECT 'vendedor', COUNT(*) FROM vendedor
UNION ALL SELECT 'cliente', COUNT(*) FROM cliente
UNION ALL SELECT 'sucursal_vendedor', COUNT(*) FROM sucursal_vendedor
UNION ALL SELECT 'sucursal_producto', COUNT(*) FROM sucursal_producto
UNION ALL SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL SELECT 'detalle_pedido', COUNT(*) FROM detalle_pedido;
```

Después de ejecutar `01_insert_data.sql` deben salir estos registros:

| Tabla | Registros |
|---|:---:|
| ciudades | 4 |
| categoria | 6 |
| sucursal | 6 |
| cobertura_sucursal | 7 |
| producto | 20 |
| vendedor | 6 |
| cliente | 10 |
| sucursal_vendedor | 6 |
| sucursal_producto | 39 |
| pedido | 16 |
| detalle_pedido | 36 |

Después de ejecutar `03_delete_data.sql` quedan **15 pedidos**, **34 detalles** y **37 productos en sucursal_producto**.

Para salir de la consola escribe `\q`.

### Apagar o reiniciar

```bash
docker compose down        # Apaga los contenedores, pero no borra los datos
docker compose down -v     # Apaga los contenedores y borra los datos
```

---

## 🔎 7. Consultas desarrolladas

| Archivo | Qué se consulta |
|---|---|
| `01_basic_queries.sql` | Filtros con `WHERE` por valor exacto, por rango, por fechas, por estado y combinando condiciones. Ordenamientos con `ORDER BY` ascendente, descendente, por varias columnas y por valores calculados. |
| `02_operators.sql` | Subtotal de cada detalle, total de cada pedido, aumento de precio y descuento sin cambiar los datos guardados. Uso de `=`, `<>`, `>`, `<`, `>=`, `<=`, `AND`, `OR` y `NOT`. |
| `03_joins.sql` | Pedidos con sus clientes, productos con su categoría y sucursal, detalle de un pedido con el precio de compra y total vendido por sucursal. |
| `04_arrays.sql` | Buscar un elemento con `ANY` y `@>`, buscar elementos en común con `&&` y contar elementos con `cardinality()` y `array_length()`. |
| `05_json.sql` | Sacar propiedades con `->` y `->>`, leer objetos y arreglos anidados y filtrar productos por lo que tienen en el JSON. |
| `06_geometric_types.sql` | Ver las coordenadas de las sucursales, sacar distancias con `<->` y saber qué sucursales están dentro de una zona de cobertura con `@>`. |
| `07_xml.sql` | Sacar datos de la factura con `xpath()`, `xpath_exists()` y `XMLTABLE`. |

---

## 📚 8. Investigación adicional

La investigación completa está en [`docs/investigacion.md`](docs/investigacion.md). Ahí se explica:

- Los tipos geométricos de PostgreSQL y los operadores que usé.
- El tipo XML y las funciones para consultarlo.
- Las diferencias entre JSON y XML.
- Las ventajas y limitaciones de los tipos especiales que usé.
- Las fuentes que consulté.

---

## 📸 9. Evidencias

### Base de datos creada

![Base de datos creada](evidences/base_datos_creada.png)

### Tablas creadas

![Tablas creadas](evidences/tablas_creadas.png)

### Tipos personalizados creados

![Tipos personalizados creados](evidences/types_personalizados_creados.png)

---

## 👨 AUTOR
Programador Full-Stack Jr. Alan Gomez

GitHub: [AlanGomez-Programmer](https://github.com/AlanGomez-Programmer)

Linkedln: alan-gomez-763163320