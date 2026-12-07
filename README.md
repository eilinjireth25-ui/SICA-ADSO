# SICA-ADSO

## Sistema de Control de Asistencia de Aprendices

Proyecto académico desarrollado para gestionar los registros de asistencia de los aprendices del SENA.

## Objetivo

Centralizar la información de asistencia, permitiendo registrar sesiones de formación, controlar inasistencias, gestionar excusas justificadas y consultar reportes académicos.

## Roles del sistema

- Administrador: gestión de usuarios, fichas, asignaciones y reportes.
- Instructor: registro de asistencias, sesiones y validación de excusas.
- Aprendiz: consulta del historial y resumen individual de asistencia.

## Tecnologías utilizadas

- MySQL Workbench.
- MySQL.
- Microsoft Excel.
- Draw.io.
- Git y GitHub.

## Estructura del proyecto

- Documentacion: requerimientos del sistema.
- Base_de_datos: normalización, diccionario de datos y scripts SQL.
- Diagramas: modelo entidad-relación y modelo relacional.
- Prototipos: diseños de las interfaces.
- Evidencias: capturas de las operaciones realizadas.

## Base de datos

Nombre: bd_control_asistencia.

Contiene diez tablas relacionadas mediante llaves primarias y foráneas.

## Instalación

1. Ejecutar el archivo 01_estructura_ddl.sql.
2. Ejecutar el archivo 02_datos_y_consultas_dml.sql sobre la base de datos recién creada.
3. Ejecutar el archivo 03_roles_y_permisos_dcl.sql con una cuenta autorizada.

## Estado del proyecto

Prototipo académico con datos ficticios de prueba. Las validaciones avanzadas y el control de acceso por usuario y ficha requieren implementación adicional.
