-- TABLA ROL
CREATE TABLE rol (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50)
);

-- TABLA USUARIO
CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100),
    rol_id INT,
    FOREIGN KEY (rol_id) REFERENCES rol(id)
);

-- TABLA MASCOTA
CREATE TABLE mascota (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    especie VARCHAR(50),
    raza VARCHAR(50),
    edad INT,
    sexo VARCHAR(10),
    estado VARCHAR(50),
    descripcion TEXT,
    fecha_ingreso DATE
);

-- TABLA ADOPCION
CREATE TABLE adopcion (
    id SERIAL PRIMARY KEY,
    usuario_id INT,
    mascota_id INT,
    fecha_solicitud DATE,
    estado VARCHAR(50),
    fecha_resolucion DATE,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (mascota_id) REFERENCES mascota(id)
);

-- TABLA DONACION
CREATE TABLE donacion (
    id SERIAL PRIMARY KEY,
    usuario_id INT,
    tipo VARCHAR(50),
    cantidad DECIMAL,
    fecha DATE,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
);

-- TABLA INVENTARIO
CREATE TABLE inventario (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50),
    cantidad INT,
    fecha_actualizacion DATE
);

-- TABLA EVENTO
CREATE TABLE evento (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    fecha DATE,
    ubicacion VARCHAR(100)
);

-- TABLA TRATAMIENTO
CREATE TABLE tratamiento (
    id SERIAL PRIMARY KEY,
    mascota_id INT,
    descripcion TEXT,
    fecha_inicio DATE,
    fecha_fin DATE,
    observaciones TEXT,
    FOREIGN KEY (mascota_id) REFERENCES mascota(id)
);