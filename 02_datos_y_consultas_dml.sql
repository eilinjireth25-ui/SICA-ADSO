-- Proyecto: SICA-ADSO
-- Sistema de Control de Asistencia de Aprendices
-- Fase 4: Manipulación de datos (DML)

USE bd_control_asistencia;

-- INSERTAR ROLES
-- Roles disponibles dentro del sistema

INSERT INTO Roles (nombre_rol, descripcion)
VALUES
('Administrador', 'Gestiona usuarios, fichas, permisos y reportes generales'),
('Instructor', 'Registra asistencias, gestiona sesiones y valida excusas'),
('Aprendiz', 'Consulta su historial y porcentaje de asistencia');

SELECT * FROM Roles;
SELECT * FROM Programas;
-- INSERTAR PROGRAMAS
-- Programas de formación registrados en el sistema

INSERT INTO Programas (codigo_programa, nombre_programa)
VALUES
('228118', 'Análisis y Desarrollo de Software'),
('PR002', 'Desarrollo Multimedia y Web');

SELECT * FROM Programas;

SELECT * FROM Fichas;
-- INSERTAR FICHAS
-- Fichas asociadas a los programas de formación

INSERT INTO Fichas (
    codigo_ficha,
    jornada,
    estado,
    id_programa
)
VALUES
('3001001', 'Mañana', 'En ejecución', 1),
('3001002', 'Tarde', 'En ejecución', 2);

-- INSERTAR USUARIOS

INSERT INTO Usuarios (
    id_usuario, tipo_documento, numero_documento,
    nombres, apellidos, correo_institucional,
    contrasena, estado, id_rol, id_ficha
)
VALUES
(1,'CC','1000000001','Laura','Gómez','laura.gomez@example.com','HASH_PENDIENTE','Activo',3,1),
(2,'CC','1000000002','Daniel','Martínez','daniel.martinez@example.com','HASH_PENDIENTE','Activo',3,1),
(3,'CC','1000000003','Valentina','López','valentina.lopez@example.com','HASH_PENDIENTE','Activo',3,1),
(4,'CC','1000000004','Miguel','Ramírez','miguel.ramirez@example.com','HASH_PENDIENTE','Activo',3,2),
(5,'CC','1000000005','Sofía','Hernández','sofia.hernandez@example.com','HASH_PENDIENTE','Activo',3,2),
(6,'CC','1000000006','Carlos','Rodríguez','carlos.rodriguez@example.com','HASH_PENDIENTE','Activo',2,NULL),
(7,'CC','1000000007','Andrea','Torres','andrea.torres@example.com','HASH_PENDIENTE','Activo',2,NULL),
(8,'CC','1000000008','David','Castro','david.castro@example.com','HASH_PENDIENTE','Activo',2,NULL),
(9,'CC','1000000009','Mariana','Ruiz','mariana.ruiz@example.com','HASH_PENDIENTE','Activo',1,NULL),
(10,'CC','1000000010','Juan','Pérez','juan.perez@example.com','HASH_PENDIENTE','Activo',3,1),
(11,'CC','1000000011','Camila','Díaz','camila.diaz@example.com','HASH_PENDIENTE','Activo',3,1),
(12,'CC','1000000012','Andrés','Vargas','andres.vargas@example.com','HASH_PENDIENTE','Activo',3,1),
(13,'CC','1000000013','Paula','Moreno','paula.moreno@example.com','HASH_PENDIENTE','Activo',3,1),
(14,'CC','1000000014','Felipe','Rojas','felipe.rojas@example.com','HASH_PENDIENTE','Activo',3,1),
(15,'CC','1000000015','Natalia','Silva','natalia.silva@example.com','HASH_PENDIENTE','Activo',3,2),
(16,'CC','1000000016','Santiago','Ortiz','santiago.ortiz@example.com','HASH_PENDIENTE','Activo',3,2),
(17,'CC','1000000017','Isabella','Mendoza','isabella.mendoza@example.com','HASH_PENDIENTE','Activo',3,2),
(18,'CC','1000000018','Sebastián','Reyes','sebastian.reyes@example.com','HASH_PENDIENTE','Activo',3,2),
(19,'CC','1000000019','Gabriela','Jiménez','gabriela.jimenez@example.com','HASH_PENDIENTE','Activo',3,2);

SELECT * FROM Usuarios;

-- Asignación de instructores a las fichas

INSERT INTO Instructor_Ficha (
    id_instructor_ficha, id_instructor, id_ficha
)
VALUES
(1,6,1),
(2,7,1),
(3,8,2);

SELECT * FROM Instructor_Ficha;

-- Competencias de los programas de formación

INSERT INTO Competencias (
    id_competencia, nombre_competencia, id_programa
)
VALUES
(1,'Bases de datos',1),
(2,'Desarrollo de software',1),
(3,'Diseño de interfaces',2),
(4,'Programación web',1),
(5,'Análisis de requerimientos',1),
(6,'Pruebas de software',1),
(7,'Diseño multimedia',2),
(8,'Producción audiovisual',2),
(9,'Diseño gráfico',2),
(10,'Desarrollo de sitios web',2);

SELECT * FROM Competencias;

-- Sesiones de formación programadas

INSERT INTO Sesiones_Formacion (
    id_sesion, fecha, hora_inicio, hora_fin,
    ambiente, id_instructor_ficha, id_competencia
)
VALUES
(1,'2026-12-01','06:00:00','10:00:00','201',1,1),
(2,'2026-12-02','06:00:00','10:00:00','201',1,1),
(3,'2026-12-03','06:00:00','10:00:00','202',2,2),
(4,'2026-12-01','12:00:00','16:00:00','305',3,3),
(5,'2026-12-02','12:00:00','16:00:00','305',3,3),
(6,'2026-12-04','06:00:00','10:00:00','201',1,4),
(7,'2026-12-07','06:00:00','10:00:00','202',2,5),
(8,'2026-12-03','12:00:00','16:00:00','305',3,7),
(9,'2026-12-04','12:00:00','16:00:00','305',3,8),
(10,'2026-12-07','12:00:00','16:00:00','305',3,9);

SELECT * FROM Sesiones_Formacion;

-- Registros de asistencia de los aprendices

INSERT INTO Asistencias (
    id_asistencia, id_aprendiz, id_sesion,
    estado_asistencia, observaciones, id_usuario_registro
)
VALUES
(1,1,1,'Presente','Sin novedad',6),
(2,1,2,'Ausente','No asistió',6),
(3,2,1,'Retardo','Llegó tarde',6),
(4,2,2,'Presente','Sin novedad',6),
(5,3,3,'Excusa Justificada','Excusa validada',7),
(6,4,4,'Presente','Sin novedad',8),
(7,4,5,'Ausente','No asistió',8),
(8,5,4,'Ausente','No asistió',8),
(9,5,5,'Presente','Sin novedad',8),
(10,1,3,'Ausente','No asistió',7),
(11,1,6,'Ausente','No asistió',6),
(12,10,1,'Presente','Sin novedad',6),
(13,11,1,'Presente','Sin novedad',6),
(14,12,2,'Retardo','Llegó tarde',6),
(15,13,3,'Presente','Sin novedad',7),
(16,14,6,'Presente','Sin novedad',6),
(17,15,4,'Presente','Sin novedad',8),
(18,16,5,'Ausente','No asistió',8),
(19,17,8,'Presente','Sin novedad',8),
(20,18,9,'Retardo','Llegó tarde',8),
(21,19,10,'Presente','Sin novedad',8),
(22,10,2,'Excusa Justificada','Excusa validada',6),
(23,11,2,'Excusa Justificada','Excusa validada',6),
(24,12,3,'Excusa Justificada','Excusa validada',7),
(25,13,6,'Excusa Justificada','Excusa validada',6),
(26,14,7,'Excusa Justificada','Excusa validada',7),
(27,15,5,'Excusa Justificada','Excusa validada',8),
(28,16,8,'Excusa Justificada','Excusa validada',8),
(29,17,9,'Excusa Justificada','Excusa validada',8),
(30,18,8,'Excusa Justificada','Excusa validada',8);

SELECT * FROM Asistencias;

-- Justificaciones de las inasistencias

INSERT INTO Novedades_Excusa (
    id_asistencia, motivo, fecha_validacion, id_instructor
)
VALUES
(5,'Cita médica','2026-12-04',7),
(22,'Incapacidad médica','2026-12-03',6),
(23,'Calamidad familiar','2026-12-03',6),
(24,'Cita médica','2026-12-04',7),
(25,'Incapacidad médica','2026-12-07',6),
(26,'Calamidad familiar','2026-12-07',7),
(27,'Cita médica','2026-12-03',8),
(28,'Incapacidad médica','2026-12-04',8),
(29,'Cita médica','2026-12-07',8),
(30,'Calamidad familiar','2026-12-04',8);

SELECT * FROM Novedades_Excusa;

-- Historial de modificaciones de asistencia

INSERT INTO Historial_Cambios (
    id_asistencia, estado_anterior, estado_nuevo,
    observacion, id_usuario
)
VALUES
(5,'Ausente','Excusa Justificada','Se validó cita médica',7),
(22,'Ausente','Excusa Justificada','Se validó incapacidad',6),
(23,'Ausente','Excusa Justificada','Se validó calamidad familiar',6),
(24,'Ausente','Excusa Justificada','Se validó cita médica',7),
(25,'Ausente','Excusa Justificada','Se validó incapacidad',6),
(26,'Ausente','Excusa Justificada','Se validó calamidad familiar',7),
(27,'Ausente','Excusa Justificada','Se validó cita médica',8),
(28,'Ausente','Excusa Justificada','Se validó incapacidad',8),
(29,'Ausente','Excusa Justificada','Se validó cita médica',8),
(30,'Ausente','Excusa Justificada','Se validó calamidad familiar',8);

SELECT * FROM Historial_Cambios;

SELECT
    u.nombres,
    u.apellidos,
    u.estado,
    f.codigo_ficha
FROM Usuarios u
INNER JOIN Fichas f
    ON u.id_ficha = f.id_ficha
WHERE u.id_rol = 3
ORDER BY f.codigo_ficha, u.apellidos, u.nombres;

SELECT
    u.nombres AS aprendiz,
    u.apellidos,
    s.fecha,
    i.nombres AS instructor,
    i.apellidos AS apellido_instructor,
    c.nombre_competencia,
    a.estado_asistencia
FROM Asistencias a
INNER JOIN Usuarios u
    ON a.id_aprendiz = u.id_usuario
INNER JOIN Sesiones_Formacion s
    ON a.id_sesion = s.id_sesion
INNER JOIN Instructor_Ficha inf
    ON s.id_instructor_ficha = inf.id_instructor_ficha
INNER JOIN Usuarios i
    ON inf.id_instructor = i.id_usuario
INNER JOIN Competencias c
    ON s.id_competencia = c.id_competencia
WHERE u.id_usuario = 1
ORDER BY s.fecha;

SELECT
    u.id_usuario,
    u.nombres,
    u.apellidos,
    COUNT(*) AS total_inasistencias
FROM Asistencias a
INNER JOIN Usuarios u
    ON a.id_aprendiz = u.id_usuario
INNER JOIN Sesiones_Formacion s
    ON a.id_sesion = s.id_sesion
WHERE a.estado_asistencia = 'Ausente'
AND s.fecha BETWEEN '2026-12-01' AND '2026-12-31'
GROUP BY u.id_usuario, u.nombres, u.apellidos
HAVING COUNT(*) >= 3;

-- Actualizar asistencia y conservar su trazabilidad

START TRANSACTION;

UPDATE Asistencias
SET estado_asistencia = 'Excusa Justificada',
    observaciones = 'Se validó incapacidad médica'
WHERE id_asistencia = 7
AND estado_asistencia = 'Ausente';

INSERT INTO Novedades_Excusa (
    id_asistencia, motivo, fecha_validacion, id_instructor
)
VALUES
(7,'Incapacidad médica','2026-12-07',8);

INSERT INTO Historial_Cambios (
    id_asistencia, estado_anterior, estado_nuevo,
    observacion, id_usuario
)
VALUES
(7,'Ausente','Excusa Justificada',
'Se validó incapacidad médica',8);

COMMIT;

SELECT * FROM Asistencias
WHERE id_asistencia = 7;

-- Insertar un registro temporal

INSERT INTO Programas (codigo_programa, nombre_programa)
VALUES ('TEMP001','Programa temporal');

-- Eliminar únicamente el registro temporal

DELETE FROM Programas
WHERE id_programa > 0
AND codigo_programa = 'TEMP001';

SELECT * FROM Programas;

SELECT
    u.nombres,
    u.apellidos,
    COUNT(*) AS sesiones_registradas,
    ROUND(
        SUM(CASE
            WHEN a.estado_asistencia = 'Presente'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS porcentaje_asistencia
FROM Usuarios u
INNER JOIN Asistencias a
    ON u.id_usuario = a.id_aprendiz
GROUP BY u.id_usuario, u.nombres, u.apellidos;

