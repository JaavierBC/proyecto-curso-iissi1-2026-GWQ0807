--Funcion01 (Cuenta las denuncias del autor)
DELIMITER //
CREATE OR REPLACE FUNCTION
	funcion01(autorid INT) RETURNS INT
BEGIN
	RETURN (
   	SELECT COUNT(*)
      FROM Denuncias D JOIN Apuntes A JOIN Usuarios U
      ON (D.apunteId = A.apunteId AND A.autorId = U.cuentaId)
      WHERE U.cuentaId = autorid
   );
END //
DELIMITER ;


--Funcion02 (Indica si existe o no la descarga)
DELIMITER //
CREATE OR REPLACE FUNCTION
	funcion02(descargadorid INT, apunteid INT) RETURNS BOOLEAN
BEGIN 
	DECLARE resd INT;
	SELECT COUNT(*) INTO resd
   FROM Descargas
   WHERE descargadorId = descargadorid AND apunteId = apunteid;
   RETURN (resd != 0);
END //
DELIMITER ;


--Funcion03 (Indica si el apunte tiene 10 o mas denuncias pendientes)
DELIMITER //
CREATE OR REPLACE FUNCTION
	funcion03(apunteid INT) RETURNS BOOLEAN
BEGIN 
	DECLARE resd INT;
	SELECT COUNT(*) INTO resd
   FROM Denuncias d JOIN Apuntes a
   ON (d.apunteId = a.apunteId)
   WHERE a.apunteId = apunteid;
   RETURN (resd >= 10);
END //
DELIMITER ;


--Funcion04 (Calcula la valoracion media de un apunte)
DELIMITER //
CREATE OR REPLACE FUNCTION
	funcion04(apunteid INT) RETURNS DOUBLE
BEGIN
	RETURN (
   	SELECT AVG(puntuación)
      FROM Reseñas r JOIN Apuntes a
      ON (r.apunteId = a.apunteId)
      WHERE a.apunteId = apunteid
   );
END //
DELIMITER ;

--Funcion05 (Cuenta las descargas del apunte)
DELIMITER //
CREATE OR REPLACE FUNCTION
	funcion05(apunteid INT) RETURNS INT
BEGIN
	RETURN (
   	SELECT COUNT(*)
      FROM Descargas D JOIN Apuntes A
      ON (D.apunteId = A.apunteId)
      WHERE A.apunteId = apunteid
   );
END //
DELIMITER ;

--Procedimiento01 (Borra el apunte si el que lo pide es el autor/moderador)
DELIMITER //
CREATE OR REPLACE PROCEDURE
	procedimiento01(apunteid INT, cuentaid INT)
BEGIN
	DECLARE autorid INT;
   DECLARE resd INT;
   SELECT autorid INTO autorid
   FROM Apuntes a
   WHERE a.apunteId = apunteid;
   SELECT COUNT(*) INTO resd
   FROM Moderadores m
   WHERE m.cuentaId = cuentaid;
   IF (autorid = cuentaid OR resd > 0) THEN
   	DELETE FROM Apuntes WHERE apunteId = apunteid;
   END IF;
END //
DELIMITER ;

--Procedimiento02 (Cambia el estado de la denuncia y anota el moderador que la reviso)
DELIMITER //
CREATE OR REPLACE PROCEDURE
	procedimiento02(denunciaid INT, moderadorid INT, Resolucion BOOLEAN)
BEGIN
	DECLARE resd INT;
	SELECT COUNT(*) INTO resd
   FROM Moderadores m
   WHERE m.cuentaId = moderadorid;
   IF (resd = 0) THEN
   	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
      'Una denuncia debe ser revisada por un moderador existente';
   ELSEIF (Resolucion) THEN
   	UPDATE Denuncias d SET estado = 'ACEPTADA', d.moderadorId = moderadorid WHERE d.denunciaId = denunciaID;
   ELSE
   	UPDATE Denuncias d SET estado = 'RECHAZADA', d.moderadorId = moderadorid WHERE d.denunciaId = denunciaID;
   END IF;
   
END //
DELIMITER ;
