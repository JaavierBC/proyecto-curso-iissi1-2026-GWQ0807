-- Consulta01: listado de asignaturas por curso (RF-01)
-- En este caso se pone el ejemplo de que el curso elegido es 'SEGUNDO'
SELECT a.asignaturaId, a.código, a.nombre, a.créditos
FROM Asignaturas a
    JOIN Cursos c ON a.cursoId = c.cursoId
WHERE c.nombre = 'SEGUNDO'
ORDER BY a.nombre;

-- Consulta02: listado de apuntes de una asignatura filtrados por tipo (RF-02)
-- En este caso se pone el ejemplo de que la asignatura elegida es la que tiene id 1 y el tipo es 'TEORÍA'
SELECT ap.apunteId, ap.título, ap.descripción, ap.tipo, ap.añoAcadémico, ap.fechaSubida, c.nombre AS autor
FROM Apuntes ap
    LEFT JOIN Cuentas c ON ap.autorId = c.cuentaId
WHERE ap.asignaturaId = 1 AND ap.tipo = 'TEORÍA'
    AND NOT f_apunte_oculto(ap.apunteId)
ORDER BY ap.fechaSubida DESC;

-- Consulta03: búsqueda de apuntes por palabra clave (RF-03)
-- En este caso se pone el ejemplo de que la palabra introducida es 'SQL'
SELECT ap.apunteId, ap.título, ap.descripción, ap.tipo, ap.añoAcadémico, ap.fechaSubida, c.nombre AS autor, a.nombre AS asignatura
FROM Apuntes ap
    JOIN Asignaturas a ON ap.asignaturaId = a.asignaturaId
    LEFT JOIN Cuentas c ON ap.autorId = c.cuentaId
WHERE (ap.título LIKE '%SQL%' OR ap.descripción LIKE '%SQL%' OR c.nombre LIKE '%SQL%')
    AND NOT f_apunte_oculto(ap.apunteId)
ORDER BY ap.fechaSubida DESC;

-- Consulta04: listado de apuntes de una asignatura, ordenados por valoración media (RF-04)
-- En este caso se pone el ejemplo de que la asignatura elegida es la que tiene id 1
-- Los apuntes sin reseñas tienen valoración NULL y salen al final del todo
SELECT ap.apunteId, ap.título, ap.descripción, ap.tipo, ap.añoAcadémico, ap.fechaSubida, c.nombre AS autor, f_valoracion_media(ap.apunteId) AS valoraciónMedia
FROM Apuntes ap
    LEFT JOIN Cuentas c ON ap.autorId = c.cuentaId
WHERE ap.asignaturaId = 1
    AND NOT f_apunte_oculto(ap.apunteId)
ORDER BY valoraciónMedia DESC;

-- Consulta05a: valoración media de un apunte (RF-05)
-- En este caso se pone el ejemplo de que el apunte elegido es el que tiene id 1
SELECT f_valoracion_media(1) AS valoraciónMedia;

-- Consulta05b: reseñas de un apunte (RF-05)
-- En este caso se pone el ejemplo de que el apunte elegido es el que tiene id 1
SELECT c.nombre AS autor, r.puntuación, r.comentario, r.fecha
FROM Reseñas r
    JOIN Cuentas c ON r.usuarioId = c.cuentaId
WHERE r.apunteId = 1
ORDER BY r.fecha DESC;

-- Consulta06: apuntes subidos por un usuario (RF-06)
-- En este caso se pone el ejemplo de que el usuario elegido es el que tiene id 1
SELECT ap.apunteId, ap.título, ap.descripción, ap.tipo, ap.añoAcadémico, ap.fechaSubida, a.nombre AS asignatura
FROM Apuntes ap
    JOIN Asignaturas a ON ap.asignaturaId = a.asignaturaId
WHERE ap.autorId = 1
    AND NOT f_apunte_oculto(ap.apunteId)
ORDER BY ap.fechaSubida DESC;

-- Consulta07: historial de apuntes descargados (RF-07)
-- En este caso se pone el ejemplo de que el usuario elegido es el que tiene id 1
SELECT ap.apunteId, ap.título, ap.tipo, a.nombre AS asignatura, d.fecha AS fechaDescarga
FROM Descargas d
    JOIN Apuntes ap ON d.apunteId = ap.apunteId
    JOIN Asignaturas a ON ap.asignaturaId = a.asignaturaId
WHERE d.descargadorId = 1
ORDER BY d.fecha DESC;

-- Consulta08: número de denuncias aceptadas de un usuario (RF-08)
-- En este caso se pone el ejemplo de que el usuario elegido es el que tiene id 1
SELECT nombre, f_num_denuncias_aceptadas(cuentaId) AS denunciasAceptadas
FROM Cuentas
WHERE cuentaId = 1;

-- Consulta09: denuncias pendientes de revisar junto con el apunte denunciado (RF-09)
-- En este caso hemos decidido incluir el archivo ya que el moderador necesita revisarlo para poder valorar si acepta la denuncia o no
SELECT d.denunciaId, d.fecha, d.motivo, c.nombre AS denunciante, ap.apunteId, ap.título, ap.tipo, ap.archivo
FROM Denuncias d
    JOIN Apuntes ap ON d.apunteId = ap.apunteId
    JOIN Cuentas c ON d.usuarioId = c.cuentaId
WHERE d.estado = 'PENDIENTE'
ORDER BY d.fecha;

-- Consulta10: número de apuntes de cada asignatura desglosado por tipo (RF-10)
-- Contamos también los apuntes ocultos
SELECT a.código, a.nombre, ap.tipo, COUNT(ap.apunteId) AS numApuntes
FROM Asignaturas a
    LEFT JOIN Apuntes ap ON a.asignaturaId = ap.asignaturaId
GROUP BY a.asignaturaId, a.código, a.nombre, ap.tipo
ORDER BY a.nombre, ap.tipo;

-- Consulta11: listado de moderadores con su fecha de nombramiento y el número de denuncias que ha revisado cada uno (RF-11)
-- moderadorId solo es distinto de NULL en las denuncias que ya han sido revisadas
SELECT c.nombre, m.fechaNombramiento, COUNT(d.denunciaId) AS denunciasRevisadas
FROM Moderadores m
    JOIN Cuentas c ON m.cuentaId = c.cuentaId
    LEFT JOIN Denuncias d ON d.moderadorId = m.cuentaId
GROUP BY m.cuentaId, c.nombre, m.fechaNombramiento
ORDER BY denunciasRevisadas DESC;
