-- Usuarios 1-3: clientes | 4: administrador | 5-6: comerciales | 7: gestor | 8-11: mecanicos
INSERT INTO Usuarios (dni, nombreCompleto, telefono, email, contrasena, fechaRegistro) VALUES
('11111111A', 'Ana Lopez Ruiz', '600111001', 'ana.lopez@example.com', 'password123', '2026-01-15'),
('22222222B', 'Luis Perez Gomez', '600111002', 'luis.perez@example.com', 'password123', '2026-02-03'),
('33333333C', 'Marta Soler Vega', '600111003', 'marta.soler@example.com', 'password123', '2026-03-20'),
('44444444D', 'Carlos Admin Ortega', '600222001', 'carlos.admin@blob.example.com', 'password123', '2025-06-01'),
('55555555E', 'Elena Navarro Cruz', '600222002', 'elena.navarro@blob.example.com', 'password123', '2025-09-01'),
('66666666F', 'Pablo Dominguez Gil', '600222003', 'pablo.dominguez@blob.example.com', 'password123', '2025-11-10'),
('77777777G', 'Rosa Campos Ibanez', '600222004', 'rosa.campos@blob.example.com', 'password123', '2025-07-15'),
('88888888H', 'Jorge Martin Rey', '600222005', 'jorge.martin@blob.example.com', 'password123', '2025-05-20'),
('99999999J', 'Sofia Vidal Mora', '600222006', 'sofia.vidal@blob.example.com', 'password123', '2025-08-05'),
('10101010K', 'Raul Castro Pena', '600222007', 'raul.castro@blob.example.com', 'password123', '2026-01-08'),
('12121212L', 'Irene Sanz Molina', '600222008', 'irene.sanz@blob.example.com', 'password123', '2026-02-17');

INSERT INTO Clientes (id) VALUES
(1),
(2),
(3);

-- salario mensual
INSERT INTO Empleados (id, salario, fechaContratacion, fechaBaja) VALUES
(4, 3500.00, '2025-06-01', NULL),
(5, 2300.00, '2025-09-01', NULL),
(6, 2250.00, '2025-11-10', NULL),
(7, 2500.00, '2025-07-15', NULL),
(8, 2000.00, '2025-05-20', NULL),
(9, 2100.00, '2025-08-05', NULL),
(10, 2050.00, '2026-01-08', NULL),
(11, 2150.00, '2026-02-17', NULL);

INSERT INTO Administradores (id) VALUES
(4);

-- Establecimientos 1-2: puntos de venta | 3: gestoria | 4-5: talleres
INSERT INTO Establecimientos (direccion, nombre, telefono) VALUES
('Calle Betis 12, Sevilla', 'BLOB Ocasion Aljarafe', '954000001'),
('Avenida de la Innovacion 5, Sevilla', 'BLOB Ventas Centro', '954000002'),
('Calle Gestoria 3, Mairena del Aljarafe', 'Gestoria Aljarafe', '954000003'),
('Poligono Store, nave 8, Sevilla', 'Taller BLOB Norte', '954000004'),
('Poligono Calonge, nave 2, Sevilla', 'Taller BLOB Sur', '954000005');

INSERT INTO PuntosDeVenta (id) VALUES
(1),
(2);

INSERT INTO Gestorias (id) VALUES
(3);

INSERT INTO Talleres (id) VALUES
(4),
(5);

INSERT INTO Horarios (establecimientoId, diaSemana, horaApertura, horaCierre) VALUES
(1, 'L-V', '09:00:00', '14:00:00'),
(1, 'L-J', '16:00:00', '20:00:00'),
(1, 'S', '10:00:00', '14:00:00'),
(2, 'L-V', '10:00:00', '20:00:00'),
(3, 'L-V', '08:30:00', '15:00:00'),
(4, 'L-V', '08:00:00', '17:00:00'),
(4, 'S', '09:00:00', '13:00:00'),
(5, 'L-J', '08:00:00', '17:00:00'),
(5, 'V', '08:00:00', '15:00:00');

-- cada comercial en un punto de venta
INSERT INTO Comerciales (id, puntoVentaId) VALUES
(5, 1),
(6, 2);

INSERT INTO Gestores (id, gestoriaId) VALUES
(7, 3);

-- cada mecanico en un taller (4 o 5)
INSERT INTO Mecanicos (id, especialidad, tallerId) VALUES
(8, 'FrenosYSuspension', 4),
(9, 'Electricas', 5),
(10, 'Mecanicas', 4),
(11, 'ITV', 5);

-- clienteId solo si el vehiculo es de un cliente, puntoVentaId solo si esta expuesto en un punto de venta
INSERT INTO Vehiculos (matricula, precio, modelo, marca, tipo, combustible, estado, clienteId, puntoVentaId) VALUES
('1234ABC', 18500.00, 'Corolla', 'Toyota', 'Coche', 'Hibrido', 'Vendido', 1, NULL),
('5678DEF', 12900.00, 'Ibiza', 'SEAT', 'Coche', 'Gasolina', 'Disponible', NULL, 1),
('9012GHI', 7800.00, 'MT-07', 'Yamaha', 'Moto', 'Gasolina', 'Disponible', NULL, 1),
('3456JKL', 45000.00, 'Actros', 'Mercedes', 'Camion', 'Diesel', 'Vendido', 2, NULL),
('7890MNO', 32000.00, 'Model 3', 'Tesla', 'Coche', 'Electrico', 'Vendido', 3, NULL),
('2468PQR', 9900.00, 'Clio', 'Renault', 'Coche', 'Diesel', 'EnReparacion', 2, NULL);

INSERT INTO Fotos (vehiculoId, enlace, fechaSubida, esPrincipal) VALUES
(1, 'https://blob.example.com/fotos/1234ABC_1.jpg', '2026-01-20', TRUE),
(1, 'https://blob.example.com/fotos/1234ABC_2.jpg', '2026-01-20', FALSE),
(2, 'https://blob.example.com/fotos/5678DEF_1.jpg', '2026-10-01', TRUE),
(2, 'https://blob.example.com/fotos/5678DEF_2.jpg', '2026-10-01', FALSE),
(3, 'https://blob.example.com/fotos/9012GHI_1.jpg', '2026-10-15', TRUE),
(5, 'https://blob.example.com/fotos/7890MNO_1.jpg', '2026-04-10', TRUE);

INSERT INTO Seguros (vehiculoId, gestoriaId, fechaContratacion, fechaInicioSeguro, fechaFinSeguro, sistemaPagos, tipo) VALUES
(1, 3, '2026-03-01', '2026-03-05', '2027-03-05', 'Anual', 'Completo'),
(4, 3, '2026-05-10', '2026-05-10', '2027-05-10', 'Trimestral', 'Obligatorio'),
(5, 3, '2026-06-01', '2026-06-15', '2027-06-15', 'Mensual', 'Parcial');

-- Servicios 1-3 y 8: ventas | 4-7: reparaciones
INSERT INTO Servicios (fecha, vehiculoId) VALUES
('2026-03-01', 1),
('2026-05-10', 4),
('2026-05-25', 5),
('2026-10-20', 5),
('2026-09-01', 1),
('2026-11-05', 6),
('2026-11-20', 1),
('2026-09-25', 2);

-- en las ventas 1-3 compra un cliente, en la 8 vende un cliente (Luis vende el Ibiza)
INSERT INTO Ventas (id, fechaPublicacion, tipo, precioVenta, compradorId, vendedorId, comercialId) VALUES
(1, '2026-02-10', 'SemiNuevo', 18200.00, 1, NULL, 5),
(2, '2026-04-20', 'Ocasion', 44000.00, 2, NULL, 6),
(3, '2026-05-01', 'Nuevo', 31500.00, 3, NULL, 5),
(8, NULL, 'SegundaMano', 9500.00, NULL, 2, 5);

INSERT INTO Reparaciones (id, descripcion, precio, duracion, fechaCita, estado, tipoReparacion, tallerId, mecanicoId) VALUES
(4, 'Revision del sistema de carga de la bateria', 180.00, 90, '2026-10-22', 'Finalizada', 'Electricas', 5, 9),
(5, 'Cambio de pastillas y discos de freno delanteros', 320.50, 120, '2026-09-10', 'Finalizada', 'FrenosYSuspension', 4, 8),
(6, 'Cambio de aceite y filtros', 95.00, 60, '2026-11-23', 'EnCurso', 'Mecanicas', 4, 10),
(7, 'Revision ITV del Corolla', 45.00, 45, '2026-12-02', 'Pendiente', 'ITV', 5, 11);

INSERT INTO Resenas (clienteId, servicioId, puntuacion, comentario, fechaPublicacion) VALUES
(1, 1, 5, 'Trato excelente y proceso muy rapido', '2026-03-05'),
(1, 5, 4, 'Buen trabajo con los frenos, aunque hubo algo de espera', '2026-09-12'),
(2, 2, 5, 'Todo correcto con la compra del camion', '2026-05-15'),
(3, 4, 3, 'Reparacion correcta pero el coste fue mayor del esperado', '2026-10-25');

-- stock inicial
INSERT INTO Recambios (nombre, precio, stock, descripcion, esOriginal) VALUES
('Pastillas de freno delanteras', 45.90, 12, 'Juego de 4 pastillas', TRUE),
('Disco de freno ventilado', 62.50, 8, 'Disco delantero ventilado', TRUE),
('Filtro de aceite', 9.95, 40, 'Filtro de aceite universal', FALSE),
('Aceite de motor 5W30 (5L)', 34.00, 25, 'Aceite sintetico', TRUE),
('Modulo de carga de bateria', 210.00, 3, 'Modulo de carga para electricos', TRUE),
('Escobillas limpiaparabrisas', 14.99, 30, 'Juego de 2 escobillas', FALSE);

-- fechaLlegada NULL = pedido pendiente de recibir
INSERT INTO PedidosRecambios (fechaSolicitud, fechaLlegada, cantidad, mecanicoId, recambioId) VALUES
('2026-08-25', '2026-08-28', 10, 8, 1),
('2026-10-10', '2026-10-14', 2, 9, 5),
('2026-11-10', NULL, 20, 10, 3),
('2026-11-18', NULL, 10, 10, 4);

INSERT INTO UsosRecambios (reparacionId, recambioId, cantidad) VALUES
(5, 1, 1),
(5, 2, 2),
(4, 5, 1),
(6, 3, 1),
(6, 4, 1);

-- recambios compatibles con cada vehiculo
INSERT INTO VehiculosRecambios (vehiculoId, recambioId) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(2, 3),
(2, 4),
(5, 5),
(6, 3),
(6, 4);
