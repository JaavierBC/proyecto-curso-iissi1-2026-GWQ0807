-- población que respecta los CONSTRAINTS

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
(2, 1, 3, 'Circuitos Secuenciales', 'Primero parcial examenes anteriores', '2025-09-12', 'circuitosSecuenciales.word', '2025/26', 'EXÁMENES'),
(3, 2, 2, 'SQL', 'Funciones in SQL', '2026-12-01', 'sql.word', '2024/25', 'EJERCICIOS'), 
(4, 3, 3, 'Aprendizaje Automático', 'apuntes del tema 4', '2026-11-03', 'Tema4.pptx', '2026/27', 'TEORÍA');

INSERT INTO Descargas (descargaId, descargadorId, apunteId, fecha) VALUES
(1, 5, 1, '2026-11-01'), 
(2, 3, 3, '2026-12-10'),
(3, 2, 4, '2026-12-08'), 
(4, 5, 4, '2026-11-05'), 
(5, 2, 1, '2026-10-19'),
(6, 3, 1, '2026-12-05'); 


INSERT INTO Reseñas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES
(1, 1, 5, 5, 'apuntes muy claros y bien organizados', '2026-12-06'), 
(2, 4, 2, 3, 'apuntes bastantes buenos hechos pero faltan algunas cosas', '2026-12-11'),  
(3, 3, 3, 4, NULL, '2026-12-11'),
(4, 4, 5, 1, 'hay errores y faltan cosas fundamentales', '2026-11-10');


INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(1, 4, 5, NULL, 'hay muchos errores', '2026-12-11', 'PENDIENTE'), 
(2, 1, 3, 1, 'hay informaciones erroneas', '2026-12-05', 'ACEPTADA');



-- población que no se execute porque no respetca CONSTRAINTS y TRIGGERS 

-- compruebación del funcionamiento del trigger 01
INSERT INTO Resenas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES
(5, 1, 2, 5, 'buenos apuntes', '2026-12-06'),
(6, 2, 5, 3, 'apuntes super', '2026-12-11');  

-- comprobación del funcionamiento del trigger 02
INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES 
(3, 1, 2, NULL, 'apuntes con errores', '2026-10-19', 'PENDIENTE');  

-- comprobación del funcionamiento del trigger 03
INSERT INTO Cuentas (cuentaId, email, nombre, contraseña) VALUES
(6, 'cris@mail.com', 'Cris', '1239'),
(7, 'vivi@mail.com', 'Vivi', '1235'),
(8, 'tom@mail.com', 'Tom', '1236'), 
(9, 'cristina@mail.com', 'Cristina', '1237'),
(10, 'sofia@mail.com', 'Sofia', '1238');

INSERT INTO Usuarios (cuentaId) VALUES
(6), 
(7), 
(8),
(9), 
(10); 

INSERT INTO Descargas (descargaId, descargadorId, apunteId, fecha) VALUES
(7, 6, 1, '2026-12-06'), 
(8, 7, 1, '2026-12-10'),
(9, 8, 1, '2026-12-08'), 
(10, 9, 1, '2026-12-05'), 
(11, 10, 1, '2026-12-07'); 

INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(3, 1, 6, 1, 'hay muchos errores', '2026-12-11', 'ACEPTADA'), 
(4, 1, 7, 1, 'hay informaciones erroneas', '2026-12-11', 'ACEPTADA'),
(5, 1, 8, 1, 'faltan cosas esenciales', '2026-12-08', 'ACEPTADA'), 
(6, 1, 9, 1, 'incorrectos', '2026-12-06', 'ACEPTADA'), 
(7, 1, 10, 1, 'incoherencias', '2026-12-08', 'ACEPTADA'); 


INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES 
(5, 4, 2, 'Busqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-13', 'tema1.pdf', '2026/27', 'TEORÍA');  

-- comprobación del funcionamiento del trigger 04
DELETE FROM Apuntes
WHERE apunteId = 1; 

-- comprobación del funcionamiento del trigger 05
INSERT INTO Usuarios (cuentaId) VALUES 
(4); 

-- comprobación del funcionamiento del trigger 06
INSERT INTO Administradores (cuentaId) VALUES 
(6);



-- Comprobación del funcionamiento del CONSTRAINT de Tabla Cursos 
INSERT INTO Cursos (cursoId, nombre) VALUES 
(4, '4'); 

-- Comprobación del funcionamiento del CONSTRAINT de Tabla Asignaturas 
INSERT INTO Asignaturas (asignaturaId, cursoId, código, nombre, créditos) VALUES
(4, 4, '2050030', 'Criptografia', 0); 

-- Comporbación del funcionamiento del PRIMERO CONSTRAINT de Tabla Apuntes
INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES 
(5, 4, 3, 'Busqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-13', 'tema1.pdf', '2026/27', 'TEORÍA');  
 
-- Comporbación del funcionamiento del SEGUNDO CONSTRAINT de Tabla Apuntes
INSERT INTO Apuntes (apunteId, asignaturaId, autorId, título, descripción, fechaSubida, archivo, añoAcadémico, tipo) VALUES 
(5, 4, 3, 'Busqueda Informada', 'Apuntes de Teoría del tema 1', '2026-12-13', 'tema1.pdf', '2026/27', 'PRUEBAS');  
 
-- Comprobación del funcionamiento del CONSTRAINT de Tabla Reseñas
INSERT INTO Resenas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES
(5, 1, 3, 0, 'buenos apuntes', '2026-12-06');

-- Comprobación del funcionamiento del PRIMERO CONSTRAINT Tabla Denuncias
INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(8, 4, 2, 1, 'hay muchos errores', '2026-12-11', 'NULL');

-- Comprobación del funcionamiento del  SEGUNDO CONSTRAINT de Tabla Denuncias
INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(8, 4, 2, 1, 'hay muchos errores', '2026-12-11', 'PENDIENTE');
INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(8, 4, 2, NULL, 'hay muchos errores', '2026-12-11', 'ACEPTADA');






