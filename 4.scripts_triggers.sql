-- Trigger01: para hacer una reseña el usuario tiene que haber descargado el apunte y no ser su autor (RN-01)
DELIMITER //
CREATE OR REPLACE TRIGGER reseña_legítima
BEFORE INSERT ON Reseñas
FOR EACH ROW
BEGIN
    DECLARE autor INT;
    SELECT autorId INTO autor
    FROM Apuntes
    WHERE apunteId = NEW.apunteId;
    IF f_usuario_ha_descargado(NEW.usuarioId, NEW.apunteId)=0 OR NEW.usuarioId=autor THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un usuario no puede reseñar apuntes que no ha descargado o de los que es autor';
    END IF;
END //
DELIMITER ;

-- Trigger02: un usuario solo puede denunciar apuntes no suyos (RN-03)
DELIMITER //
CREATE OR REPLACE TRIGGER denuncia_no_propia
BEFORE INSERT ON Denuncias
FOR EACH ROW
BEGIN
    DECLARE autor INT;
    SELECT autorId INTO autor
    FROM Apuntes
    WHERE apunteId = NEW.apunteId;
    IF autor=NEW.usuarioId THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un usuario no puede denunciar sus propios apuntes';
    END IF;
END //
DELIMITER ;

-- Trigger03: un usuario con más de 5 denuncias aceptadas no puede subir apuntes (RN-06)
DELIMITER //
CREATE OR REPLACE TRIGGER usuario_con_denuncias
BEFORE INSERT ON Apuntes
FOR EACH ROW
BEGIN
    IF f_num_denuncias_aceptadas(NEW.autorId)>5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un usuario con más de 5 denuncias aceptadas no puede subir apuntes';
    END IF;
END //
DELIMITER ;

-- Trigger04: los apuntes con denuncias aceptadas no pueden ser borrados (RN-05)
DELIMITER //
CREATE OR REPLACE TRIGGER borrado_apunte_con_denuncias
BEFORE DELETE ON Apuntes
FOR EACH ROW
BEGIN
    DECLARE num_denuncias_aceptadas INT;
    SELECT COUNT(*) INTO num_denuncias_aceptadas
    FROM Denuncias
    WHERE apunteId = OLD.apunteId AND estado = 'ACEPTADA';
    IF num_denuncias_aceptadas > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un apunte con denuncias aceptadas no puede ser borrado';
    END IF;
END //
DELIMITER ;

-- Trigger05: una cuenta que ya está en administradores no puede ser también de un usuario
DELIMITER //
CREATE OR REPLACE TRIGGER cuenta_usuario
BEFORE INSERT ON Usuarios
FOR EACH ROW
BEGIN
    DECLARE es_cuenta_de_administrador INT;
    SELECT COUNT(*) INTO es_cuenta_de_administrador
    FROM Administradores
    WHERE cuentaId = NEW.cuentaId;
    IF es_cuenta_de_administrador>0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Una cuenta de un administrador no puede ser también de un usuario';
    END IF;
END //
DELIMITER ;

-- Trigger06: una cuenta que ya está en usuarios no puede ser también de un administrador
DELIMITER //
CREATE OR REPLACE TRIGGER cuenta_administrador
BEFORE INSERT ON Administradores
FOR EACH ROW
BEGIN
    DECLARE es_cuenta_de_usuario INT;
    SELECT COUNT(*) INTO es_cuenta_de_usuario
    FROM Usuarios
    WHERE cuentaId = NEW.cuentaId;
    IF es_cuenta_de_usuario>0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Una cuenta de un usuario no puede ser también de un administrador';
    END IF;
END //
DELIMITER ;

-- Trigger07: un apunte oculto no puede ser descargado (RN-04)
DELIMITER //
CREATE OR REPLACE TRIGGER descarga_apunte_oculto
BEFORE INSERT ON Descargas
FOR EACH ROW
BEGIN
    IF f_apunte_oculto(NEW.apunteId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Un apunte oculto no puede ser descargado';
    END IF;
END //
DELIMITER ;
