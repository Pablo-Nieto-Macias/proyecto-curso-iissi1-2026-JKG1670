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

-- =====================================================
-- PRUEBAS (con los datos de 5.script_poblado_tablas.sql)
-- =====================================================

-- Función 1: devuelve 2 (Ibiza y MT-07 en el punto de venta 1)
-- SELECT vehiculos_disponibles_punto_venta(1) AS disponibles;

-- Función 2: devuelve 2 (reparaciones 5 y 6 en el taller 4)
-- SELECT numero_reparaciones_taller(4) AS total_reparaciones;

-- Procedimiento 1: sube el stock del recambio 5 de 3 a 10 unidades
-- CALL reponer_stock_recambio(5, 7);
-- SELECT id, nombre, stock FROM Recambios WHERE id = 5;

-- Procedimiento 2: añade una reseña de Marta (cliente 3) sobre la compra del Model 3 (servicio 3)
-- CALL registrar_resena(3, 3, 5, 'Compra rapida y sin problemas');
-- SELECT * FROM Resenas;
