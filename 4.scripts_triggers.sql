-- Trigger 01: Para hacer una reseña el usuario tiene que haber descargado el apunte y no ser su autor (RN-01)
DELIMITER //
CREATE OR REPLACE TRIGGER reseña_legitima 
BEFORE INSERT ON Reseñas 
FOR EACH ROW 
BEGIN 
     DECLARE autor INT; 
     SELECT autorId INTO autor
     FROM Apuntes
     WHERE apunteId = NEW.apunteId;
     IF f_usuario_ha_descargado(NEW.usuarioId, NEW.apunteId)=0 OR NEW.usuarioId=autor THEN 
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'un usuario no puede reseñar apuntes que no ha descardago o de que es autor';
     END IF; 
END // 
DELIMITER; 

-- Trigger 02: Un usuario solo puede denunciar apuntes no suyos (RN-03)
DELIMITER // 
CREATE OR REPLACE TRIGGER reseña_unica
BEFORE INSERT ON Denuncias
FOR EACH ROW 
BEGIN
     DECLARE autor INT; 
     SELECT autorId INTO autor
     FROM Apuntes
     WHERE apunteId = NEW.apunteId; 
     IF autor=NEW.usuarioId THEN 
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Un usuario no puede denunciar sus apuntes'; 
     END IF; 
END // 
DELIMITER;

-- Trigger 03: Un usuario con mas de 5 denuncias no puede subir apuntes (RN-06)
DELIMITER // 
CREATE OR REPLACE TRIGGER usuario_con_denuncias
BEFORE INSERT ON Apuntes
FOR EACH ROW 
BEGIN 
     IF f_num_denuncias_aceptadas(NEW.autorId)>5 THEN
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Un usuario con mas de 5 denuncias no puede subir apuntes'; 
     END IF; 
END //
DELIMITER; 

-- Trigger 04: Los apuntes con denuncias aceptadas no pueden ser borrados
DELIMITER // 
CREATE OR REPLACE TRIGGER borrado_apunte_con_denuncias
BEFORE DELETE ON Apuntes
FOR EACH ROW 
BEGIN 
     DECLARE num_denuncias_apunte INT; 
     SELECT COUNT(*) INTO num_denuncias_apunte
     FROM Denuncias
     WHERE Denuncias.apunteId = OLD.apunteId;
     IF num_denuncias_apunte > 0 THEN
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Un apunte con denuncias no puede ser borrado'; 
     END IF; 
END //
DELIMITER;

-- Trigger 05: un usuario no puede tener una cuenta que ya esta en administradores
DELIMITER // 
CREATE OR REPLACE TRIGGER cuenta_usuario
BEFORE INSERT ON Usuarios
FOR EACH ROW 
BEGIN 
     DECLARE es_cuenta_de_administrador INT; 
     SELECT COUNT(*) INTO es_cuenta_de_administrador
     FROM Administradores
     WHERE cuentaid = NEW.cuentaId;
     IF es_cuenta_de_administrador>0 THEN
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Una cuenta de un administrador no puede ser tambien de un usuario'; 
     END IF; 
END //
DELIMITER;

-- Trigger 06: un administrador no puede tener una cuenta que ya está en usuarios
DELIMITER // 
CREATE OR REPLACE TRIGGER cuenta_administrador
BEFORE INSERT ON Administradores
FOR EACH ROW 
BEGIN 
     DECLARE es_cuenta_de_usuario INT; 
     SELECT COUNT(*) INTO es_cuenta_de_usuario
     FROM Usuarios
     WHERE cuentaid = NEW.cuentaId;
     IF es_cuenta_de_usuario>0 THEN
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Una cuenta de un usuario no puede ser tambien de un administrador'; 
     END IF; 
END //
DELIMITER;

-- Trigger 07: un apunte oculto no puede ser descargado (RN-o4)
DELIMITER // 
CREATE OR REPLACE TRIGGER descarga_apunte_oculto
BEFORE INSERT ON Descargas
FOR EACH ROW 
BEGIN 
     IF f_apunte_oculto(NEW.apunteid) THEN
     SIGNAL SQLSTATE '45000'
     SET MESSAGE_TEXT = 'Un apunte oculto no puede ser descargado'; 
     END IF; 
END //
DELIMITER;


