CREATE TABLE IF NOT EXISTS sucursal (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL CHECK (TRIM(nombre) <> ''),
    region VARCHAR(80) NOT NULL CHECK (TRIM(region) <> ''),
    provincia VARCHAR(80) NOT NULL CHECK (TRIM(provincia) <> ''),
    distrito VARCHAR(80) NOT NULL CHECK (TRIM(distrito) <> ''),
    direccion VARCHAR(180) NOT NULL CHECK (TRIM(direccion) <> ''),
    fecha_registro DATE DEFAULT CURRENT_DATE NOT NULL,
    gerente VARCHAR(100) NOT NULL CHECK (TRIM(gerente) <> ''),
    dni CHAR(8) NOT NULL CHECK (REGEXP_LIKE(dni, '^[0-9]{8}$')),
    abierta BOOLEAN NOT NULL
);
