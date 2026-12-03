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
