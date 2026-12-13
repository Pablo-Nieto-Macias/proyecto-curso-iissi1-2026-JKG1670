# Concesionario de coches: BLOB S.A.

## Miembros del grupo L4-FJO-8

1. Ruda Adorna, Daniel
2. González Pagador, Iván
3. Nieto Macías, Pablo

## 1. Introducción al problema

Fernando Sol Domecq es el propietario de una cadena de concesionarios de coches llamada BLOB S.A. que se ha quedado un poco atrás en la adaptación al mundo digital. Fernando acude a nosotros, SOLUCIONES INFORMÁTICAS ALJARAFE en búsqueda de darle un aire nuevo a la empresa y al mismo tiempo poder competir en buenas condiciones con el resto del sector.

A nivel de estructura, su empresa cuenta con numerosos establecimientos por toda España uniformemente repartidos que cuentan con buena reputación. Tiene un buen público pero en comparación al resto de la competencia se queda atrás. Por lo tanto, él busca llegar a más clientes para que estos puedan tramitar sus pedidos, reparaciones, etc. desde la comodidad de su hogar, además de tener un sistema unificado y coherente con las propiedades del negocio general, es decir, que se incluya información de todos los establecimientos del país. En resumen, buscar ofrecer lo mismo a lo que ha llegado la competencia pero con el sello de calidad y experiencia de BLOB S.A. y facilitando la gestión de la empresa en sí en el proceso.

En cuanto a sus expectativas, él espera que el negocio crezca exponencialmente además de que gané buena fama a través de las reseñas y, ya que nuestros servicios son los líderes en calidad-precio y el buen resultado de este proyecto nos propulsaría aún más lejos

<img width="1536" alt="image" src="https://github.com/user-attachments/assets/e1c37026-a2d1-49bd-a08d-a912095cda89" />

## 2. Glosario de términos

- Clientes: usuarios que compran vehículos al concesionario, le venden los suyos o solicitan una reparación.

- Empleados: Se diferencian en ser mecánico, que trabajan en talleres, comercial, que está enfocado en la venta de coches y trabajan en los puntos de venta, gestor, que trabaja en una gestoría o administrador.
  - Administrador: empleado con acceso total al sistema. Gestiona los establecimientos, da de alta y administra al resto de usuarios y asigna a los trabajadores a su establecimiento. A diferencia del resto de empleados, no está vinculado a ningún establecimiento concreto.
  - Comercial: empleado que trabaja en el punto de venta encargado de vender los vehículos.
      <img width="330" alt="image" src="https://github.com/user-attachments/assets/4ad987d6-d08f-43b2-9705-95e4df5e42d1" />
  - Gestor: empleado que trabaja en una gestoría y se encarga de los seguros de los vehículos vendidos.
  - Mecánico: empleados que trabajan en talleres reparando vehículos enviados para clientes.

- Fotos: imagen de los vehículos a vender.

- Gestoría: empresa externa encargada de los seguros de los vehículos vendidos y el resto de documentación.

- Punto de venta: espacio físico en donde se venden los vehículos.

- Recambios: piezas que se le cambiarán al vehículo cuando esté defectuoso durante las reparaciones, podrán ser originales o no.

- Reseña: valoración que un cliente hace de un servicio (venta o reparación) en el que ha intervenido. Incluye una puntuación de 1 a 5, un comentario y la fecha de publicación. Un cliente solo puede escribir una reseña por servicio y puede editarla una vez publicada.

- Seguro: póliza de un vehículo vendido, gestionada por una gestoría. Tiene un tipo (obligatorio, parcial o completo), un sistema de pagos (mensual, trimestral o anual) y tres fechas: contratación, inicio y fin de la cobertura.

- Servicio: operación que se realiza sobre un vehículo y queda registrada con su fecha. Puede ser una venta o una reparación, y siempre es exactamente una de las dos.

- Talleres: espacios con los que cuenta el concesionario en donde se reparan vehículos.
<center><img width="330" alt="image" src="https://github.com/user-attachments/assets/85f8076d-a982-475a-a07a-40b907f9db78" /></center>

- Usuario: toda persona que puede acceder al sistema. Son o bien clientes, que compran o venden vehículos y solicitan reparaciones, o bien empleados, con distintos privilegios.

- Vehículo: sean motos, coches, camiones… serán arreglados en los talleres y vendidos en los puntos de venta.

- Venta: operación en la que interviene el concesionario y un cliente. Puede ser que el concesionario venda un vehículo a un cliente (el cliente es el comprador) o que un cliente venda su vehículo al concesionario a cambio de dinero (el cliente es el vendedor). No existen ventas directas entre clientes.
<center><img width="330" alt="image" src="https://github.com/user-attachments/assets/2754d09d-1169-493e-82b6-6817df50d41c" /></center>


## 3. Visión general del sistema

### 3.1. Requisitos generales

**RG-01.** Sistema unificado y centralizado. El sistema integrará la información de todos los establecimientos de BLOB S.A.

**RG-02.** Gestión de usuarios y roles. El sistema distinguirá entre clientes y empleados, y dentro de estos, entre administradores, comerciales, mecánicos y gestores.

**RG-03.** Gestión de reparaciones. Cubrirá las reparaciones realizadas en los talleres, incluidos los recambios.

**RG-04.** Reseñas y valoraciones. Los clientes podrán valorar su experiencia, dado que la reputación es un objetivo explícito del cliente.

**RG-05.** Integridad y consistencia de los datos. La información debe ser coherente entre establecimientos.

### 3.2. Usuarios del sistema

#### 1. Cliente

Se trata del consumidor del servicio. Sus funciones se limitan a:

- Consultar el catálogo de coches disponibles en la base de datos aplicando filtros de búsqueda.
- Hacer uso del servicio de taller del concesionario y consultar información sobre sus reparaciones
- Escribir, publicar y editar reseñas de su experiencia.
- Vender sus propios vehículos al concesionario a cambio de dinero. El concesionario se encarga después de publicarlos y venderlos.

#### 2. Comercial

Se trata de la cara al público de los puntos de ventas del concesionario.

Sus funciones se limitan a:

- Gestionar y registrar las ventas de coches y el estado de estas.
- Asociar la gestoría a la venta de un coche para establecer una póliza de seguro correspondiente a ese coche.
- Registrar y organizar las entradas y salidas de coches en la base de datos (fotos, características del vehículo, etc.).

#### 3. Mecánico

Se trata del trabajador que se encarga de reparar y mantener los vehículos.

Sus funciones se limitan a:

- Gestionar las citas de las reparaciones solicitadas y organizarlas según su categoría técnica.
- Gestionar y registrar reparaciones con sus respectivos atributos (fecha, vehículo, categoría técnica...)
- Organizar el inventario de recambios y tener la posibilidad de realizar pedidos en caso de falta de estos.

#### 4. Administrador

Se trata del gestor principal del sistema informático.

Sus funciones son:

- Tener acceso a todo el sistema y todos los privilegios, es decir, tener acceso a todas las funciones de los demás roles.
- Gestionar los establecimientos de la empresa en la base de datos (puntos de venta, talleres o gestorías).
- Administrar a los demás usuarios y, en el caso de los trabajadores, poder asignarles un establecimiento específico.

#### 5. Gestor

Se trata del trabajador de una gestoría que se encarga de los seguros de los vehículos vendidos.

Sus funciones se limitan a:

- Registrar y gestionar los seguros de los vehículos vendidos (tipo de seguro, sistema de pagos y fechas).


## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

**RF1 - Registro de clientes**

Como cliente,
quiero crear una cuenta desde la web con mis datos personales ,para tramitar pedidos y reparaciones desde casa.

<u>Pruebas de aceptación</u>

- La cuenta se puede crear desde cualquier dispositivo accediendo a la web con los datos correspondientes
- Una vez creada la cuenta, queda creado un usuario cuya información de identificación quedará alojada en la base de datos de la entidad Usuario
- Se debe aplicar la RN-4

**RF2 - Gestión de establecimientos**

Como administrador,
quiero registrar todos mis establecimientos indicando si son taller, punto de venta o gestoría para tener un sistema unificado con la información de todos los centros.

<u>Pruebas de aceptación</u>

- El administrador podrá registrar los establecimientos en la base de datos de la entidad Establecimiento.
- Asimismo, podrá diferenciar entre punto de venta, taller de reparación o gestoría a la hora de registrar los establecimientos.
- Se aplica la regla de negocio RN-5.

**RF3 - Alta de vehículos**

Como comercial,
quiero registrar un vehículo indicando su tipo, características, precio y establecimiento, para mantener el catálogo actualizado.

<u>Pruebas de aceptación</u>

- Se registra un nuevo vehículo con toda su respectiva información.
- También se pueden modificar estos mismos datos para mantener la información actualizada.
- Se aplica la regla de negocio RN-1.

**RF4 - Galería de fotos del vehículo**

Como comercial, quiero subir varias fotos a cada vehículo,para que el cliente pueda verlo en detalle antes de comprarlo.

<u>Pruebas de aceptación</u>

- Las fotos pueden subirse desde cualquier dispositivo.
- El administrador puede revisar las fotos y en caso de considerarlas de mala calidad o incoherentes, eliminarlas.

**RF5 -  Búsqueda de vehículos**

Como cliente,
quiero filtrar los vehículos por tipo, precio, marca y establecimiento, para encontrar rápidamente el que se ajusta a lo que busco.

<u>Pruebas de aceptación</u>

- El cliente, accediendo al portal web, podrá filtrar por diversos criterios de búsqueda.
- Estos parámetros son definidos, es decir, se eligen a la hora de filtrar.

**RF6 -  Registro de ventas**

Como comercial,
quiero registrar una venta indicando el cliente que interviene (como comprador o como vendedor), el vehículo y el tipo de venta, para llevar un control exacto de las operaciones.

<u>Pruebas de aceptación</u>

- No existe la reventa entre clientes: un cliente sólo puede vender su vehículo al concesionario y, después, el concesionario puede venderlo a otro cliente. Por tanto, no se registrará la venta de un vehículo a un cliente mientras figure como vendido a otro cliente.
- Las ventas serán registradas en menos de 24h una vez esté el pago realizado (por el cliente, si compra, o por el concesionario, si el cliente le vende su vehículo).
- Se aplica la RN-6.

**RF7 - Registro de reparaciones**

Como mecánico,
quiero registrar cada reparación con el vehículo, tipo, avería, recambios usados y coste,
para mantener el historial técnico de cada coche.

<u>Pruebas de aceptación</u>

- Un mecánico registra las reparaciones sólo realizadas por él, no las de otros mecánicos que trabajan en su taller.
- Se aplican las reglas de negocio RN-2, RN-3 y RN-7.

**RF8 - Reseñas y valoraciones**

Como cliente,
quiero valorar con una puntuación y un comentario los servicios que he solicitado (compra o reparación), para compartir mi experiencia y ayudar a otros clientes.

<u>Pruebas de aceptación</u>

- Solo se puede escribir una reseña sobre un servicio (venta o reparación) solicitado por el propio cliente.
- El cliente puede editar su reseña una vez publicada.

**RF9 - Valoración media por taller**

Como administrador, 
quiero consultar la puntuación media y el número de reseñas de las reparaciones de cada taller, para detectar los talleres que perjudican la reputación de la empresa.

<u>Pruebas de aceptación</u>

-  Se muestra una fila por cada taller con al menos una reseña de reparación, con su nombre, el número de reseñas y la puntuación media.

-  La media se calcula solo con las reseñas de las reparaciones realizadas en ese taller; las reseñas de ventas no cuentan.

-  La media se muestra con dos decimales y siempre está entre 1 y 5 (RN-16).

-  Los talleres se ordenan de mayor a menor puntuación media.

-  Solo el administrador puede acceder a esta consulta.

**RF10 - Recambios con stock bajo**

Como mecánico, 
quiero listar los recambios cuyo stock es inferior a un umbral, junto con las unidades ya pedidas y aún no recibidas, para decidir si necesito hacer un nuevo pedido.

<u>Pruebas de aceptación</u>

-  El mecánico indica el umbral y se listan los recambios con un stock estrictamente inferior a él.  

-  Para cada recambio se muestra su nombre, si es original, su stock actual y las unidades pedidas que aún no han llegado

-  Se consideran pendientes las unidades de los pedidos sin fecha de llegada (RN-19).

-  Los recambios que nunca se han pedido aparecen con 0 unidades pendientes.

-  Se ordenan por stock, de menor a mayor.

**RF11 - Seguros próximos a vencer**

Como gestor, 
quiero listar los seguros de mi gestoría que vencen en los próximos días, con el vehículo, su propietario y el sistema de pagos, para contactar con el cliente antes de que expiren.

<u>Pruebas de aceptación</u>

-  Solo se muestran los seguros de la gestoría en la que trabaja el gestor (RN-5).

-  El gestor indica el número de días y se listan los seguros cuya fecha de fin está entre hoy y hoy más esos días.

-  Los seguros que ya han vencido no aparecen.

-  Para cada seguro se muestra el vehículo (matrícula, marca y modelo), el propietario (nombre, correo y teléfono), el tipo de seguro, el sistema de pagos, la fecha de fin y los días que quedan.

-  Si el vehículo no tiene cliente propietario, el seguro aparece igualmente con los datos del propietario vacíos.

-  Se ordenan por fecha de fin, primero los que vencen antes.

**RF12 - Reseñas por debajo de la media**

Como administrador, 
quiero listar las reseñas cuya puntuación es inferior a la media de todas las reseñas, indicando si son de una venta o de una reparación, para detectar los servicios que hay que mejorar.

<u>Pruebas de aceptación</u>

-  La media se calcula sobre todas las reseñas registradas y se muestra junto a cada reseña.

-  Solo se listan las reseñas con una puntuación estrictamente inferior a la media; las iguales o superiores no aparecen.

-  Para cada reseña se muestra el cliente, la puntuación, el comentario, la fecha de publicación y si es de una venta o de una reparación.

-  Se ordenan de menor a mayor puntuación.

-  Si ninguna reseña está por debajo de la media, la lista queda vacía.


#### 4.1.1. Requisitos de información

**RI1**
Como cliente quiero disponer de la siguiente información sobre los vehículos en venta:

- La matrícula del vehículo
- El precio del vehículo
- El modelo del vehículo
- Las fotos del vehículo subidas por el comercial
- El punto de venta donde lo puedo adquirir
- La marca del vehículo

**RI2**
Como cliente quiero disponer de la siguiente información sobre los vehículos de mi propiedad que están en reparación:

- Precio de la reparación
- Recambios usados
- Taller dónde se está haciendo la reparación:
  - Dirección del taller
- Duración estimada de la reparación
- Mecánico encargado de la reparación:
  - Nombre completo
  - Número de teléfono

**RI3**
Como comercial quiero disponer de la siguiente información sobre mi estado en el punto de venta donde trabajo:
- Sueldo mensual por trabajar para BLOB S.A.
- Información específica sobre el establecimiento:
  - Dirección del punto de venta
  - Horario de apertura
- Información sobre los vehículos que están en venta en el punto de venta:
  - La matrícula del vehículo
  - El modelo del vehículo
  - La marca del vehículo
  - Estado del vehículo
- Información de las gestorías que asegurarán a los vehículos:
  - Nombre de la gestoría
  - Tipo de seguro sobre el vehículo
  - Sistema de pagos del seguro (mensual, trimestral o anual)
  - Fecha de inicio del seguro
  - Fecha de fin del seguro
- Información sobre clientes que hayan comprado vehículos:
  - DNI
  - Nombre completo
  - Correo electrónico

**RI4**
Como mecánico quiero disponer de la siguiente información sobre mi estado en el taller donde trabajo:
- Sueldo mensual por trabajar para BLOB S.A.
- Información sobre los recambios que necesito para las reparaciones:
  - Detalles sobre el pedido de cada recambio necesario
  - Nombre del recambio
  - Costes del recambio
  - Información sobre la/s pieza/s de recambio
  - Posibles compatibilidades del recambio con los vehículos del taller
- Información sobre los vehículos que están siendo reparados:
  - La matrícula del vehículo
  - El modelo del vehículo
  - La marca del vehículo
  - Estado del vehículo
- Información sobre clientes que hayan solicitado la reparación de su vehículo:
  - DNI
  - Nombre completo
  - Correo electrónico
 

#### 4.1.2. Reglas de negocio

**RN-1:** no pueden existir dos vehículos registrados con la misma matrícula.

**RN-2:** para abrir una orden de reparación sobre un vehículo, este debe estar asociado a un cliente.

**RN-3:** una reparación de tipo específico sólo puede ser efectuada por un mecánico que tenga dicha especialización y que trabaje en el taller donde se realiza la reparación.

**RN-4:** un usuario no puede registrarse dos veces con el mismo email.

**RN-5:** un empleado no puede estar trabajando en más de un establecimiento a la vez, si tiene varios roles, todos ellos deberán ser del mismo establecimiento.

**RN-6:** cuando se registre una nueva venta en la que el concesionario vende un vehículo a un cliente, el estado del vehículo correspondiente debe cambiar automáticamente a Vendido.

**RN-7:** un cliente no puede tener agendada más de una reparación en el mismo día.

**RN-8:** la contraseña de un usuario debe tener al menos 8 caracteres.

**RN-9:** la fecha de baja de un empleado, si existe, no puede ser anterior a su fecha de contratación.

**RN-10:** el salario de un empleado no puede ser negativo.

**RN-11:** la hora de cierre de un horario debe ser posterior a su hora de apertura.

**RN-12:** el precio de un vehículo no puede ser negativo.

**RN-13:** la fecha de fin de un seguro debe ser posterior a su fecha de inicio.

**RN-14:** el precio de una reparación no puede ser negativo.

**RN-15:** la duración de una reparación debe ser mayor que cero.

**RN-16:** la puntuación de una reseña debe estar comprendida entre 1 y 5.

**RN-17:** el precio de un recambio no puede ser negativo.

**RN-18:** el stock de un recambio no puede ser negativo.

**RN-19:** la fecha de llegada de un pedido de recambio, si existe, no puede ser anterior a su fecha de solicitud.

**RN-20:** la cantidad de un recambio usado en una reparación debe ser mayor que cero.

**RN-21:** el precio de venta de una venta no puede ser negativo.

**RN-22:** la fecha de contratación de un seguro no puede ser posterior a su fecha de inicio.

**RN-23:** la cantidad de recambios solicitados en un pedido debe ser mayor que cero.

### 4.2. Mapa de historias de usuario (opcional)
<img width="4800" height="1560" alt="mapa_historias_usuario" src="https://github.com/user-attachments/assets/bedb85bb-7067-4c84-8297-1fa27e1aea06" />


### 4.3. Requisitos no funcionales (opcional)

**RNF1 - Control de acceso**

Como administrador, quiero que sólo puedan acceder al sistema de la empresa los empleados de mi organización, para cumplir con la Ley de Protección de Datos.

**RNF2 - Capacidad de usuarios simultáneos**

Como administrador, quiero que el sistema soporte la conexión simultánea de los clientes y empleados de todos los establecimientos sin perder velocidad, para que el crecimiento del negocio no afecte al servicio. 

**RNF3 - Compatibilidad con dispositivos**

Como cliente, quiero que la plataforma funcione correctamente en móvil, tablet y ordenador y en los navegadores más habituales, para acceder desde cualquier dispositivo. 

**RNF4 - Conservación del trabajo**

Como mecánico, quiero que los datos introducidos no se pierdan si se corta la conexión, para no tener que repetir el registro de una reparación.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img width="3760" height="1302" alt="BLOBSA" src="https://github.com/user-attachments/assets/6fc5f97b-ba2f-4a59-a8f6-9ffb01377271" />




### 5.2. Escenarios de prueba

<img width="3172" height="1219" alt="blob_sa_escenario_prueba_final" src="https://github.com/user-attachments/assets/a7e5d35b-2d4f-4336-8981-97ffa00538f0" />




## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.


<img width="3800" height="2774" alt="matriz_trazabilidad_corregida" src="https://github.com/user-attachments/assets/324a2c7a-8737-417f-8447-1ade33b02ee0" />











-- fin entregable 2 --

## 7. Modelo relacional en 3FN

```text
Usuarios(id, dni, nombreCompleto, telefono, email, contraseña, fechaRegistro)
PK(id)
AK(dni)
AK(email)

Clientes(id)
PK(id)
FK(id)/Usuarios

Empleados(id, salario, fechaContratacion, fechaBaja)
PK(id)
FK(id)/Usuarios

Administradores(id)
PK(id)
FK(id)/Empleados

Comerciales(id, puntoVentaId)
PK(id)
FK(id)/Empleados
FK(puntoVentaId)/PuntosDeVenta

Gestores(id, gestoriaId)
PK(id)
FK(id)/Empleados
FK(gestoriaId)/Gestorias

Mecanicos(id, especialidad, tallerId)
PK(id)
AK(id, tallerId, especialidad)
FK(id)/Empleados
FK(tallerId)/Talleres

Establecimientos(id, direccion, nombre, telefono)
PK(id)

PuntosDeVenta(id)
PK(id)
FK(id)/Establecimientos

Gestorias(id)
PK(id)
FK(id)/Establecimientos

Talleres(id)
PK(id)
FK(id)/Establecimientos

Horarios(id, establecimientoId, diaSemana, horaApertura, horaCierre)
PK(id)
AK(establecimientoId, diaSemana, horaApertura)
FK(establecimientoId)/Establecimientos

Servicios(id, fecha, vehiculoId)
PK(id)
FK(vehiculoId)/Vehiculos

Ventas(id, fechaPublicacion, tipo, precioVenta, compradorId, vendedorId, comercialId)
PK(id)
FK(id)/Servicios
FK(compradorId)/Clientes
FK(vendedorId)/Clientes
FK(comercialId)/Comerciales

Reparaciones(id, descripcion, precio, duracion, fechaCita, estado, tipoReparacion, tallerId, mecanicoId)
PK(id)
FK(id)/Servicios
FK(tallerId)/Talleres
FK(mecanicoId, tallerId, tipoReparacion)/Mecanicos(id, tallerId, especialidad)

Reseñas(id, clienteId, servicioId, puntuacion, comentario, fechaPublicacion)
PK(id)
FK(clienteId)/Clientes
FK(servicioId)/Servicios
AK(clienteId, servicioId)

Vehiculos(id, matricula, precio, modelo, marca, tipo, combustible, estado, clienteId, puntoVentaId)
PK(id)
AK(matricula)
FK(clienteId)/Clientes
FK(puntoVentaId)/PuntosDeVenta

Fotos(id, vehiculoId, enlace, fechaSubida, esPrincipal)
PK(id)
FK(vehiculoId)/Vehiculos

Seguros(id, vehiculoId, gestoriaId, fechaContratacion, fechaInicioSeguro, fechaFinSeguro, sistemaPagos, tipo)
PK(id)
FK(vehiculoId)/Vehiculos
FK(gestoriaId)/Gestorias

Recambios(id, nombre, precio, stock, descripcion, esOriginal)
PK(id)

PedidosRecambios(id, fechaSolicitud, fechaLlegada, cantidad, mecanicoId, recambioId)
PK(id)
FK(mecanicoId)/Mecanicos
FK(recambioId)/Recambios

VehiculosRecambios(vehiculoId, recambioId)
PK(vehiculoId, recambioId)
FK(vehiculoId)/Vehiculos
FK(recambioId)/Recambios

UsosRecambios(reparacionId, recambioId, cantidad)
PK(reparacionId, recambioId)
FK(reparacionId)/Reparaciones
FK(recambioId)/Recambios
```


Hay que distinguir entre las tablas que aparecen directamente en el modelo conceptual y las que necesitamos generar al transformar asociaciones:

- **VehiculosRecambios** (Vehículo – Recambio, `esCompatibleCon`): un vehículo puede ser compatible con varios recambios y un recambio puede servir para varios vehículos. Es una asociación N:M sin atributos propios, así que se resuelve con una tabla auxiliar cuya PK es la pareja de claves foráneas.
- **UsosRecambios** (clase de asociación `UsoRecambio` de la asociación `necesita` entre Reparación y Recambio): tiene el atributo `cantidad`, por lo que la tabla auxiliar lo incluye. Su PK es (reparacionId, recambioId).
- **Resenas** (clase de asociación `Reseña` de la asociación `valora` entre Cliente y Servicio): su identificador propio es `id` y se impide que un cliente reseñe dos veces el mismo servicio con AK(clienteId, servicioId).

Las asociaciones 1:N no generan tabla nueva, sino una clave foránea en el lado "muchos". En concreto, `exhibe` (Punto de venta – Vehículo) se resuelve con `Vehiculos.puntoVentaId` (puede ser nulo si el vehículo no está en exposición) y los roles `comprador` y `vendedor` (Cliente – Venta) con `Ventas.compradorId` y `Ventas.vendedorId`. Ambos pueden ser nulos, porque en cada venta interviene un único cliente y la otra parte es siempre el concesionario. Por la misma razón, `Ventas.fechaPublicacion` también puede ser nula: solo hay publicación cuando el concesionario vende un vehículo (el cliente no publica anuncios), y no la hay cuando el cliente vende al concesionario.


Para transformar las especializaciones:

Hemos utilizado la técnica "una relación para cada clase de la jerarquía" 

Consiste en:
1. Crear una tabla para la superclase.
2. Crear otra tabla para cada subclase.
3. La PK de cada subclase es también una FK que apunta a la superclase.

A. Usuario → Cliente y Empleado

B. Empleado → Administrador, Comercial, Gestor y Mecánico

C. Establecimiento → PuntoDeVenta, Gestoría y Taller

D. Servicio → Venta y Reparación


### 7.1.  Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual se identifican cuatro jerarquías (la de Empleado es de segundo nivel, porque Empleado cuelga a su vez de Usuario). En todas hemos aplicado la misma estrategia, **una relación para cada clase de la jerarquía**, por las siguientes razones:

- Las subclases tienen atributos y asociaciones propios que no comparten con sus hermanas (por ejemplo, `especialidad` y `tallerId` en Mecánico, `puntoVentaId` en Comercial, `compradorId` o `comercialId` en Venta). Con una sola tabla por jerarquía quedarían muchos atributos nulos que dependen del tipo de fila.
- Varias jerarquías son **solapadas** (Empleado y Establecimiento). Un empleado puede tener varios roles a la vez, y con la técnica "una relación por clase" basta con tener filas en varias tablas hijas. Con una tabla única o con tablas sólo para las subclases habría que duplicar datos o añadir un discriminador múltiple.
- Las asociaciones que afectan a la superclase (por ejemplo, un `Servicio` pertenece a un `Vehículo` y una `Reseña` valora un `Servicio`) se pueden referenciar con una única clave foránea a la tabla de la superclase, sin tener que distinguir entre ventas y reparaciones.
- La PK de cada subclase es a la vez FK a la superclase, lo que garantiza la integridad referencial y mantiene la herencia en 3FN: los datos comunes están en la superclase y los específicos en la subclase.

| Jerarquía | Subclases | Restricciones | Tablas |
|:--|:--|:--|:--|
| Usuario | Cliente, Empleado | completa, disjunta | Usuarios, Clientes, Empleados |
| Empleado | Administrador, Comercial, Gestor, Mecánico | completa, solapada | Empleados, Administradores, Comerciales, Gestores, Mecanicos |
| Establecimiento | Punto de venta, Gestoría, Taller | completa, solapada | Establecimientos, PuntosDeVenta, Gestorias, Talleres |
| Servicio | Venta, Reparación | completa, disjunta | Servicios, Ventas, Reparaciones |

Las restricciones de completitud y de disjunción del modelo conceptual no se pueden expresar sólo con claves foráneas, por lo que no quedan impuestas por el esquema relacional. Lo que sí se controla es el caso concreto de la jerarquía solapada de Empleado: con la regla de negocio RN-5, un empleado con varios roles debe pertenecer a un único establecimiento.


### 8. Matriz de trazabilidad MC/SQL (opcional):

<img width="3766" height="2855" alt="matriz_MC_SQL_constraints" src="https://github.com/user-attachments/assets/184a0e22-48ab-407d-bc5b-6f239f34f836" />


## Referencias

Nos hemos inspirado en el concepto actual de concesionario en España. Para ello, hemos usado los apuntes de la asignatura Introducción a la Ingeniería del Software y a los Sistemas de Información:

- **Tema 1:** aprendimos que, efectivamente, la fase de mantenimiento es la más cara: cuando debíamos hacer un cambio porque detectábamos un error, teníamos que rehacer el modelado conceptual, el escenario de pruebas...
- **Tema 2:** hemos usado metodologías ágiles a lo largo del proyecto (ej: individuos e interacciones sobre procesos y herramientas).
- **Tema 4:** entender para qué sirve cada requisito, saber hacer la matriz de trazabilidad y para qué sirve...
- **Temas 3+6+9:** entender conceptos de bases de datos.
- **Tema 5:** poder hacer en condiciones el modelado conceptual de nuestro proyecto.
- **Temas 7+8:** que nuestra base de datos pueda estar en tercera forma normal y su modelado relacional listo.
- **Temas 10+11+12:** haber podido programar en SQL los scripts correctamente.
- **Tema 13:** saber hacer pruebas y cómo hacerlas para revisar posibles fallos de nuestro proyecto.
