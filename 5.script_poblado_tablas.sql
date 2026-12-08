-- Población que respeta las restricciones y los triggers

INSERT INTO Cuentas (cuentaId, email, nombre, contraseña) VALUES
(1, 'giulia@mail.com', 'Giulia', '1234'),
(2, 'javier@mail.com', 'Javier', '1235'),
(3, 'pablo@mail.com', 'Pablo', '1236'),
(4, 'admin@mail.com', 'Juan', '1237'),
(5, 'magdalena@mail.com', 'Magdalena', '1238');

INSERT INTO Usuarios (cuentaId) VALUES
(1),
(2),
(3),
(5);

INSERT INTO Administradores (cuentaId) VALUES
(4);

INSERT INTO Moderadores (cuentaId, fechaNombramiento) VALUES
(1, '2026-12-06');

INSERT INTO Cursos (cursoId, nombre) VALUES
(1, 'PRIMERO'),
(2, 'SEGUNDO'),
(3, 'TERCERO');

INSERT INTO Asignaturas (asignaturaId, cursoId, código, nombre, créditos) VALUES
(1, 1, '2050003', 'Circuitos Electrónicos Digitales', 6),
(2, 2, '2050046', 'Introducción a la Ingeniería del Software y los Sistemas de Información I', 6),
(3, 3, '2060021', 'Inteligencia Artificial', 6);

INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES
(1, 1, 2, 'Circuitos Combinacionales', 'Apuntes de Teoría de Circuitos combinacionales', '2026-10-17', 'circuitos_combinacionales.pdf', '2026/27', 'TEORÍA'),
(2, 1, 3, 'Circuitos Secuenciales', 'Primer parcial, exámenes anteriores', '2025-09-12', 'circuitosSecuenciales.docx', '2025/26', 'EXÁMENES'),
(3, 2, 2, 'SQL', 'Funciones en SQL', '2026-12-01', 'sql.docx', '2024/25', 'EJERCICIOS'),
(4, 3, 3, 'Aprendizaje Automático', 'Apuntes del tema 4', '2026-11-03', 'Tema4.pptx', '2026/27', 'TEORÍA');

INSERT INTO Descargas (descargaId, descargadorId, apunteId, fecha) VALUES
(1, 5, 1, '2026-11-01'),
(2, 3, 3, '2026-12-02'),
(3, 2, 4, '2026-12-03'),
(4, 5, 4, '2026-11-05'),
(5, 1, 1, '2026-10-19'),
(6, 3, 1, '2026-12-05');

INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES
(1, 1, 5, 5, 'Apuntes muy claros y bien organizados', '2026-12-06'),
(2, 4, 2, 3, 'Apuntes bastante buenos, pero faltan algunas cosas', '2026-12-05'),
(3, 3, 3, 4, NULL, '2026-12-04'),
(4, 4, 5, 1, 'Hay errores y faltan cosas fundamentales', '2026-11-10');

INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(1, 4, 5, NULL, 'Hay muchos errores', '2026-12-06', 'PENDIENTE'),
(2, 1, 3, 1, 'Hay informaciones erróneas', '2026-12-05', 'ACEPTADA');

-- Datos para poder aplicar la RN-06 (Pablo tiene 6 denuncias aceptadas sobre su apunte 4)
-- Datos para poder aplicar la RN-04 (El apunte 2 tiene 10 denuncias pendientes de usuarios distintos y queda oculto)
INSERT INTO Cuentas (cuentaId, email, nombre, contraseña) VALUES
(6, 'rodrigo@mail.com', 'Rodrigo', '1239'),
(7, 'hugo@mail.com', 'Hugo', '1235'),
(8, 'daniel@mail.com', 'Daniel', '1236'),
(9, 'lucia@mail.com', 'Lucía', '1237'),
(10, 'sergio@mail.com', 'Sergio', '1238'),
(11, 'carmen@mail.com', 'Carmen', '1239'),
(12, 'alvaro@mail.com', 'Álvaro', '1240');

INSERT INTO Usuarios (cuentaId) VALUES
(6),
(7),
(8),
(9),
(10),
(11),
(12);

INSERT INTO Descargas (descargaId, descargadorId, apunteId, fecha) VALUES
(7, 6, 4, '2026-11-10'),
(8, 7, 4, '2026-11-12'),
(9, 8, 4, '2026-11-15'),
(10, 9, 4, '2026-11-20'),
(11, 10, 4, '2026-12-03'),
(12, 11, 4, '2026-12-05');

INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(3, 4, 6, 1, 'Hay muchos errores', '2026-12-06', 'ACEPTADA'),
(4, 4, 7, 1, 'Se inventa las soluciones', '2026-12-06', 'ACEPTADA'),
(5, 4, 8, 1, 'El contenido es irrelevante', '2026-12-05', 'ACEPTADA'),
(6, 4, 9, 1, 'Se ha confundido de asignatura', '2026-12-05', 'ACEPTADA'),
(7, 4, 10, 1, 'Tiene una letra muy mala y no se entiende lo que escribe', '2026-12-05', 'ACEPTADA'),
(8, 4, 11, 1, 'Contiene información desactualizada', '2026-12-06', 'ACEPTADA'),
(9, 2, 1, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(10, 2, 2, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(11, 2, 5, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(12, 2, 6, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(13, 2, 7, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(14, 2, 8, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(15, 2, 9, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(16, 2, 10, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(17, 2, 11, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE'),
(18, 2, 12, NULL, 'Contenido inadecuado', '2026-12-06', 'PENDIENTE');


-- CASOS QUE DEBEN FALLAR

-- Trigger01 (RN-01): Pablo (3) reseña su propio apunte 4 y da error porque no puede reseñar apuntes que no ha descargado o de los que es autor
-- INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES (5, 4, 3, 5, 'Buenos apuntes', '2026-12-06');

-- Trigger01 (RN-01): Magdalena (5) reseña el apunte 2 sin haberlo descargado y da error por el mismo motivo
-- INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES (5, 2, 5, 3, 'Apuntes super', '2026-12-06');

-- Trigger02 (RN-03): Pablo (3) denuncia su propio apunte 4 y da error porque no puede denunciar sus propios apuntes
-- INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES (19, 4, 3, NULL, 'Apuntes con errores', '2026-12-06', 'PENDIENTE');

-- Trigger03 (RN-06): Pablo (3) tiene 6 denuncias aceptadas, intenta subir un apunte y da error porque no puede subir apuntes
-- INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES (5, 1, 3, 'Búsqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-06', 'tema1.pdf', '2026/27', 'TEORÍA');

-- Trigger04: se borra el apunte 1, que tiene denuncias aceptadas, y da error porque no puede ser borrado
-- DELETE FROM Apuntes WHERE apunteId = 1;

-- Trigger05: se añade como usuario la cuenta 4, que es de un administrador, y da error porque no puede ser también de un usuario
-- INSERT INTO Usuarios (cuentaId) VALUES (4);

-- Trigger06: se añade como administrador la cuenta 1, que es de un usuario, y da error porque no puede ser también de un administrador
-- INSERT INTO Administradores (cuentaId) VALUES (1);

-- Trigger07 (RN-04): Magdalena (5) descarga el apunte 2, que está oculto por tener 10 denuncias pendientes, y da error porque no puede ser descargado
-- INSERT INTO Descargas (descargaId, descargadorId, apunteId, fecha) VALUES (13, 5, 2, '2026-12-06');

-- RN-02: Magdalena (5) reseña el apunte 1, que ya había reseñado, y da error por clave duplicada (Duplicate entry)
-- INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES (5, 1, 5, 4, 'Otra reseña', '2026-12-06');

-- RN-03: Magdalena (5) denuncia el apunte 4, que ya había denunciado, y da error por clave duplicada (Duplicate entry)
-- INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES (19, 4, 5, NULL, 'Otra denuncia', '2026-12-06', 'PENDIENTE');

-- CursoVálido: se inserta el curso 'QUINTO' y da error porque no es un curso válido
-- INSERT INTO Cursos (cursoId, nombre) VALUES (4, 'QUINTO');

-- CréditosPositivos: se inserta una asignatura con 0 créditos y da error porque los créditos deben ser mayores que 0
-- INSERT INTO Asignaturas (asignaturaId, cursoId, código, nombre, créditos) VALUES (4, 1, '2050030', 'Criptografía', 0);

-- FormatoAñoAcadémico: se inserta un apunte con el año '2026-27' y da error porque no tiene el formato 2026/27
-- INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES (5, 1, 5, 'Búsqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-06', 'tema1.pdf', '2026-27', 'TEORÍA');

-- TipoVálidoApunte: se inserta un apunte de tipo 'PRUEBAS' y da error porque no es un tipo válido
-- INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES (5, 1, 5, 'Búsqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-06', 'tema1.pdf', '2026/27', 'PRUEBAS');

-- RI03_PuntuaciónEntre1y5: Pablo (3) reseña el apunte 1, que sí ha descargado, con puntuación 0 y da error porque debe estar entre 1 y 5
-- INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES (5, 1, 3, 0, 'Buenos apuntes', '2026-12-06');

-- RI04_ModeradorSoloSiRevisada: se inserta una denuncia pendiente con moderador y da error porque solo las denuncias revisadas pueden tener moderador
-- INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES (19, 4, 2, 1, 'Hay muchos errores', '2026-12-06', 'PENDIENTE');
