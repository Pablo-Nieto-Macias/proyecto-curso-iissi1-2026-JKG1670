-- =====================================================
-- CONSULTAS - BLOB S.A.  (RF-9 a RF-12)
-- =====================================================
-- RF-9 : valoracion media por taller
-- Como administrador, quiero consultar la puntuacion media y el numero de
-- reseñas de las reparaciones de cada taller, para detectar los talleres
-- que perjudican la reputacion de la empresa.
-- =====================================================
SELECT
  Establecimientos.id AS taller_id,
  Establecimientos.nombre AS taller,
  COUNT(Resenas.id) AS numero_resenas,
  ROUND(AVG(Resenas.puntuacion), 2) AS puntuacion_media
FROM Talleres
JOIN Establecimientos ON Establecimientos.id = Talleres.id
JOIN Reparaciones ON Reparaciones.tallerId = Talleres.id
JOIN Resenas ON Resenas.servicioId = Reparaciones.id
GROUP BY Establecimientos.id, Establecimientos.nombre
ORDER BY puntuacion_media DESC;


-- =====================================================
-- RF-10 : recambios con stock bajo
-- Como mecanico, quiero listar los recambios cuyo stock es inferior a un
-- umbral, junto con las unidades ya pedidas y aun no recibidas, para decidir
-- si necesito hacer un nuevo pedido.
-- =====================================================
SELECT
  Recambios.id AS recambio_id,
  Recambios.nombre AS recambio,
  Recambios.esOriginal AS es_original,
  Recambios.stock AS stock_actual,
  COALESCE(SUM(CASE WHEN PedidosRecambios.fechaLlegada IS NULL
                    THEN PedidosRecambios.cantidad END), 0) AS unidades_pendientes
FROM Recambios
LEFT JOIN PedidosRecambios ON PedidosRecambios.recambioId = Recambios.id
WHERE Recambios.stock < 10
GROUP BY Recambios.id, Recambios.nombre, Recambios.esOriginal, Recambios.stock
ORDER BY Recambios.stock;


-- =====================================================
-- RF-11 : seguros proximos a vencer
-- Como gestor, quiero listar los seguros de mi gestoria que vencen en los
-- proximos  dias, con el vehiculo, su propietario y el sistema de pagos,
-- para contactar con el cliente antes de que expiren.
-- =====================================================
SELECT
  Seguros.id AS seguro_id,
  Vehiculos.matricula AS matricula,
  Vehiculos.marca AS marca,
  Vehiculos.modelo AS modelo,
  Usuarios.nombreCompleto AS propietario,
  Usuarios.email AS email_propietario,
  Usuarios.telefono AS telefono_propietario,
  Seguros.tipo AS tipo_seguro,
  Seguros.sistemaPagos AS sistema_pagos,
  Seguros.fechaFinSeguro AS fecha_fin_seguro,
  DATEDIFF(Seguros.fechaFinSeguro, CURDATE()) AS dias_restantes
FROM Gestores
JOIN Seguros ON Seguros.gestoriaId = Gestores.gestoriaId
JOIN Vehiculos ON Vehiculos.id = Seguros.vehiculoId
LEFT JOIN Usuarios ON Usuarios.id = Vehiculos.clienteId
WHERE Gestores.id = 7
  AND Seguros.fechaFinSeguro BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 120 DAY)
ORDER BY Seguros.fechaFinSeguro;


-- =====================================================
-- RF-12 : resenas por debajo de la media global
-- Como administrador, quiero listar las reseñas cuya puntuacion es inferior a
-- la media de todas las reseñas, indicando si son de una venta o de una
-- reparacion, para detectar los servicios que hay que mejorar.

-- =====================================================
SELECT
  Resenas.id AS resena_id,
  Usuarios.nombreCompleto AS cliente,
  Resenas.puntuacion AS puntuacion,
  (SELECT AVG(puntuacion) FROM Resenas) AS media_global,
  Resenas.comentario AS comentario,
  Resenas.fechaPublicacion AS fecha_publicacion,
  CASE WHEN Reparaciones.id IS NOT NULL THEN 'Reparacion'
       ELSE 'Venta' END AS tipo_servicio
FROM Resenas
JOIN Usuarios ON Usuarios.id = Resenas.clienteId
LEFT JOIN Reparaciones ON Reparaciones.id = Resenas.servicioId
GROUP BY Resenas.id, Usuarios.nombreCompleto, Resenas.puntuacion,
         Resenas.comentario, Resenas.fechaPublicacion, Reparaciones.id
HAVING puntuacion < media_global
ORDER BY puntuacion;
