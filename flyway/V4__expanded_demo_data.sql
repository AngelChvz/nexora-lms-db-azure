-- ============================================================
-- Nexora LMS - Ampliación de datos demo para Azure
-- No modifica V2__seed.sql. Se aplica después de V3.
-- ============================================================

SET NOCOUNT ON;

-- ------------------------------------------------------------
-- 1. Método de evaluación por curso
-- ------------------------------------------------------------
IF COL_LENGTH('curso', 'metodo_evaluacion') IS NULL
    ALTER TABLE curso ADD metodo_evaluacion NVARCHAR(1000) NULL;

IF COL_LENGTH('curso', 'nota_minima') IS NULL
    ALTER TABLE curso ADD nota_minima DECIMAL(5,2) NOT NULL
        CONSTRAINT df_curso_nota_minima DEFAULT 13.00;
GO

UPDATE curso
SET metodo_evaluacion = COALESCE(metodo_evaluacion,
        CASE id
            WHEN 1 THEN N'Prácticas 40% · Cuestionarios 30% · Informe final 30%'
            WHEN 2 THEN N'Laboratorios 35% · Cuestionarios 25% · Proyecto cloud 40%'
            WHEN 3 THEN N'Sprint reviews 30% · Entregables 40% · Evaluación final 30%'
            WHEN 4 THEN N'Prácticas 40% · Proyecto 40% · Cuestionario 20%'
            WHEN 5 THEN N'Controles 30% · Auditoría 40% · Examen 30%'
            WHEN 6 THEN N'Talleres 35% · Proyecto full stack 45% · Cuestionarios 20%'
        END),
    nota_minima = COALESCE(nota_minima, 13.00)
WHERE id BETWEEN 1 AND 6;
GO

-- ------------------------------------------------------------
-- 2. Más administradores, docentes y estudiantes
-- ------------------------------------------------------------
SET IDENTITY_INSERT usuario ON;
INSERT INTO usuario (id, nombres, apellidos, correo, password_hash, rol, estado, telefono, cargo, creado_en) VALUES
(11, N'Rosa María', N'Delgado Ponce', N'rosa.delgado@nexora.com', N'$2a$10$V3xMEVwZvvKkwLQrPMFeQeTDjnNm40UnUnn8vSihD3goQtD93kX8G', N'ADMIN', N'ACTIVO', N'+51 987 111 222', N'Coordinadora Académica', DATEADD(day, -85, SYSDATETIME())),
(12, N'Javier', N'Ortega Luna', N'javier.ortega@nexora.com', N'$2a$10$V3xMEVwZvvKkwLQrPMFeQeTDjnNm40UnUnn8vSihD3goQtD93kX8G', N'ADMIN', N'ACTIVO', N'+51 986 222 333', N'Administrador de Plataforma', DATEADD(day, -82, SYSDATETIME())),
(13, N'Elena', N'Vargas Ríos', N'elena.vargas@nexora.com', N'$2a$10$BaAt7O/JBOwHI8dexnETXOnAFgVSxal6jl4WtpsOa.HIItpzHkTJm', N'DOCENTE', N'ACTIVO', N'+51 985 333 444', N'Especialista en Inteligencia Artificial', DATEADD(day, -78, SYSDATETIME())),
(14, N'Pablo', N'Mendoza Cruz', N'pablo.mendoza@nexora.com', N'$2a$10$BaAt7O/JBOwHI8dexnETXOnAFgVSxal6jl4WtpsOa.HIItpzHkTJm', N'DOCENTE', N'ACTIVO', N'+51 984 444 555', N'Arquitecto de Software', DATEADD(day, -74, SYSDATETIME())),
(15, N'Sofía', N'Navarro Gil', N'sofia.navarro@nexora.com', N'$2a$10$BaAt7O/JBOwHI8dexnETXOnAFgVSxal6jl4WtpsOa.HIItpzHkTJm', N'DOCENTE', N'ACTIVO', N'+51 983 555 666', N'Consultora en Transformación Digital', DATEADD(day, -71, SYSDATETIME())),
(16, N'Ricardo', N'Salas Peña', N'ricardo.salas@nexora.com', N'$2a$10$BaAt7O/JBOwHI8dexnETXOnAFgVSxal6jl4WtpsOa.HIItpzHkTJm', N'DOCENTE', N'ACTIVO', N'+51 982 666 777', N'Especialista en Ciberseguridad', DATEADD(day, -68, SYSDATETIME())),
(17, N'Ana', N'Flores Campos', N'ana.flores@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 981 777 888', N'Estudiante de Ingeniería de Sistemas', DATEADD(day, -60, SYSDATETIME())),
(18, N'Luis', N'Cabrera Rojas', N'luis.cabrera@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 980 888 999', N'Estudiante de Ingeniería de Software', DATEADD(day, -58, SYSDATETIME())),
(19, N'María', N'Pérez León', N'maria.perez@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 979 999 000', N'Estudiante de Ciencia de Datos', DATEADD(day, -56, SYSDATETIME())),
(20, N'Jorge', N'Ramírez Soto', N'jorge.ramirez@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 978 111 222', N'Estudiante de Ingeniería de Sistemas', DATEADD(day, -54, SYSDATETIME())),
(21, N'Daniela', N'Torres Vega', N'daniela.torres@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 977 222 333', N'Estudiante de Diseño Digital', DATEADD(day, -52, SYSDATETIME())),
(22, N'Fernando', N'Castro Ruiz', N'fernando.castro@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 976 333 444', N'Estudiante de Ingeniería de Software', DATEADD(day, -50, SYSDATETIME())),
(23, N'Paola', N'Herrera Díaz', N'paola.herrera@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 975 444 555', N'Estudiante de Administración', DATEADD(day, -48, SYSDATETIME())),
(24, N'Miguel', N'Guzmán Ortiz', N'miguel.guzman@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 974 555 666', N'Estudiante de Ingeniería Industrial', DATEADD(day, -46, SYSDATETIME())),
(25, N'Karla', N'Molina Reyes', N'karla.molina@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 973 666 777', N'Estudiante de Ciberseguridad', DATEADD(day, -44, SYSDATETIME())),
(26, N'Alonso', N'Ríos Mendoza', N'alonso.rios@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 972 777 888', N'Estudiante de Ingeniería de Sistemas', DATEADD(day, -42, SYSDATETIME())),
(27, N'Bianca', N'Ponce Salas', N'bianca.ponce@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 971 888 999', N'Estudiante de Comunicación', DATEADD(day, -40, SYSDATETIME())),
(28, N'Rodrigo', N'Vega Castro', N'rodrigo.vega@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 970 999 000', N'Estudiante de Ingeniería de Software', DATEADD(day, -38, SYSDATETIME())),
(29, N'Lucero', N'Sánchez Paredes', N'lucero.sanchez@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'ACTIVO', N'+51 969 111 222', N'Estudiante de Marketing Digital', DATEADD(day, -36, SYSDATETIME())),
(30, N'Emilio', N'Zúñiga Torres', N'emilio.zuniga@nexora.com', N'$2a$10$PhbaczZ9jVMBk6Y9MbPIUe/xeERzOgHWfXs4HQlEywBFErrZUOTAu', N'ESTUDIANTE', N'INACTIVO', N'+51 968 222 333', N'Estudiante de Ingeniería de Sistemas', DATEADD(day, -34, SYSDATETIME()));
SET IDENTITY_INSERT usuario OFF;

-- ------------------------------------------------------------
-- 3. Nuevas categorías y cursos
-- ------------------------------------------------------------
SET IDENTITY_INSERT categoria ON;
INSERT INTO categoria (id, nombre, descripcion, estado, creado_en) VALUES
(5, N'Inteligencia Artificial', N'Modelos generativos, aprendizaje automático y aplicaciones de IA.', N'ACTIVA', DATEADD(day, -80, SYSDATETIME())),
(6, N'Desarrollo de Software', N'APIs, aplicaciones web y desarrollo móvil moderno.', N'ACTIVA', DATEADD(day, -78, SYSDATETIME())),
(7, N'Transformación Digital', N'Estrategia digital, innovación y gestión del cambio.', N'ACTIVA', DATEADD(day, -76, SYSDATETIME())),
(8, N'Gestión de Datos', N'Visualización, storytelling y gobierno del dato.', N'ACTIVA', DATEADD(day, -74, SYSDATETIME()));
SET IDENTITY_INSERT categoria OFF;

SET IDENTITY_INSERT curso ON;
INSERT INTO curso (id, codigo, nombre, descripcion, categoria_id, docente_id, estado, horas, cupo, portada_url, metodo_evaluacion, nota_minima, creado_en) VALUES
(7, N'IA-501', N'Inteligencia Artificial Aplicada', N'Fundamentos de machine learning, modelos generativos y despliegue de soluciones de IA.', 5, 13, N'PUBLICADO', 40, 25, N'/img/datos-web.jpeg', N'Laboratorios 40% · Proyecto IA 40% · Cuestionarios 20%', 13.00, DATEADD(day, -30, SYSDATETIME())),
(8, N'DEV-310', N'Desarrollo Backend con Spring Boot', N'Construcción de APIs REST seguras, persistencia JPA y despliegue en contenedores.', 6, 14, N'PUBLICADO', 48, 30, N'/img/cloud-web.jpeg', N'Prácticas 30% · Proyecto backend 50% · Evaluaciones 20%', 13.00, DATEADD(day, -28, SYSDATETIME())),
(9, N'DEV-320', N'Aplicaciones Móviles Modernas', N'Diseño y desarrollo de aplicaciones móviles con enfoque en experiencia de usuario.', 6, 14, N'PUBLICADO', 36, 25, N'/img/cloud-web.jpeg', N'Prototipos 35% · App móvil 45% · Cuestionarios 20%', 13.00, DATEADD(day, -26, SYSDATETIME())),
(10, N'DIG-210', N'Transformación Digital y Innovación', N'Estrategia digital, modelos de negocio, innovación y gestión del cambio organizacional.', 7, 15, N'PUBLICADO', 32, 30, N'/img/gestion-agil-web.jpeg', N'Casos 30% · Plan de transformación 50% · Evaluación 20%', 13.00, DATEADD(day, -24, SYSDATETIME())),
(11, N'SEG-220', N'Respuesta a Incidentes y SOC', N'Operaciones de seguridad, detección temprana, playbooks y respuesta ante incidentes.', 1, 16, N'PUBLICADO', 40, 24, N'/img/ciberseguridad-web.jpeg', N'Simulaciones 40% · Playbook 40% · Cuestionario 20%', 13.00, DATEADD(day, -22, SYSDATETIME())),
(12, N'DAT-310', N'Visualización de Datos y Storytelling', N'Diseño de tableros, narrativa visual y comunicación de hallazgos para decisiones.', 8, 15, N'PUBLICADO', 30, 28, N'/img/datos-web.jpeg', N'Tableros 40% · Storytelling 40% · Cuestionario 20%', 13.00, DATEADD(day, -20, SYSDATETIME()));
SET IDENTITY_INSERT curso OFF;

-- ------------------------------------------------------------
-- 4. Inscripciones
-- ------------------------------------------------------------
SET IDENTITY_INSERT inscripcion ON;
INSERT INTO inscripcion (id, curso_id, estudiante_id, fecha, estado, creado_en) VALUES
(100, 7, 5, CAST(DATEADD(day, -18, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -18, SYSDATETIME())),
(101, 7, 6, CAST(DATEADD(day, -18, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -18, SYSDATETIME())),
(102, 7, 7, CAST(DATEADD(day, -17, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -17, SYSDATETIME())),
(103, 7, 8, CAST(DATEADD(day, -17, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -17, SYSDATETIME())),
(104, 7, 9, CAST(DATEADD(day, -16, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -16, SYSDATETIME())),
(105, 7, 17, CAST(DATEADD(day, -16, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -16, SYSDATETIME())),
(106, 7, 18, CAST(DATEADD(day, -15, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -15, SYSDATETIME())),
(107, 8, 5, CAST(DATEADD(day, -17, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -17, SYSDATETIME())),
(108, 8, 6, CAST(DATEADD(day, -16, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -16, SYSDATETIME())),
(109, 8, 7, CAST(DATEADD(day, -15, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -15, SYSDATETIME())),
(110, 8, 8, CAST(DATEADD(day, -15, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -15, SYSDATETIME())),
(111, 8, 9, CAST(DATEADD(day, -14, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -14, SYSDATETIME())),
(112, 8, 19, CAST(DATEADD(day, -14, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -14, SYSDATETIME())),
(113, 8, 20, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(114, 9, 6, CAST(DATEADD(day, -16, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -16, SYSDATETIME())),
(115, 9, 7, CAST(DATEADD(day, -15, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -15, SYSDATETIME())),
(116, 9, 8, CAST(DATEADD(day, -14, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -14, SYSDATETIME())),
(117, 9, 9, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(118, 9, 10, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(119, 9, 21, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(120, 9, 22, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(121, 10, 5, CAST(DATEADD(day, -15, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -15, SYSDATETIME())),
(122, 10, 6, CAST(DATEADD(day, -14, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -14, SYSDATETIME())),
(123, 10, 7, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(124, 10, 8, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(125, 10, 9, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(126, 10, 23, CAST(DATEADD(day, -11, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -11, SYSDATETIME())),
(127, 10, 24, CAST(DATEADD(day, -10, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -10, SYSDATETIME())),
(128, 11, 5, CAST(DATEADD(day, -14, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -14, SYSDATETIME())),
(129, 11, 6, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(130, 11, 7, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(131, 11, 8, CAST(DATEADD(day, -11, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -11, SYSDATETIME())),
(132, 11, 9, CAST(DATEADD(day, -10, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -10, SYSDATETIME())),
(133, 11, 25, CAST(DATEADD(day, -10, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -10, SYSDATETIME())),
(134, 11, 26, CAST(DATEADD(day, -9, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -9, SYSDATETIME())),
(135, 12, 5, CAST(DATEADD(day, -13, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -13, SYSDATETIME())),
(136, 12, 6, CAST(DATEADD(day, -12, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -12, SYSDATETIME())),
(137, 12, 7, CAST(DATEADD(day, -11, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -11, SYSDATETIME())),
(138, 12, 8, CAST(DATEADD(day, -10, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -10, SYSDATETIME())),
(139, 12, 9, CAST(DATEADD(day, -9, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -9, SYSDATETIME())),
(140, 12, 27, CAST(DATEADD(day, -9, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -9, SYSDATETIME())),
(141, 12, 28, CAST(DATEADD(day, -8, SYSDATETIME()) AS DATE), N'ACTIVA', DATEADD(day, -8, SYSDATETIME()));
SET IDENTITY_INSERT inscripcion OFF;

-- ------------------------------------------------------------
-- 5. Contenido de los nuevos cursos
-- ------------------------------------------------------------
SET IDENTITY_INSERT unidad ON;
INSERT INTO unidad (id, curso_id, titulo, descripcion, orden, creado_en) VALUES
(100, 7, N'Fundamentos de inteligencia artificial', N'Datos, modelos, entrenamiento y evaluación.', 1, DATEADD(day, -19, SYSDATETIME())),
(101, 7, N'Proyecto de IA aplicada', N'Diseño, despliegue y ética de una solución de IA.', 2, DATEADD(day, -18, SYSDATETIME())),
(102, 8, N'APIs con Spring Boot', N'Controladores, validación y seguridad de APIs REST.', 1, DATEADD(day, -18, SYSDATETIME())),
(103, 8, N'Persistencia y despliegue', N'JPA, migraciones y contenedores.', 2, DATEADD(day, -17, SYSDATETIME())),
(104, 9, N'Fundamentos de apps móviles', N'Componentes, navegación y estado.', 1, DATEADD(day, -17, SYSDATETIME())),
(105, 9, N'Experiencia y publicación', N'Accesibilidad, pruebas y distribución.', 2, DATEADD(day, -16, SYSDATETIME())),
(106, 10, N'Estrategia de transformación digital', N'Diagnóstico, visión y hoja de ruta.', 1, DATEADD(day, -16, SYSDATETIME())),
(107, 10, N'Innovación y casos de negocio', N'Priorización de iniciativas y gestión del cambio.', 2, DATEADD(day, -15, SYSDATETIME())),
(108, 11, N'Operaciones de un SOC', N'Monitoreo, correlación y triage de alertas.', 1, DATEADD(day, -15, SYSDATETIME())),
(109, 11, N'Respuesta a incidentes', N'Contención, erradicación y lecciones aprendidas.', 2, DATEADD(day, -14, SYSDATETIME())),
(110, 12, N'Visualización efectiva', N'Selección de gráficos y diseño de tableros.', 1, DATEADD(day, -14, SYSDATETIME())),
(111, 12, N'Storytelling con datos', N'Narrativa, contexto y comunicación ejecutiva.', 2, DATEADD(day, -13, SYSDATETIME()));
SET IDENTITY_INSERT unidad OFF;

SET IDENTITY_INSERT leccion ON;
INSERT INTO leccion (id, unidad_id, titulo, contenido, orden, duracion_min, creado_en) VALUES
(100, 100, N'Datos y aprendizaje supervisado', N'Exploraremos datasets etiquetados, variables objetivo y métricas de clasificación.', 1, 45, DATEADD(day, -19, SYSDATETIME())),
(101, 100, N'Modelos generativos', N'Repasaremos transformers, prompting y riesgos de alucinación.', 2, 40, DATEADD(day, -19, SYSDATETIME())),
(102, 101, N'Diseño del proyecto de IA', N'Definiremos el problema, los datos y los criterios de éxito.', 1, 50, DATEADD(day, -18, SYSDATETIME())),
(103, 101, N'Ética y despliegue', N'Analizaremos sesgos, privacidad y monitoreo en producción.', 2, 45, DATEADD(day, -18, SYSDATETIME())),
(104, 102, N'Controladores REST', N'Crearemos endpoints con validación y respuestas consistentes.', 1, 50, DATEADD(day, -18, SYSDATETIME())),
(105, 102, N'Seguridad de APIs', N'Aplicaremos autenticación, autorización y protección de datos.', 2, 45, DATEADD(day, -18, SYSDATETIME())),
(106, 103, N'JPA y migraciones', N'Modelaremos entidades y versionaremos el esquema con Flyway.', 1, 55, DATEADD(day, -17, SYSDATETIME())),
(107, 103, N'Docker y despliegue', N'Empaquetaremos la aplicación y configuraremos variables de entorno.', 2, 50, DATEADD(day, -17, SYSDATETIME())),
(108, 104, N'Componentes y navegación', N'Construiremos pantallas reutilizables y flujos de navegación.', 1, 45, DATEADD(day, -17, SYSDATETIME())),
(109, 104, N'Estado y consumo de APIs', N'Gestionaremos estado local y llamadas a servicios.', 2, 50, DATEADD(day, -17, SYSDATETIME())),
(110, 105, N'Accesibilidad móvil', N'Aplicaremos contraste, tamaños táctiles y lectores de pantalla.', 1, 40, DATEADD(day, -16, SYSDATETIME())),
(111, 105, N'Pruebas y publicación', N'Probaremos en emuladores y prepararemos la distribución.', 2, 45, DATEADD(day, -16, SYSDATETIME())),
(112, 106, N'Diagnóstico de madurez digital', N'Evaluaremos capacidades, procesos y experiencia del cliente.', 1, 45, DATEADD(day, -16, SYSDATETIME())),
(113, 106, N'Hoja de ruta digital', N'Priorizaremos iniciativas por impacto y factibilidad.', 2, 40, DATEADD(day, -16, SYSDATETIME())),
(114, 107, N'Casos de negocio', N'Cuantificaremos beneficios, costos y riesgos.', 1, 45, DATEADD(day, -15, SYSDATETIME())),
(115, 107, N'Gestión del cambio', N'Diseñaremos comunicación, formación y adopción.', 2, 40, DATEADD(day, -15, SYSDATETIME())),
(116, 108, N'Monitoreo y triage', N'Correlacionaremos alertas y priorizaremos incidentes.', 1, 50, DATEADD(day, -15, SYSDATETIME())),
(117, 108, N'Herramientas del SOC', N'Revisaremos SIEM, EDR y fuentes de inteligencia.', 2, 45, DATEADD(day, -15, SYSDATETIME())),
(118, 109, N'Playbooks de respuesta', N'Definiremos pasos de contención y comunicación.', 1, 50, DATEADD(day, -14, SYSDATETIME())),
(119, 109, N'Lecciones aprendidas', N'Documentaremos causas y mejoras posteriores.', 2, 40, DATEADD(day, -14, SYSDATETIME())),
(120, 110, N'Selección de gráficos', N'Elegiremos visualizaciones según la pregunta de negocio.', 1, 40, DATEADD(day, -14, SYSDATETIME())),
(121, 110, N'Diseño de tableros', N'Organizaremos jerarquía visual y filtros.', 2, 45, DATEADD(day, -14, SYSDATETIME())),
(122, 111, N'Narrativa de datos', N'Construiremos una historia con contexto y evidencia.', 1, 40, DATEADD(day, -13, SYSDATETIME())),
(123, 111, N'Comunicación ejecutiva', N'Presentaremos hallazgos y recomendaciones accionables.', 2, 35, DATEADD(day, -13, SYSDATETIME()));
SET IDENTITY_INSERT leccion OFF;

SET IDENTITY_INSERT material ON;
INSERT INTO material (id, leccion_id, nombre, tipo, ruta, tamanio_kb, subido_por, creado_en) VALUES
(100, 100, N'Google Machine Learning Crash Course', N'ENLACE', N'https://developers.google.com/machine-learning/crash-course', NULL, N'Elena Vargas Ríos', DATEADD(day, -19, SYSDATETIME())),
(101, 102, N'Guía de IA responsable', N'ENLACE', N'https://www.microsoft.com/ai/responsible-ai', NULL, N'Elena Vargas Ríos', DATEADD(day, -18, SYSDATETIME())),
(102, 104, N'Spring Boot Reference', N'ENLACE', N'https://docs.spring.io/spring-boot/index.html', NULL, N'Pablo Mendoza Cruz', DATEADD(day, -18, SYSDATETIME())),
(103, 106, N'Flyway Documentation', N'ENLACE', N'https://documentation.red-gate.com/flyway', NULL, N'Pablo Mendoza Cruz', DATEADD(day, -17, SYSDATETIME())),
(104, 108, N'Android Developers', N'ENLACE', N'https://developer.android.com/', NULL, N'Pablo Mendoza Cruz', DATEADD(day, -17, SYSDATETIME())),
(105, 110, N'Web Content Accessibility Guidelines', N'ENLACE', N'https://www.w3.org/WAI/standards-guidelines/wcag/', NULL, N'Pablo Mendoza Cruz', DATEADD(day, -16, SYSDATETIME())),
(106, 112, N'Digital Maturity Assessment', N'ENLACE', N'https://learn.microsoft.com/digital-transformation/', NULL, N'Sofía Navarro Gil', DATEADD(day, -16, SYSDATETIME())),
(107, 114, N'Business Model Canvas', N'ENLACE', N'https://www.strategyzer.com/library/the-business-model-canvas', NULL, N'Sofía Navarro Gil', DATEADD(day, -15, SYSDATETIME())),
(108, 116, N'MITRE ATT&CK', N'ENLACE', N'https://attack.mitre.org/', NULL, N'Ricardo Salas Peña', DATEADD(day, -15, SYSDATETIME())),
(109, 118, N'NIST Incident Response Guide', N'ENLACE', N'https://www.nist.gov/cyberframework', NULL, N'Ricardo Salas Peña', DATEADD(day, -14, SYSDATETIME())),
(110, 120, N'Data Visualization Catalogue', N'ENLACE', N'https://datavizcatalogue.com/', NULL, N'Sofía Navarro Gil', DATEADD(day, -14, SYSDATETIME())),
(111, 122, N'Storytelling with Data', N'ENLACE', N'https://www.storytellingwithdata.com/', NULL, N'Sofía Navarro Gil', DATEADD(day, -13, SYSDATETIME()));
SET IDENTITY_INSERT material OFF;

-- ------------------------------------------------------------
-- 6. Actividades
-- ------------------------------------------------------------
SET IDENTITY_INSERT actividad ON;
INSERT INTO actividad (id, curso_id, unidad_id, titulo, tipo, descripcion, instrucciones, fecha_publicacion, fecha_limite, puntaje_max, estado, creado_por, creado_en) VALUES
(100, 7, 100, N'Laboratorio: modelo de clasificación', N'TAREA', N'Entrena y evalúa un modelo de clasificación con un dataset proporcionado.', N'Entrega el notebook, las métricas y un resumen de decisiones y limitaciones.', DATEADD(day, -3, SYSDATETIME()), DATEADD(day, 7, SYSDATETIME()), 20, N'DISPONIBLE', 13, DATEADD(day, -3, SYSDATETIME())),
(101, 7, 101, N'Evaluación de fundamentos de IA', N'CUESTIONARIO', N'Conceptos esenciales de aprendizaje automático y modelos generativos.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -2, SYSDATETIME()), DATEADD(day, 5, SYSDATETIME()), 20, N'DISPONIBLE', 13, DATEADD(day, -2, SYSDATETIME())),
(102, 8, 102, N'API REST con Spring Boot', N'TAREA', N'Construye una API REST con validación, manejo de errores y seguridad básica.', N'Entrega el repositorio, la colección de pruebas y las instrucciones de ejecución.', DATEADD(day, -3, SYSDATETIME()), DATEADD(day, 8, SYSDATETIME()), 20, N'DISPONIBLE', 14, DATEADD(day, -3, SYSDATETIME())),
(103, 8, 103, N'Evaluación de Spring Boot y JPA', N'CUESTIONARIO', N'Controladores, repositorios, configuración y perfiles.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -2, SYSDATETIME()), DATEADD(day, 6, SYSDATETIME()), 20, N'DISPONIBLE', 14, DATEADD(day, -2, SYSDATETIME())),
(104, 9, 104, N'Prototipo de aplicación móvil', N'TAREA', N'Diseña y prototipa una aplicación móvil para un caso de uso real.', N'Entrega el enlace al prototipo, el flujo de navegación y las decisiones de UX.', DATEADD(day, -4, SYSDATETIME()), DATEADD(day, 9, SYSDATETIME()), 20, N'DISPONIBLE', 14, DATEADD(day, -4, SYSDATETIME())),
(105, 9, 105, N'Evaluación de desarrollo móvil', N'CUESTIONARIO', N'Componentes, accesibilidad y distribución de aplicaciones.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -1, SYSDATETIME()), DATEADD(day, 4, SYSDATETIME()), 20, N'DISPONIBLE', 14, DATEADD(day, -1, SYSDATETIME())),
(106, 10, 106, N'Diagnóstico de madurez digital', N'TAREA', N'Evalúa la madurez digital de una organización ficticia.', N'Entrega el diagnóstico, las brechas priorizadas y una hoja de ruta inicial.', DATEADD(day, -12, SYSDATETIME()), DATEADD(day, -2, SYSDATETIME()), 20, N'CERRADA', 15, DATEADD(day, -12, SYSDATETIME())),
(107, 10, 107, N'Evaluación de transformación digital', N'CUESTIONARIO', N'Estrategia, innovación, indicadores y gestión del cambio.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -2, SYSDATETIME()), DATEADD(day, 5, SYSDATETIME()), 20, N'DISPONIBLE', 15, DATEADD(day, -2, SYSDATETIME())),
(108, 11, 108, N'Playbook de respuesta a incidentes', N'TAREA', N'Diseña un playbook para un incidente de seguridad simulado.', N'Incluye detección, contención, comunicación, erradicación y lecciones aprendidas.', DATEADD(day, -3, SYSDATETIME()), DATEADD(day, 7, SYSDATETIME()), 20, N'DISPONIBLE', 16, DATEADD(day, -3, SYSDATETIME())),
(109, 11, 109, N'Evaluación de operaciones SOC', N'CUESTIONARIO', N'Conceptos de SOC, indicadores de compromiso y respuesta.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -1, SYSDATETIME()), DATEADD(day, 6, SYSDATETIME()), 20, N'DISPONIBLE', 16, DATEADD(day, -1, SYSDATETIME())),
(110, 12, 110, N'Tablero de indicadores', N'TAREA', N'Construye un tablero para un caso de negocio con datos reales o simulados.', N'Entrega el tablero, los filtros y una conclusión ejecutiva.', DATEADD(day, -15, SYSDATETIME()), DATEADD(day, -3, SYSDATETIME()), 20, N'CERRADA', 15, DATEADD(day, -15, SYSDATETIME())),
(111, 12, 111, N'Evaluación de visualización de datos', N'CUESTIONARIO', N'Selección de gráficos, diseño y narrativa visual.', N'Responde las cuatro preguntas. La calificación es automática.', DATEADD(day, -2, SYSDATETIME()), DATEADD(day, 5, SYSDATETIME()), 20, N'DISPONIBLE', 15, DATEADD(day, -2, SYSDATETIME()));
SET IDENTITY_INSERT actividad OFF;

-- ------------------------------------------------------------
-- 7. Preguntas y opciones de los cuestionarios
-- ------------------------------------------------------------
SET IDENTITY_INSERT pregunta ON;
INSERT INTO pregunta (id, actividad_id, enunciado, tipo, puntaje, orden) VALUES
(100, 101, N'¿Qué tipo de aprendizaje utiliza datos etiquetados?', N'OPCION_MULTIPLE', 5, 1),
(101, 101, N'¿Qué arquitectura es la base de muchos modelos generativos?', N'OPCION_MULTIPLE', 5, 2),
(102, 101, N'¿Qué métrica evalúa un modelo de clasificación?', N'OPCION_MULTIPLE', 5, 3),
(103, 101, N'¿Qué riesgo debe mitigarse en un proyecto de IA?', N'OPCION_MULTIPLE', 5, 4),
(104, 103, N'¿Qué anotación define un controlador REST en Spring Boot?', N'OPCION_MULTIPLE', 5, 1),
(105, 103, N'¿Qué interfaz se usa para un repositorio JPA?', N'OPCION_MULTIPLE', 5, 2),
(106, 103, N'¿Qué archivo declara dependencias en Maven?', N'OPCION_MULTIPLE', 5, 3),
(107, 103, N'¿Qué propiedad activa un perfil de Spring?', N'OPCION_MULTIPLE', 5, 4),
(108, 105, N'¿Qué enfoque utiliza componentes nativos del dispositivo?', N'OPCION_MULTIPLE', 5, 1),
(109, 105, N'¿Qué herramienta permite probar una app en un dispositivo simulado?', N'OPCION_MULTIPLE', 5, 2),
(110, 105, N'¿Qué práctica mejora la accesibilidad de una app?', N'OPCION_MULTIPLE', 5, 3),
(111, 105, N'¿Qué plataforma distribuye aplicaciones Android?', N'OPCION_MULTIPLE', 5, 4),
(112, 107, N'¿Qué acción inicia una transformación digital?', N'OPCION_MULTIPLE', 5, 1),
(113, 107, N'¿Qué indicador mide la adopción de una solución digital?', N'OPCION_MULTIPLE', 5, 2),
(114, 107, N'¿Qué enfoque prioriza el valor para el cliente?', N'OPCION_MULTIPLE', 5, 3),
(115, 107, N'¿Qué riesgo es clave en la gestión del cambio?', N'OPCION_MULTIPLE', 5, 4),
(116, 109, N'¿Qué significa SOC?', N'OPCION_MULTIPLE', 5, 1),
(117, 109, N'¿Qué es un IOC?', N'OPCION_MULTIPLE', 5, 2),
(118, 109, N'¿Qué fase busca limitar el impacto de un incidente?', N'OPCION_MULTIPLE', 5, 3),
(119, 109, N'¿Qué documento guía la respuesta ante incidentes?', N'OPCION_MULTIPLE', 5, 4),
(120, 111, N'¿Qué gráfico compara mejor categorías?', N'OPCION_MULTIPLE', 5, 1),
(121, 111, N'¿Qué principio evita la saturación visual?', N'OPCION_MULTIPLE', 5, 2),
(122, 111, N'¿Qué elemento guía la lectura de un tablero?', N'OPCION_MULTIPLE', 5, 3),
(123, 111, N'¿Qué medida resume una tendencia central?', N'OPCION_MULTIPLE', 5, 4);
SET IDENTITY_INSERT pregunta OFF;

SET IDENTITY_INSERT opcion ON;
INSERT INTO opcion (id, pregunta_id, texto, es_correcta, orden) VALUES
(100, 100, N'Aprendizaje no supervisado', 0, 1),
(101, 100, N'Aprendizaje supervisado', 1, 2),
(102, 100, N'Aprendizaje por refuerzo', 0, 3),
(103, 100, N'Aprendizaje generativo', 0, 4),
(104, 101, N'Transformer', 1, 1),
(105, 101, N'SQL Server', 0, 2),
(106, 101, N'DNS', 0, 3),
(107, 101, N'RAID', 0, 4),
(108, 102, N'Latencia', 0, 1),
(109, 102, N'Exactitud', 1, 2),
(110, 102, N'Throughput', 0, 3),
(111, 102, N'Almacenamiento', 0, 4),
(112, 103, N'Aumentar ventas', 0, 1),
(113, 103, N'Reducir latencia', 0, 2),
(114, 103, N'Sesgo en los datos', 1, 3),
(115, 103, N'Mejorar el diseño', 0, 4),
(116, 104, N'@RestController', 1, 1),
(117, 104, N'@Entity', 0, 2),
(118, 104, N'@Table', 0, 3),
(119, 104, N'@Bean', 0, 4),
(120, 105, N'Runnable', 0, 1),
(121, 105, N'JpaRepository', 1, 2),
(122, 105, N'HttpServlet', 0, 3),
(123, 105, N'Comparable', 0, 4),
(124, 106, N'package.json', 0, 1),
(125, 106, N'Dockerfile', 0, 2),
(126, 106, N'pom.xml', 1, 3),
(127, 106, N'README.md', 0, 4),
(128, 107, N'spring.datasource.url', 0, 1),
(129, 107, N'spring.profiles.active', 1, 2),
(130, 107, N'server.port', 0, 3),
(131, 107, N'logging.level', 0, 4),
(132, 108, N'Solo web', 0, 1),
(133, 108, N'FTP', 0, 2),
(134, 108, N'Desarrollo nativo', 1, 3),
(135, 108, N'SQL', 0, 4),
(136, 109, N'Emulador', 1, 1),
(137, 109, N'Wireshark', 0, 2),
(138, 109, N'Terraform', 0, 3),
(139, 109, N'Excel', 0, 4),
(140, 110, N'Texto muy pequeño', 0, 1),
(141, 110, N'Contraste adecuado', 1, 2),
(142, 110, N'Animaciones infinitas', 0, 3),
(143, 110, N'Elementos sin etiqueta', 0, 4),
(144, 111, N'Google Play', 1, 1),
(145, 111, N'Docker Hub', 0, 2),
(146, 111, N'Maven Central', 0, 3),
(147, 111, N'npm', 0, 4),
(148, 112, N'Comprar hardware', 0, 1),
(149, 112, N'Diagnóstico de madurez', 1, 2),
(150, 112, N'Cambiar el logo', 0, 3),
(151, 112, N'Reducir personal', 0, 4),
(152, 113, N'Usuarios activos', 1, 1),
(153, 113, N'Número de cables', 0, 2),
(154, 113, N'Tamaño de oficina', 0, 3),
(155, 113, N'Color del logo', 0, 4),
(156, 114, N'Trabajo aislado', 0, 1),
(157, 114, N'Design thinking', 1, 2),
(158, 114, N'Pruebas manuales únicamente', 0, 3),
(159, 114, N'Decisiones informales', 0, 4),
(160, 115, N'Más servidores', 0, 1),
(161, 115, N'Resistencia al cambio', 1, 2),
(162, 115, N'Más reuniones', 0, 3),
(163, 115, N'Más correos', 0, 4),
(164, 116, N'Security Operations Center', 1, 1),
(165, 116, N'System Online Control', 0, 2),
(166, 116, N'Secure Operating Code', 0, 3),
(167, 116, N'Server Operations Cloud', 0, 4),
(168, 117, N'Índice de operaciones', 0, 1),
(169, 117, N'Indicador de compromiso', 1, 2),
(170, 117, N'Interfaz de configuración', 0, 3),
(171, 117, N'Protocolo de control', 0, 4),
(172, 118, N'Marketing', 0, 1),
(173, 118, N'Ventas', 0, 2),
(174, 118, N'Contención', 1, 3),
(175, 118, N'Diseño', 0, 4),
(176, 119, N'Playbook', 1, 1),
(177, 119, N'Factura', 0, 2),
(178, 119, N'Contrato', 0, 3),
(179, 119, N'Manual de marca', 0, 4),
(180, 120, N'Línea de tiempo', 0, 1),
(181, 120, N'Barras', 1, 2),
(182, 120, N'Dispersión', 0, 3),
(183, 120, N'Mapa', 0, 4),
(184, 121, N'Menos elementos', 1, 1),
(185, 121, N'Más colores', 0, 2),
(186, 121, N'Más fuentes', 0, 3),
(187, 121, N'Más animaciones', 0, 4),
(188, 122, N'Ruido', 0, 1),
(189, 122, N'Sombra', 0, 2),
(190, 122, N'Título y etiquetas', 1, 3),
(191, 122, N'Rotación', 0, 4),
(192, 123, N'Promedio', 1, 1),
(193, 123, N'Color', 0, 2),
(194, 123, N'Fuente', 0, 3),
(195, 123, N'Borde', 0, 4);
SET IDENTITY_INSERT opcion OFF;

-- ------------------------------------------------------------
-- 8. Entregas, respuestas y calificaciones
-- ------------------------------------------------------------
SET IDENTITY_INSERT entrega ON;
INSERT INTO entrega (id, actividad_id, estudiante_id, fecha_entrega, respuesta_texto, archivo_nombre, archivo_ruta, estado, creado_en) VALUES
(100, 101, 5, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(101, 101, 6, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(102, 101, 17, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(103, 103, 5, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(104, 103, 6, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(105, 103, 19, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(106, 105, 6, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(107, 105, 7, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(108, 105, 21, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(109, 107, 5, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(110, 107, 7, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(111, 107, 23, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(112, 109, 5, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(113, 109, 8, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(114, 109, 25, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(115, 111, 5, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(116, 111, 7, DATEADD(day, -1, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -1, SYSDATETIME())),
(117, 111, 27, DATEADD(day, -2, SYSDATETIME()), NULL, NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(118, 100, 5, DATEADD(day, -2, SYSDATETIME()), N'Notebook con modelo de clasificación, métricas y análisis de limitaciones.', NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(119, 102, 6, DATEADD(day, -2, SYSDATETIME()), N'Repositorio con API REST, pruebas y documentación de endpoints.', NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(120, 104, 7, DATEADD(day, -3, SYSDATETIME()), N'Prototipo móvil con flujo de navegación y decisiones de experiencia.', NULL, NULL, N'CALIFICADA', DATEADD(day, -3, SYSDATETIME())),
(121, 106, 5, DATEADD(day, -4, SYSDATETIME()), N'Diagnóstico de madurez digital y hoja de ruta priorizada.', NULL, NULL, N'CALIFICADA', DATEADD(day, -4, SYSDATETIME())),
(122, 108, 5, DATEADD(day, -2, SYSDATETIME()), N'Playbook de respuesta con detección, contención y comunicación.', NULL, NULL, N'CALIFICADA', DATEADD(day, -2, SYSDATETIME())),
(123, 110, 5, DATEADD(day, -5, SYSDATETIME()), N'Tablero de indicadores con filtros y conclusión ejecutiva.', NULL, NULL, N'CALIFICADA', DATEADD(day, -5, SYSDATETIME())),
(124, 100, 6, DATEADD(day, -1, SYSDATETIME()), N'Notebook preliminar con modelo y primeras métricas.', NULL, NULL, N'ENTREGADA', DATEADD(day, -1, SYSDATETIME()));
SET IDENTITY_INSERT entrega OFF;

DECLARE @Resultados TABLE (entrega_id BIGINT PRIMARY KEY, aciertos INT);
INSERT INTO @Resultados (entrega_id, aciertos) VALUES
(100, 3), (101, 4), (102, 2), (103, 3), (104, 4), (105, 2),
(106, 3), (107, 2), (108, 4), (109, 3), (110, 2), (111, 4),
(112, 4), (113, 3), (114, 2), (115, 3), (116, 4), (117, 2);

INSERT INTO respuesta (entrega_id, pregunta_id, opcion_id, texto_respuesta, es_correcta, puntaje, creado_en)
SELECT d.id, p.id,
       CASE WHEN p.orden <= r.aciertos THEN oc.id ELSE oi.id END,
       CASE WHEN p.orden <= r.aciertos THEN oc.texto ELSE oi.texto END,
       CASE WHEN p.orden <= r.aciertos THEN 1 ELSE 0 END,
       CASE WHEN p.orden <= r.aciertos THEN p.puntaje ELSE 0 END,
       d.fecha_entrega
FROM entrega d
JOIN @Resultados r ON r.entrega_id = d.id
JOIN pregunta p ON p.actividad_id = d.actividad_id
OUTER APPLY (SELECT TOP 1 id, texto FROM opcion WHERE pregunta_id = p.id AND es_correcta = 1 ORDER BY orden) oc
OUTER APPLY (SELECT TOP 1 id, texto FROM opcion WHERE pregunta_id = p.id AND es_correcta = 0 ORDER BY orden) oi
WHERE d.id BETWEEN 100 AND 117;

SET IDENTITY_INSERT calificacion ON;
INSERT INTO calificacion (id, entrega_id, puntaje, retroalimentacion, fecha, calificado_por) VALUES
(100, 100, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(101, 101, 20, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(102, 102, 10, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(103, 103, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(104, 104, 20, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(105, 105, 10, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(106, 106, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(107, 107, 10, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(108, 108, 20, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(109, 109, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(110, 110, 10, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(111, 111, 20, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(112, 112, 20, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(113, 113, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(114, 114, 10, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(115, 115, 15, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(116, 116, 20, N'Corrección automática del cuestionario.', DATEADD(day, -1, SYSDATETIME()), NULL),
(117, 117, 10, N'Corrección automática del cuestionario.', DATEADD(day, -2, SYSDATETIME()), NULL),
(118, 118, 18, N'Buen modelo y métricas bien documentadas. Profundiza en la interpretación de errores.', DATEADD(day, -1, SYSDATETIME()), 13),
(119, 119, 16, N'API funcional y bien organizada. Mejora la cobertura de pruebas de seguridad.', DATEADD(day, -1, SYSDATETIME()), 14),
(120, 120, 17, N'Prototipo claro y usable. Incorpora pruebas con usuarios reales.', DATEADD(day, -2, SYSDATETIME()), 14),
(121, 121, 15, N'Diagnóstico completo. La hoja de ruta puede priorizar mejor el impacto.', DATEADD(day, -3, SYSDATETIME()), 15),
(122, 122, 19, N'Playbook muy completo y bien estructurado.', DATEADD(day, -1, SYSDATETIME()), 16),
(123, 123, 18, N'Tablero claro y bien enfocado en decisiones. Excelente narrativa.', DATEADD(day, -4, SYSDATETIME()), 15);
SET IDENTITY_INSERT calificacion OFF;

-- ------------------------------------------------------------
-- 9. Avisos y auditoría
-- ------------------------------------------------------------
SET IDENTITY_INSERT aviso ON;
INSERT INTO aviso (id, curso_id, titulo, mensaje, tipo, estado, fecha_publicacion, autor_id, creado_en) VALUES
(100, 7, N'Bienvenida al curso de IA aplicada', N'Durante el curso trabajaremos con datasets reales y modelos generativos. Revisa la guía de IA responsable.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -2, SYSDATETIME()), 13, DATEADD(day, -2, SYSDATETIME())),
(101, 7, N'Entrega del laboratorio de clasificación', N'La entrega cierra en una semana. Incluye métricas y análisis de limitaciones.', N'IMPORTANTE', N'PUBLICADO', DATEADD(day, -1, SYSDATETIME()), 13, DATEADD(day, -1, SYSDATETIME())),
(102, 8, N'Repositorio de ejemplos disponible', N'Ya puedes acceder al repositorio base de Spring Boot desde los materiales del curso.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -3, SYSDATETIME()), 14, DATEADD(day, -3, SYSDATETIME())),
(103, 8, N'Revisión de APIs', N'La revisión de APIs será el viernes. Prepara la colección de pruebas y la documentación.', N'IMPORTANTE', N'PUBLICADO', DATEADD(day, -1, SYSDATETIME()), 14, DATEADD(day, -1, SYSDATETIME())),
(104, 9, N'Prototipo móvil: criterios de evaluación', N'Revisa la rúbrica de UX y accesibilidad antes de entregar el prototipo.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -4, SYSDATETIME()), 14, DATEADD(day, -4, SYSDATETIME())),
(105, 9, N'Pruebas en emulador', N'La sesión práctica se realizará en el laboratorio de dispositivos móviles.', N'IMPORTANTE', N'PUBLICADO', DATEADD(day, -1, SYSDATETIME()), 14, DATEADD(day, -1, SYSDATETIME())),
(106, 10, N'Diagnóstico de madurez digital', N'La entrega del diagnóstico cierra pronto. Revisa la plantilla y los criterios de priorización.', N'URGENTE', N'PUBLICADO', DATEADD(day, -2, SYSDATETIME()), 15, DATEADD(day, -2, SYSDATETIME())),
(107, 10, N'Caso de negocio de innovación', N'Se publicó un nuevo caso de negocio en los materiales de la unidad 2.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -3, SYSDATETIME()), 15, DATEADD(day, -3, SYSDATETIME())),
(108, 11, N'Simulación de incidente SOC', N'La simulación se realizará en equipos. Revisa el playbook y los roles asignados.', N'IMPORTANTE', N'PUBLICADO', DATEADD(day, -2, SYSDATETIME()), 16, DATEADD(day, -2, SYSDATETIME())),
(109, 11, N'Actualización de reglas de detección', N'Se actualizaron las reglas de detección en el laboratorio. Vuelve a revisar los logs.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -4, SYSDATETIME()), 16, DATEADD(day, -4, SYSDATETIME())),
(110, 12, N'Tablero ejecutivo: revisión', N'La revisión de tableros será el jueves. Incluye conclusiones y próximos pasos.', N'IMPORTANTE', N'PUBLICADO', DATEADD(day, -1, SYSDATETIME()), 15, DATEADD(day, -1, SYSDATETIME())),
(111, 12, N'Nuevo dataset de ventas', N'Se publicó un dataset actualizado para el ejercicio de storytelling.', N'INFORMATIVO', N'PUBLICADO', DATEADD(day, -3, SYSDATETIME()), 15, DATEADD(day, -3, SYSDATETIME()));
SET IDENTITY_INSERT aviso OFF;

INSERT INTO auditoria (usuario_id, usuario_nombre, accion, entidad, entidad_id, detalle, ip, fecha_hora) VALUES
(11, N'Rosa María Delgado Ponce', N'CREAR_USUARIO', N'usuario', 17, N'Se registró la cuenta de Ana Flores Campos.', N'127.0.0.1', DATEADD(day, -20, SYSDATETIME())),
(12, N'Javier Ortega Luna', N'CREAR_CURSO', N'curso', 7, N'Se creó el curso IA-501 Inteligencia Artificial Aplicada.', N'127.0.0.1', DATEADD(day, -19, SYSDATETIME())),
(13, N'Elena Vargas Ríos', N'PUBLICAR_ACTIVIDAD', N'actividad', 101, N'Se publicó la evaluación de fundamentos de IA.', N'127.0.0.1', DATEADD(day, -2, SYSDATETIME())),
(14, N'Pablo Mendoza Cruz', N'CREAR_ACTIVIDAD', N'actividad', 102, N'Se creó la actividad API REST con Spring Boot.', N'127.0.0.1', DATEADD(day, -3, SYSDATETIME())),
(15, N'Sofía Navarro Gil', N'PUBLICAR_AVISO', N'aviso', 110, N'Se publicó el aviso de revisión de tableros.', N'127.0.0.1', DATEADD(day, -1, SYSDATETIME())),
(16, N'Ricardo Salas Peña', N'CALIFICAR_ENTREGA', N'entrega', 122, N'Se calificó el playbook de respuesta a incidentes.', N'127.0.0.1', DATEADD(day, -1, SYSDATETIME())),
(11, N'Rosa María Delgado Ponce', N'CREAR_INSCRIPCION', N'inscripcion', 135, N'Se matriculó a un estudiante en Visualización de Datos.', N'127.0.0.1', DATEADD(day, -13, SYSDATETIME())),
(12, N'Javier Ortega Luna', N'ACTUALIZAR_ESTADO_USUARIO', N'usuario', 30, N'Se desactivó la cuenta de Emilio Zúñiga Torres.', N'127.0.0.1', DATEADD(day, -9, SYSDATETIME())),
(13, N'Elena Vargas Ríos', N'PUBLICAR_MATERIAL', N'material', 100, N'Se publicó el recurso de Machine Learning Crash Course.', N'127.0.0.1', DATEADD(day, -19, SYSDATETIME())),
(14, N'Pablo Mendoza Cruz', N'CREAR_PREGUNTA', N'pregunta', 104, N'Se agregó una pregunta a la evaluación de Spring Boot.', N'127.0.0.1', DATEADD(day, -2, SYSDATETIME())),
(15, N'Sofía Navarro Gil', N'CREAR_ACTIVIDAD', N'actividad', 110, N'Se creó el tablero de indicadores del curso DAT-310.', N'127.0.0.1', DATEADD(day, -15, SYSDATETIME())),
(16, N'Ricardo Salas Peña', N'PUBLICAR_AVISO', N'aviso', 108, N'Se publicó la simulación de incidente SOC.', N'127.0.0.1', DATEADD(day, -2, SYSDATETIME())),
(11, N'Rosa María Delgado Ponce', N'INICIO_SESION', N'usuario', 11, N'Acceso al portal administrativo.', N'127.0.0.1', DATEADD(hour, -3, SYSDATETIME())),
(12, N'Javier Ortega Luna', N'INICIO_SESION', N'usuario', 12, N'Acceso al portal administrativo.', N'127.0.0.1', DATEADD(hour, -2, SYSDATETIME())),
(13, N'Elena Vargas Ríos', N'INICIO_SESION', N'usuario', 13, N'Acceso al portal docente.', N'127.0.0.1', DATEADD(hour, -1, SYSDATETIME()));
