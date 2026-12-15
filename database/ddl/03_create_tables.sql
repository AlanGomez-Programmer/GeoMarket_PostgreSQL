-- Tablas Secundarias
CREATE TABLE ciudades(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    pais pais
);

CREATE TABLE categoria(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- Tablas principales
CREATE TABLE sucursal(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    ciudad_id BIGINT NOT NULL REFERENCES ciudades(id),
    ubicacion POINT NOT NULL,
    horario_atencion horario_atencion
);

CREATE TABLE cobertura_sucursal(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sucursal_id BIGINT NOT NULL REFERENCES sucursal(id),
    nombre_zona VARCHAR(100) NOT NULL,
    cobertura POLYGON NOT NULL
);

CREATE TABLE producto(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_id BIGINT NOT NULL REFERENCES categoria(id),
    precio NUMERIC(10,2) NOT NULL CHECK (precio > 0),
    caracteristicas TEXT[],
    otros JSONB
);

CREATE TABLE vendedor(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL
);

CREATE TABLE cliente(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    ciudad_id BIGINT NOT NULL REFERENCES ciudades(id),
    correo VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    telefono_alternativo telefono_alternativo
);

CREATE TABLE pedido(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id BIGINT NOT NULL REFERENCES cliente(id),
    vendedor_id BIGINT NOT NULL REFERENCES vendedor(id),
    estado_pedido estado_pedido DEFAULT 'PENDIENTE',
    factura XML
);

-- Tablas intermedias
CREATE TABLE sucursal_producto(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sucursal_id BIGINT NOT NULL REFERENCES sucursal(id),
    producto_id BIGINT NOT NULL REFERENCES producto(id),
    stock INT,
    fecha_ingreso TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sucursal_vendedor(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sucursal_id BIGINT NOT NULL REFERENCES sucursal(id),
    vendedor_id BIGINT NOT NULL REFERENCES vendedor(id)
);

CREATE TABLE detalle_pedido(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pedido_id BIGINT NOT NULL REFERENCES pedido(id),
    producto_id BIGINT NOT NULL REFERENCES producto(id),
    cantidad INT,
    precio_producto NUMERIC(10, 2) NOT NULL CHECK (precio_producto > 0)
);