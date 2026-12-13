DROP PROCEDURE IF EXISTS registrar_reparacion_con_recambio;
DROP FUNCTION IF EXISTS vehiculos_disponibles_punto_venta;
DROP FUNCTION IF EXISTS numero_reparaciones_taller;
DROP PROCEDURE IF EXISTS reponer_stock_recambio;
DROP PROCEDURE IF EXISTS registrar_resena;

DELIMITER //

-- vehiculos disponibles en un punto de venta
CREATE FUNCTION vehiculos_disponibles_punto_venta(p_puntoVentaId INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;

    SELECT COUNT(*) INTO v_total
    FROM Vehiculos
    WHERE puntoVentaId = p_puntoVentaId
      AND estado = 'Disponible';

    RETURN v_total;
END //

-- reparaciones registradas en un taller
CREATE FUNCTION numero_reparaciones_taller(p_tallerId INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;

    SELECT COUNT(*) INTO v_total
    FROM Reparaciones
    WHERE tallerId = p_tallerId;

    RETURN v_total;
END //

-- suma unidades al stock de un recambio
CREATE PROCEDURE reponer_stock_recambio(
    IN p_recambioId INT,
    IN p_unidades INT
)
BEGIN
    UPDATE Recambios
    SET stock = stock + p_unidades
    WHERE id = p_recambioId;
END //

-- inserta una resena con la fecha de hoy
CREATE PROCEDURE registrar_resena(
    IN p_clienteId INT,
    IN p_servicioId INT,
    IN p_puntuacion INT,
    IN p_comentario TEXT
)
BEGIN
    INSERT INTO Resenas (clienteId, servicioId, puntuacion, comentario, fechaPublicacion)
    VALUES (p_clienteId, p_servicioId, p_puntuacion, p_comentario, CURDATE());
END //

-- registra una reparacion de forma atomica: servicio, reparacion, uso de recambio y descuento de stock
CREATE PROCEDURE registrar_reparacion_con_recambio(
    IN p_vehiculoId INT,
    IN p_mecanicoId INT,
    IN p_descripcion TEXT,
    IN p_precio DECIMAL(10, 2),
    IN p_duracion INT,
    IN p_fechaCita DATE,
    IN p_recambioId INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_tallerId INT DEFAULT NULL;
    DECLARE v_especialidad VARCHAR(30) DEFAULT NULL;
    DECLARE v_stock INT DEFAULT NULL;
    DECLARE v_reparacionId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- el taller y el tipo de reparacion se toman del mecanico (RN-3)
    SELECT tallerId, especialidad INTO v_tallerId, v_especialidad
    FROM Mecanicos
    WHERE id = p_mecanicoId;

    IF v_tallerId IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El mecanico indicado no existe';
    END IF;

    -- 1) se crea el servicio y la reparacion (aqui se ejecutan los triggers RN-2 y RN-7)
    INSERT INTO Servicios (fecha, vehiculoId)
    VALUES (CURDATE(), p_vehiculoId);

    SET v_reparacionId = LAST_INSERT_ID();

    INSERT INTO Reparaciones (id, descripcion, precio, duracion, fechaCita, estado,
                              tipoReparacion, tallerId, mecanicoId)
    VALUES (v_reparacionId, p_descripcion, p_precio, p_duracion, p_fechaCita, 'Pendiente',
            v_especialidad, v_tallerId, p_mecanicoId);

    -- 2) si se usa un recambio, se registra su uso y se descuenta del stock
    IF p_recambioId IS NOT NULL THEN
        SELECT stock INTO v_stock
        FROM Recambios
        WHERE id = p_recambioId
        FOR UPDATE;

        IF v_stock IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'El recambio indicado no existe';
        END IF;

        IF v_stock < p_cantidad THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Stock insuficiente del recambio';
        END IF;

        INSERT INTO UsosRecambios (reparacionId, recambioId, cantidad)
        VALUES (v_reparacionId, p_recambioId, p_cantidad);

        UPDATE Recambios
        SET stock = stock - p_cantidad
        WHERE id = p_recambioId;
    END IF;

    COMMIT;

    SELECT v_reparacionId AS reparacion_id;
END //
DELIMITER ;
