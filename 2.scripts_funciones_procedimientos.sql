-- Función01: número de denuncias aceptadas sobre los apuntes de un autor (RN-06)
DELIMITER //
CREATE OR REPLACE FUNCTION f_num_denuncias_aceptadas (pAutorId INT) RETURNS INT
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM Denuncias D JOIN Apuntes A ON D.apunteId = A.apunteId
        WHERE A.autorId = pAutorId AND D.estado = 'ACEPTADA'
    );
END //
DELIMITER ;

-- Función02: indica si un usuario ha descargado un apunte (RN-01)
DELIMITER //
CREATE OR REPLACE FUNCTION f_usuario_ha_descargado (pDescargadorId INT, pApunteId INT) RETURNS BOOLEAN
BEGIN
    RETURN EXISTS (
        SELECT 1
        FROM Descargas
        WHERE descargadorId = pDescargadorId AND apunteId = pApunteId
    );
END //
DELIMITER ;

-- Función03: indica si un apunte está oculto (RN-04)
DELIMITER //
CREATE OR REPLACE FUNCTION f_apunte_oculto (pApunteId INT) RETURNS BOOLEAN
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM Denuncias
        WHERE apunteId = pApunteId AND estado = 'PENDIENTE'
    ) >= 10;
END //
DELIMITER ;

-- Función04: valoración media de un apunte (RF-04 y RF-05)
DELIMITER //
CREATE OR REPLACE FUNCTION f_valoracion_media (pApunteId INT) RETURNS DOUBLE
BEGIN
    RETURN (
        SELECT AVG(puntuación)
        FROM Reseñas
        WHERE apunteId = pApunteId
    );
END //
DELIMITER ;

-- Función05: número de descargas de un apunte (RF-04)
DELIMITER //
CREATE OR REPLACE FUNCTION f_num_descargas (pApunteId INT) RETURNS INT
BEGIN
    RETURN (
        SELECT COUNT(*)
        FROM Descargas
        WHERE apunteId = pApunteId
    );
END //
DELIMITER ;

-- Procedimiento01: elimina un apunte si lo pide su autor o un moderador (RN-05)
DELIMITER //
CREATE OR REPLACE PROCEDURE p_eliminar_apunte (pApunteId INT, pCuentaId INT)
BEGIN
    DECLARE vAutorId INT;
    DECLARE vEsModerador INT;

    IF NOT EXISTS (SELECT 1 FROM Apuntes WHERE apunteId = pApunteId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El apunte no existe';
    END IF;

    SELECT autorId INTO vAutorId
    FROM Apuntes
    WHERE apunteId = pApunteId;

    SELECT COUNT(*) INTO vEsModerador
    FROM Moderadores
    WHERE cuentaId = pCuentaId;

    IF vAutorId = pCuentaId OR vEsModerador > 0 THEN
        DELETE FROM Apuntes WHERE apunteId = pApunteId;
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Solo el autor o un moderador pueden eliminar un apunte';
    END IF;
END //
DELIMITER ;

-- Procedimiento 02: acepta o rechaza una denuncia pendiente y guarda el moderador (RG-03)
DELIMITER //
CREATE OR REPLACE PROCEDURE p_revisar_denuncia (pDenunciaId INT, pModeradorId INT, pAceptada BOOLEAN)
BEGIN
    DECLARE vEstado VARCHAR(20);

    SELECT estado INTO vEstado
    FROM Denuncias
    WHERE denunciaId = pDenunciaId;

    IF vEstado IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La denuncia no existe';
    ELSEIF vEstado != 'PENDIENTE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La denuncia ya ha sido revisada';
    ELSEIF NOT EXISTS (SELECT 1 FROM Moderadores WHERE cuentaId = pModeradorId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Una denuncia debe ser revisada por un moderador existente';
    ELSE
        UPDATE Denuncias
        SET estado = IF(pAceptada, 'ACEPTADA', 'RECHAZADA'), moderadorId = pModeradorId
        WHERE denunciaId = pDenunciaId;
    END IF;
END //
DELIMITER ;
