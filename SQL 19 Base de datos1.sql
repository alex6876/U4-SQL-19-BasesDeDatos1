CREATE DATABASE IF NOT EXISTS plataforma_proyectos_aportes_3fn;
USE plataforma_proyectos_aportes_3fn;

CREATE TABLE Usuario (
    id_usuario VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(120) NOT NULL UNIQUE,
    pais VARCHAR(80) NOT NULL,
    datos_de_cobro VARCHAR(150),
    Rol VARCHAR(60)
);

CREATE TABLE Rol (
    id_rol VARCHAR(30) PRIMARY KEY,
    nombre_rol VARCHAR(80) NOT NULL UNIQUE,
    descripcion VARCHAR(180),
    estado VARCHAR(40) NOT NULL,
    fecha_creacion DATE NOT NULL
);

CREATE TABLE Usuario_Rol (
    id_usuario VARCHAR(30) NOT NULL,
    id_rol VARCHAR(30) NOT NULL,
    fecha_asignacion DATE NOT NULL,
    estado VARCHAR(40) NOT NULL,
    PRIMARY KEY (id_usuario, id_rol),
    CONSTRAINT fk_usuario_rol_usuario
        FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_usuario_rol_rol
        FOREIGN KEY (id_rol) REFERENCES Rol(id_rol)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Proyecto (
    id_codigo_proyecto VARCHAR(30) PRIMARY KEY,
    titulo VARCHAR(120) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    descripcion VARCHAR(200),
    objetivo_financiero DECIMAL(12, 2) NOT NULL,
    id_usuario VARCHAR(30) NOT NULL,
    CONSTRAINT fk_proyecto_usuario
        FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Recompensa (
    id_recompensa VARCHAR(30) PRIMARY KEY,
    titulo VARCHAR(120) NOT NULL,
    descripcion VARCHAR(180),
    valor_minimo DECIMAL(12, 2) NOT NULL,
    cantidad_maxima INT NOT NULL
);

CREATE TABLE Aporte (
    id_aporte VARCHAR(30) PRIMARY KEY,
    fecha_de_transaccion DATE NOT NULL,
    id_usuario VARCHAR(30) NOT NULL,
    id_recompensa VARCHAR(30) NOT NULL,
    id_codigo_proyecto VARCHAR(30) NOT NULL,
    CONSTRAINT fk_aporte_usuario
        FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_aporte_recompensa
        FOREIGN KEY (id_recompensa) REFERENCES Recompensa(id_recompensa)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_aporte_proyecto
        FOREIGN KEY (id_codigo_proyecto) REFERENCES Proyecto(id_codigo_proyecto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Usuario (id_usuario, nombre, correo_electronico, pais, datos_de_cobro, Rol) VALUES
    ('USR-01', 'Lucia Morales', 'lucia.morales@mail.com', 'Argentina', 'CBU 0720001122334455', 'Creador'),
    ('USR-02', 'Mateo Sosa', 'mateo.sosa@mail.com', 'Chile', 'CTA 9988776655', 'Colaborador');

INSERT INTO Rol (id_rol, nombre_rol, descripcion, estado, fecha_creacion) VALUES
    ('ROL-01', 'Creador', 'Publica y gestiona proyectos de financiamiento', 'Activo', '2026-01-10'),
    ('ROL-02', 'Colaborador', 'Realiza aportes y selecciona recompensas', 'Activo', '2026-01-10');

INSERT INTO Usuario_Rol (id_usuario, id_rol, fecha_asignacion, estado) VALUES
    ('USR-01', 'ROL-01', '2026-02-01', 'Activo'),
    ('USR-02', 'ROL-02', '2026-02-05', 'Activo');

INSERT INTO Proyecto (id_codigo_proyecto, titulo, categoria, descripcion, objetivo_financiero, id_usuario) VALUES
    ('PRY-100', 'Eco Huerta Urbana', 'Sustentabilidad', 'Kit de cultivo automatizado para hogares', 1500000.00, 'USR-01'),
    ('PRY-200', 'Indie RPG Audio Pack', 'Videojuegos', 'Banda sonora y efectos para estudios indie', 900000.00, 'USR-01');

INSERT INTO Recompensa (id_recompensa, titulo, descripcion, valor_minimo, cantidad_maxima) VALUES
    ('REC-01', 'Acceso Anticipado', 'Version beta y creditos en el proyecto', 15000.00, 200),
    ('REC-02', 'Edicion Especial', 'Pack completo mas merch exclusivo', 45000.00, 50);

INSERT INTO Aporte (id_aporte, fecha_de_transaccion, id_usuario, id_recompensa, id_codigo_proyecto) VALUES
    ('APT-500', '2026-12-01', 'USR-02', 'REC-01', 'PRY-100'),
    ('APT-501', '2026-12-03', 'USR-02', 'REC-02', 'PRY-200');

SELECT * FROM Proyecto;

SELECT
    id_aporte AS aporte,
    fecha_de_transaccion AS fecha,
    id_usuario AS aportante,
    id_codigo_proyecto AS proyecto
FROM Aporte;

SELECT DISTINCT pais
FROM Usuario;

SELECT id_codigo_proyecto, titulo, categoria, objetivo_financiero
FROM Proyecto
WHERE objetivo_financiero >= 900000.00 AND categoria = 'Videojuegos';

SELECT id_usuario, nombre, correo_electronico, pais
FROM Usuario
WHERE correo_electronico LIKE '%@mail.com';

SELECT id_recompensa, titulo, valor_minimo, cantidad_maxima
FROM Recompensa
WHERE descripcion IS NOT NULL;

SELECT id_codigo_proyecto, titulo, objetivo_financiero
FROM Proyecto
ORDER BY objetivo_financiero DESC, titulo ASC;

SELECT id_recompensa, titulo, valor_minimo, cantidad_maxima
FROM Recompensa
ORDER BY valor_minimo DESC, cantidad_maxima ASC;

UPDATE Proyecto
SET objetivo_financiero = 1750000.00
WHERE id_codigo_proyecto = 'PRY-100';

UPDATE Usuario_Rol
SET estado = 'Inactivo'
WHERE id_usuario = 'USR-02' AND id_rol = 'ROL-02';

DELETE FROM Aporte
WHERE id_aporte = 'APT-501';