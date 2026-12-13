-- RN-1, RN-3 y RN-4 no necesitan trigger:
--   RN-1: matricula UNIQUE en Vehiculos
--   RN-3: FK compuesta de Reparaciones hacia Mecanicos
--   RN-4: email UNIQUE en Usuarios
-- Con trigger: RN-2, RN-5, RN-6 y RN-7

DROP TRIGGER IF EXISTS RN2_reparacion_vehiculo_con_cliente;
DROP TRIGGER IF EXISTS RN5_comerciales_insert;
DROP TRIGGER IF EXISTS RN5_comerciales_update;
DROP TRIGGER IF EXISTS RN5_gestores_insert;
DROP TRIGGER IF EXISTS RN5_gestores_update;
DROP TRIGGER IF EXISTS RN5_mecanicos_insert;
DROP TRIGGER IF EXISTS RN5_mecanicos_update;
DROP TRIGGER IF EXISTS RN6_venta_vehiculo_vendido;
DROP TRIGGER IF EXISTS RN7_reparacion_dia_cliente_insert;
DROP TRIGGER IF EXISTS RN7_reparacion_dia_cliente_update;
DROP PROCEDURE IF EXISTS comprobar_un_establecimiento_por_empleado;
DROP PROCEDURE IF EXISTS comprobar_una_reparacion_por_dia;

DELIMITER //

-- RN-2: solo se puede abrir una reparacion sobre un vehiculo que tenga cliente
CREATE TRIGGER RN2_reparacion_vehiculo_con_cliente
BEFORE INSERT ON Reparaciones
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1
               FROM Servicios s
               JOIN Vehiculos v ON v.id = s.vehiculoId
               WHERE s.id = NEW.id AND v.clienteId IS NULL) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-2: no se puede abrir una reparacion sobre un vehiculo sin cliente asociado';
    END IF;
END //

-- RN-5: un empleado solo puede trabajar en un establecimiento.
-- Se comprueban los otros dos roles (el de la propia tabla se salta con p_origen)
CREATE PROCEDURE comprobar_un_establecimiento_por_empleado(
    IN p_empleadoId INT,
    IN p_establecimientoId INT,
    IN p_origen VARCHAR(15))
BEGIN
    IF (p_origen <> 'Comerciales' AND EXISTS (
            SELECT 1 FROM Comerciales WHERE id = p_empleadoId AND puntoVentaId <> p_establecimientoId))
       OR (p_origen <> 'Gestores' AND EXISTS (
            SELECT 1 FROM Gestores WHERE id = p_empleadoId AND gestoriaId <> p_establecimientoId))
       OR (p_origen <> 'Mecanicos' AND EXISTS (
            SELECT 1 FROM Mecanicos WHERE id = p_empleadoId AND tallerId <> p_establecimientoId)) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-5: un empleado solo puede trabajar en un establecimiento (todos sus roles deben ser del mismo)';
    END IF;
END //

CREATE TRIGGER RN5_comerciales_insert
BEFORE INSERT ON Comerciales
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.puntoVentaId, 'Comerciales');
END //

CREATE TRIGGER RN5_comerciales_update
BEFORE UPDATE ON Comerciales
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.puntoVentaId, 'Comerciales');
END //

CREATE TRIGGER RN5_gestores_insert
BEFORE INSERT ON Gestores
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.gestoriaId, 'Gestores');
END //

CREATE TRIGGER RN5_gestores_update
BEFORE UPDATE ON Gestores
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.gestoriaId, 'Gestores');
END //

CREATE TRIGGER RN5_mecanicos_insert
BEFORE INSERT ON Mecanicos
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.tallerId, 'Mecanicos');
END //

CREATE TRIGGER RN5_mecanicos_update
BEFORE UPDATE ON Mecanicos
FOR EACH ROW
BEGIN
    CALL comprobar_un_establecimiento_por_empleado(NEW.id, NEW.tallerId, 'Mecanicos');
END //

-- RN-6: al registrar una venta con comprador, el vehiculo pasa a Vendido.
-- Si vende el cliente (compradorId NULL) no cambia el estado
CREATE TRIGGER RN6_venta_vehiculo_vendido
AFTER INSERT ON Ventas
FOR EACH ROW
BEGIN
    IF NEW.compradorId IS NOT NULL THEN
        UPDATE Vehiculos v
        JOIN Servicios s ON s.vehiculoId = v.id
        SET v.estado = 'Vendido'
        WHERE s.id = NEW.id;
    END IF;
END //

-- RN-7: un cliente no puede tener mas de una reparacion agendada el mismo dia.
-- El cliente es el dueño del vehiculo y las canceladas no cuentan
CREATE PROCEDURE comprobar_una_reparacion_por_dia(
    IN p_reparacionId INT,
    IN p_fechaCita DATE,
    IN p_estado VARCHAR(15))
BEGIN
    DECLARE v_clienteId INT;

    IF p_estado <> 'Cancelada' THEN
        SELECT v.clienteId INTO v_clienteId
        FROM Servicios s
        JOIN Vehiculos v ON v.id = s.vehiculoId
        WHERE s.id = p_reparacionId;

        IF v_clienteId IS NOT NULL AND EXISTS (
                SELECT 1
                FROM Reparaciones r
                JOIN Servicios s2 ON s2.id = r.id
                JOIN Vehiculos v2 ON v2.id = s2.vehiculoId
                WHERE v2.clienteId = v_clienteId
                  AND r.fechaCita = p_fechaCita
                  AND r.estado <> 'Cancelada'
                  AND r.id <> p_reparacionId) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'RN-7: el cliente ya tiene una reparacion agendada ese dia';
        END IF;
    END IF;
END //

CREATE TRIGGER RN7_reparacion_dia_cliente_insert
BEFORE INSERT ON Reparaciones
FOR EACH ROW
BEGIN
    CALL comprobar_una_reparacion_por_dia(NEW.id, NEW.fechaCita, NEW.estado);
END //

CREATE TRIGGER RN7_reparacion_dia_cliente_update
BEFORE UPDATE ON Reparaciones
FOR EACH ROW
BEGIN
    CALL comprobar_una_reparacion_por_dia(NEW.id, NEW.fechaCita, NEW.estado);
END //

DELIMITER ;
