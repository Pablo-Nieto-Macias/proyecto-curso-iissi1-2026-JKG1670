-- =====================================================
-- FUNCIONES Y PROCEDIMIENTOS - BLOB S.A.
-- =====================================================

DROP FUNCTION IF EXISTS vehiculos_disponibles_punto_venta;
DROP FUNCTION IF EXISTS numero_reparaciones_taller;
DROP PROCEDURE IF EXISTS reponer_stock_recambio;
DROP PROCEDURE IF EXISTS registrar_resena;

DELIMITER //

-- =====================================================
-- FUNCIÓN 1: vehiculos_disponibles_punto_venta
-- Devuelve el número de vehículos disponibles en un punto de venta.
-- =====================================================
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

-- =====================================================
-- FUNCIÓN 2: numero_reparaciones_taller
-- Devuelve cuántas reparaciones tiene registradas un taller.
-- =====================================================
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

-- =====================================================
-- PROCEDIMIENTO 1: reponer_stock_recambio
-- Suma nuevas unidades al stock de un recambio concreto.
-- =====================================================
CREATE PROCEDURE reponer_stock_recambio(
    IN p_recambioId INT,
    IN p_unidades INT
)
BEGIN
    UPDATE Recambios
    SET stock = stock + p_unidades
    WHERE id = p_recambioId;
END //

-- =====================================================
-- PROCEDIMIENTO 2: registrar_resena
-- Inserta una nueva reseña con la fecha actual.
-- =====================================================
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

DELIMITER ;
