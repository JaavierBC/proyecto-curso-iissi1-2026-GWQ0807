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


INSERT INTO Resenas (reseñaId, apunteId, usuarioId, puntuación, comentario, fecha) VALUES
(1, 1, 5, 5, 'apuntes muy claros y bien organizados', '2026-12-06'), 
(2, 4, 2, 3, 'apuntes bastantes buenos hechos pero faltan algunas cosas', '2026-12-11'),  
(3, 3, 3, 4, NULL, '2026-12-11'),
(4, 4, 5, 1, 'hay errores y faltan cosas fundamentales', '2026-11-10');


INSERT INTO Denuncias (denunciaId, apunteId, usuarioId, moderadorId, motivo, fecha, estado) VALUES
(1, 4, 5, NULL, 'hay muchos errores', '2026-12-11', 'PENDIENTE'), 
(2, 1, 3, 1, 'hay informaciones erroneas', '2026-12-05', 'ACEPTADA');



-- población que no se execute porque no respetca CONSTRAINTS y TRIGGERS 

