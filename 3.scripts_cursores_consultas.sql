-- RF-9: valoracion media por taller
-- Como administrador, quiero consultar la puntuacion media y el numero de
-- resenas de las reparaciones de cada taller, para detectar los talleres
-- que perjudican la reputacion de la empresa.
SELECT
  e.id AS taller_id,
  e.nombre AS taller,
  COUNT(rs.id) AS numero_resenas,
  ROUND(AVG(rs.puntuacion), 2) AS puntuacion_media
FROM Talleres t
JOIN Establecimientos e ON e.id = t.id
JOIN Reparaciones r ON r.tallerId = t.id
JOIN Resenas rs ON rs.servicioId = r.id
GROUP BY e.id, e.nombre
ORDER BY puntuacion_media DESC;


-- RF-10: recambios con stock bajo
-- Como mecanico, quiero listar los recambios cuyo stock es inferior a un
-- umbral, junto con las unidades ya pedidas y aun no recibidas, para decidir
-- si necesito hacer un nuevo pedido.
SELECT
  r.id AS recambio_id,
  r.nombre AS recambio,
  r.esOriginal AS es_original,
  r.stock AS stock_actual,
  COALESCE(SUM(CASE WHEN p.fechaLlegada IS NULL
                    THEN p.cantidad END), 0) AS unidades_pendientes
FROM Recambios r
LEFT JOIN PedidosRecambios p ON p.recambioId = r.id
WHERE r.stock < 10
GROUP BY r.id, r.nombre, r.esOriginal, r.stock
ORDER BY r.stock;


-- RF-11: seguros proximos a vencer
-- Como gestor, quiero listar los seguros de mi gestoria que vencen en los
-- proximos 120 dias, con el vehiculo, su propietario y el sistema de pagos,
-- para contactar con el cliente antes de que expiren.
SELECT
  s.id AS seguro_id,
  v.matricula AS matricula,
  v.marca AS marca,
  v.modelo AS modelo,
  u.nombreCompleto AS propietario,
  u.email AS email_propietario,
  u.telefono AS telefono_propietario,
  s.tipo AS tipo_seguro,
  s.sistemaPagos AS sistema_pagos,
  s.fechaFinSeguro AS fecha_fin_seguro,
  DATEDIFF(s.fechaFinSeguro, CURDATE()) AS dias_restantes
FROM Gestores g
JOIN Seguros s ON s.gestoriaId = g.gestoriaId
JOIN Vehiculos v ON v.id = s.vehiculoId
LEFT JOIN Usuarios u ON u.id = v.clienteId
WHERE g.id = 7
  AND s.fechaFinSeguro BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 120 DAY)
ORDER BY s.fechaFinSeguro;


-- RF-12: resenas por debajo de la media global
-- Como administrador, quiero listar las resenas cuya puntuacion es inferior a
-- la media de todas las resenas, indicando si son de una venta o de una
-- reparacion, para detectar los servicios que hay que mejorar.
SELECT
  rs.id AS resena_id,
  u.nombreCompleto AS cliente,
  rs.puntuacion AS puntuacion,
  (SELECT AVG(rs2.puntuacion) FROM Resenas rs2) AS media_global,
  rs.comentario AS comentario,
  rs.fechaPublicacion AS fecha_publicacion,
  CASE WHEN r.id IS NOT NULL THEN 'Reparacion'
       ELSE 'Venta' END AS tipo_servicio
FROM Resenas rs
JOIN Usuarios u ON u.id = rs.clienteId
LEFT JOIN Reparaciones r ON r.id = rs.servicioId
WHERE rs.puntuacion < (SELECT AVG(rs2.puntuacion) FROM Resenas rs2)
ORDER BY rs.puntuacion;
