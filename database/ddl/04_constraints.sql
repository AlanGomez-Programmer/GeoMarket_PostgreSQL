ALTER TABLE ciudades 
    ADD CONSTRAINT uq_nombre_ciudad UNIQUE (nombre)
;

ALTER TABLE categoria
    ADD CONSTRAINT uq_nombre_categoria UNIQUE (nombre)
;

ALTER TABLE sucursal
    ADD CONSTRAINT uq_nombre_sucursal UNIQUE (nombre),
    ADD CONSTRAINT fk_ciudad 
        FOREIGN KEY (ciudad_id) REFERENCES ciudades(id) 
        ON DELETE CASCADE
;

ALTER TABLE cobertura_sucursal
    ADD CONSTRAINT fk_sucursal
        FOREIGN KEY (sucursal_id) REFERENCES sucursal(id)
        ON DELETE CASCADE
;

ALTER TABLE producto
    ADD CONSTRAINT uq_nombre_producto UNIQUE (nombre),
    ADD CONSTRAINT chk_precio CHECK (precio > 0),
    ADD CONSTRAINT fk_categoria
        FOREIGN KEY (categoria_id) REFERENCES categoria(id)
        ON DELETE CASCADE
;

ALTER TABLE vendedor
    ADD CONSTRAINT uq_documento_vendedor UNIQUE (documento),
    ADD CONSTRAINT uq_correo UNIQUE (correo)
;

ALTER TABLE cliente 
    ADD CONSTRAINT uq_documento_cleinte UNIQUE (documento),
    ADD CONSTRAINT fk_ciudad 
        FOREIGN KEY (ciudad_id) REFERENCES ciudades(id)
        ON DELETE CASCADE
;

ALTER TABLE pedido
    ADD CONSTRAINT cliente_id
        FOREIGN KEY (cliente_id) REFERENCES cliente(id)
        ON DELETE CASCADE,
    ADD CONSTRAINT vendedor_id
        FOREIGN KEY (vendedor_id) REFERENCES vendedor(id)
        ON DELETE CASCADE,
    ALTER COLUMN estado_pedido SET NOT NULL,
    ALTER COLUMN factura SET NOT NULL
;

ALTER TABLE sucursal_producto
    ADD CONSTRAINT fk_ciudad 
        FOREIGN KEY (sucursal_id) REFERENCES sucursal(id)
        ON DELETE CASCADE,
    ADD CONSTRAINT fk_producto
        FOREIGN KEY (producto_id) REFERENCES producto(id)
        ON DELETE CASCADE,
    ADD CONSTRAINT chk_stock CHECK (stock > 0),
    ALTER COLUMN fecha_ingreso SET NOT NULL
;

ALTER TABLE sucursal_vendedor
    ADD CONSTRAINT uq_sucursal_vendedor
    UNIQUE (sucursal_id,vendedor_id)
;

ALTER TABLE detalle_pedido
    ADD CONSTRAINT fk_pedido
        FOREIGN KEY (pedido_id) REFERENCES pedido(id)
        ON DELETE CASCADE,
    ADD CONSTRAINT fk_producto_id
        FOREIGN KEY (producto_id) REFERENCES producto(id)
        ON DELETE CASCADE,
    ALTER COLUMN cantidad SET NOT NULL,
    ADD CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    ADD CONSTRAINT chk_precio_producto CHECK (precio_producto > 0.0)
;