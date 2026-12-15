CREATE TYPE pais AS ENUM (
    'Guatemala',
    'Colombia'
);

CREATE TYPE horario_atencion AS(
    inicia TIME,
    finaliza TIME
);

CREATE TYPE telefono_alternativo AS(
    telefono_alterno VARCHAR(20)
);

CREATE TYPE estado_pedido AS ENUM(
    'PENDIENTE',
    'CONFIRMADO',
    'EN_PREPARACIÓN',
    'EN_CAMINO',
    'ENTREGADO',
    'CANCELADO'
);