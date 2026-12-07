-- Proyecto: SICA-ADSO
-- Sistema de Control de Asistencia de Aprendices
-- Fase 3: Creación de la base de datos (DDL)

-- Creamos la base de datos
CREATE DATABASE bd_control_asistencia;

-- Seleccionamos la base de datos
USE bd_control_asistencia;

-- TABLA ROLES
-- Almacena los roles disponibles en el sistema

CREATE TABLE Roles (
    id_rol INT AUTO_INCREMENT,
    nombre_rol VARCHAR(30) NOT NULL UNIQUE,
    descripcion VARCHAR(200),

    PRIMARY KEY (id_rol)
);

-- TABLA PROGRAMAS
-- Almacena los programas de formación

CREATE TABLE Programas (
    id_programa INT AUTO_INCREMENT,
    codigo_programa VARCHAR(20) NOT NULL UNIQUE,
    nombre_programa VARCHAR(150) NOT NULL,

    PRIMARY KEY (id_programa)
);

-- TABLA FICHAS
-- Almacena los grupos de formación

CREATE TABLE Fichas (
    id_ficha INT AUTO_INCREMENT,
    codigo_ficha VARCHAR(20) NOT NULL UNIQUE,
    jornada VARCHAR(30) NOT NULL,
    estado ENUM(
        'En ejecución',
        'Finalizada',
        'Cancelada'
    ) NOT NULL,
    id_programa INT NOT NULL,

    PRIMARY KEY (id_ficha),

    FOREIGN KEY (id_programa)
        REFERENCES Programas(id_programa)
);

-- Mostrar las tablas creadas
SHOW TABLES;

-- TABLA USUARIOS
-- Almacena los datos de aprendices, instructores y administradores

CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT,
    tipo_documento VARCHAR(10) NOT NULL,
    numero_documento VARCHAR(20) NOT NULL,
    nombres VARCHAR(60) NOT NULL,
    apellidos VARCHAR(60) NOT NULL,
    correo_institucional VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    estado ENUM(
        'Activo',
        'Inactivo',
        'Retirado',
        'Cancelado'
    ) NOT NULL,
    id_rol INT NOT NULL,
    id_ficha INT,

    -- Llave primaria
    PRIMARY KEY (id_usuario),

    -- Evita duplicar documentos de identidad
    UNIQUE (tipo_documento, numero_documento),

    -- Llaves foráneas
    FOREIGN KEY (id_rol)
        REFERENCES Roles(id_rol),

    FOREIGN KEY (id_ficha)
        REFERENCES Fichas(id_ficha)
);


-- TABLA INSTRUCTOR_FICHA
-- Almacena las asignaciones de instructores a fichas

CREATE TABLE Instructor_Ficha (
    id_instructor_ficha INT AUTO_INCREMENT,
    id_instructor INT NOT NULL,
    id_ficha INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_instructor_ficha),

    -- Evita duplicar una asignación
    UNIQUE (id_instructor, id_ficha),

    -- Llaves foráneas
    FOREIGN KEY (id_instructor)
        REFERENCES Usuarios(id_usuario),

    FOREIGN KEY (id_ficha)
        REFERENCES Fichas(id_ficha)
);

-- TABLA COMPETENCIAS
-- Almacena las competencias de cada programa de formación

CREATE TABLE Competencias (
    id_competencia INT AUTO_INCREMENT,
    nombre_competencia VARCHAR(200) NOT NULL,
    id_programa INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_competencia),

    -- Llave foránea
    FOREIGN KEY (id_programa)
        REFERENCES Programas(id_programa)
);

SHOW TABLES;

DESCRIBE Usuarios;

DESCRIBE Instructor_Ficha;

DESCRIBE Competencias;

-- TABLA SESIONES_FORMACION
-- Almacena las sesiones de formación de cada ficha

CREATE TABLE Sesiones_Formacion (
    id_sesion INT AUTO_INCREMENT,
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    ambiente VARCHAR(50) NOT NULL,
    id_instructor_ficha INT NOT NULL,
    id_competencia INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_sesion),

    -- Llaves foráneas
    FOREIGN KEY (id_instructor_ficha)
        REFERENCES Instructor_Ficha(id_instructor_ficha),

    FOREIGN KEY (id_competencia)
        REFERENCES Competencias(id_competencia),

    -- Valida que el horario sea correcto
    CHECK (hora_fin > hora_inicio)
);

-- TABLA ASISTENCIAS
-- Almacena los registros de asistencia de los aprendices

CREATE TABLE Asistencias (
    id_asistencia INT AUTO_INCREMENT,
    id_aprendiz INT NOT NULL,
    id_sesion INT NOT NULL,
    estado_asistencia ENUM(
        'Presente',
        'Ausente',
        'Retardo',
        'Excusa Justificada'
    ) NOT NULL,
    observaciones VARCHAR(250),
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario_registro INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_asistencia),

    -- Evita registrar dos veces la asistencia
    -- del mismo aprendiz en una sesión
    UNIQUE (id_aprendiz, id_sesion),

    -- Llaves foráneas
    FOREIGN KEY (id_aprendiz)
        REFERENCES Usuarios(id_usuario),

    FOREIGN KEY (id_sesion)
        REFERENCES Sesiones_Formacion(id_sesion),

    FOREIGN KEY (id_usuario_registro)
        REFERENCES Usuarios(id_usuario)
);

-- TABLA NOVEDADES_EXCUSA
-- Almacena las justificaciones de las inasistencias

CREATE TABLE Novedades_Excusa (
    id_novedad INT AUTO_INCREMENT,
    id_asistencia INT NOT NULL UNIQUE,
    motivo VARCHAR(250) NOT NULL,
    fecha_validacion DATE NOT NULL,
    id_instructor INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_novedad),

    -- Llaves foráneas
    FOREIGN KEY (id_asistencia)
        REFERENCES Asistencias(id_asistencia),

    FOREIGN KEY (id_instructor)
        REFERENCES Usuarios(id_usuario)
);

-- TABLA HISTORIAL_CAMBIOS
-- Almacena las modificaciones realizadas en las asistencias

CREATE TABLE Historial_Cambios (
    id_cambio INT AUTO_INCREMENT,
    id_asistencia INT NOT NULL,
    estado_anterior ENUM(
        'Presente',
        'Ausente',
        'Retardo',
        'Excusa Justificada'
    ) NOT NULL,
    estado_nuevo ENUM(
        'Presente',
        'Ausente',
        'Retardo',
        'Excusa Justificada'
    ) NOT NULL,
    observacion VARCHAR(250) NOT NULL,
    fecha_cambio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_cambio),

    -- Llaves foráneas
    FOREIGN KEY (id_asistencia)
        REFERENCES Asistencias(id_asistencia),

    FOREIGN KEY (id_usuario)
        REFERENCES Usuarios(id_usuario)
);

-- Mostrar todas las tablas de la base de datos
SHOW TABLES;

DESCRIBE Sesiones_Formacion;

DESCRIBE Asistencias;

DESCRIBE Novedades_Excusa;

DESCRIBE Historial_Cambios;

-- TABLA SESIONES_FORMACION
-- Almacena las sesiones de formación de cada ficha

CREATE TABLE Sesiones_Formacion (
    id_sesion INT AUTO_INCREMENT,
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    ambiente VARCHAR(50) NOT NULL,
    id_instructor_ficha INT NOT NULL,
    id_competencia INT NOT NULL,

    -- Llave primaria
    PRIMARY KEY (id_sesion),

    -- Llaves foráneas
    FOREIGN KEY (id_instructor_ficha)
        REFERENCES Instructor_Ficha(id_instructor_ficha),

    FOREIGN KEY (id_competencia)
        REFERENCES Competencias(id_competencia),

    -- Valida que el horario sea correcto
    CHECK (hora_fin > hora_inicio)
);

-- Validar que el motivo de la excusa no esté vacío

ALTER TABLE Novedades_Excusa
ADD CONSTRAINT chk_motivo_excusa
CHECK (TRIM(motivo) <> '');

-- Validar que la observación no esté vacía

ALTER TABLE Historial_Cambios
ADD CONSTRAINT chk_observacion
CHECK (TRIM(observacion) <> '');

-- Validar que exista un cambio de estado

ALTER TABLE Historial_Cambios
ADD CONSTRAINT chk_cambio_estado
CHECK (estado_anterior <> estado_nuevo);
