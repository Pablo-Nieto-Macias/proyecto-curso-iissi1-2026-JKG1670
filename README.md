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
  - Comercial: empleado que trabaja en el punto de venta encargado de vender los vehículos.
      <img width="330" alt="image" src="https://github.com/user-attachments/assets/4ad987d6-d08f-43b2-9705-95e4df5e42d1" />
  - Mecánico: empleados que trabajan en talleres reparando vehículos enviados para clientes.
  - Gestor: empleado que trabaja en una gestoría y se encarga de los seguros de los vehículos vendidos.

- Fotos: imagen de los vehículos a vender.

- Gestoría: empresa externa encargada de los seguros de los vehículos vendidos y el resto de documentación.

- Punto de venta: espacio físico en donde se venden los vehículos.

- Recambios: piezas que se le cambiarán al vehículo cuando esté defectuoso durante las reparaciones, podrán ser originales o no.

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
<img width="1879" height="837" alt="image" src="https://github.com/user-attachments/assets/6ec44f62-d2ed-4cd3-a36c-76406fa80179" />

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


<img width="1045" height="750" alt="Captura de pantalla 2026-12-11 181133" src="https://github.com/user-attachments/assets/cb9f3f98-913a-487f-9f05-2edcbfc30612" />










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

<img width="1883" height="1428" alt="matriz_MC_SQL_constraints" src="https://github.com/user-attachments/assets/e0f76c73-5cbd-4702-81ea-0f41d89841c9" />
<?xml version="1.0" encoding="utf-8" standalone="no"?>
<!DOCTYPE svg PUBLIC "-//W3C//DTD SVG 1.1//EN"
  "http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd">
<svg xmlns:xlink="http://www.w3.org/1999/xlink" width="1412.28pt" height="1070.64pt" viewBox="0 0 1412.28 1070.64" xmlns="http://www.w3.org/2000/svg" version="1.1">
 <metadata>
  <rdf:RDF xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:cc="http://creativecommons.org/ns#" xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
   <cc:Work>
    <dc:type rdf:resource="http://purl.org/dc/dcmitype/StillImage"/>
    <dc:date>2026-12-13T18:37:46.233574</dc:date>
    <dc:format>image/svg+xml</dc:format>
    <dc:creator>
     <cc:Agent>
      <dc:title>Matplotlib v3.10.8, https://matplotlib.org/</dc:title>
     </cc:Agent>
    </dc:creator>
   </cc:Work>
  </rdf:RDF>
 </metadata>
 <defs>
  <style type="text/css">*{stroke-linejoin: round; stroke-linecap: butt}</style>
 </defs>
 <g id="figure_1">
  <g id="patch_1">
   <path d="M 0 1070.64 
L 1412.28 1070.64 
L 1412.28 0 
L 0 0 
z
" style="fill: #ffffff"/>
  </g>
  <g id="axes_1">
   <g id="patch_2">
    <path d="M 8.64 332.750769 
L 1403.64 332.750769 
L 1403.64 348.956308 
L 8.64 348.956308 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_3">
    <path d="M 8.64 348.956308 
L 1403.64 348.956308 
L 1403.64 365.161846 
L 8.64 365.161846 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_4">
    <path d="M 8.64 365.161846 
L 1403.64 365.161846 
L 1403.64 381.367385 
L 8.64 381.367385 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_5">
    <path d="M 8.64 381.367385 
L 1403.64 381.367385 
L 1403.64 397.572923 
L 8.64 397.572923 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_6">
    <path d="M 8.64 397.572923 
L 1403.64 397.572923 
L 1403.64 413.778462 
L 8.64 413.778462 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_7">
    <path d="M 8.64 413.778462 
L 1403.64 413.778462 
L 1403.64 429.984 
L 8.64 429.984 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_8">
    <path d="M 8.64 429.984 
L 1403.64 429.984 
L 1403.64 446.189538 
L 8.64 446.189538 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_9">
    <path d="M 8.64 446.189538 
L 1403.64 446.189538 
L 1403.64 462.395077 
L 8.64 462.395077 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_10">
    <path d="M 8.64 462.395077 
L 1403.64 462.395077 
L 1403.64 478.600615 
L 8.64 478.600615 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_11">
    <path d="M 8.64 478.600615 
L 1403.64 478.600615 
L 1403.64 494.806154 
L 8.64 494.806154 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_12">
    <path d="M 8.64 494.806154 
L 1403.64 494.806154 
L 1403.64 511.011692 
L 8.64 511.011692 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_13">
    <path d="M 8.64 511.011692 
L 1403.64 511.011692 
L 1403.64 527.217231 
L 8.64 527.217231 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_14">
    <path d="M 8.64 527.217231 
L 1403.64 527.217231 
L 1403.64 543.422769 
L 8.64 543.422769 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_15">
    <path d="M 8.64 543.422769 
L 1403.64 543.422769 
L 1403.64 559.628308 
L 8.64 559.628308 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_16">
    <path d="M 8.64 559.628308 
L 1403.64 559.628308 
L 1403.64 575.833846 
L 8.64 575.833846 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_17">
    <path d="M 8.64 575.833846 
L 1403.64 575.833846 
L 1403.64 592.039385 
L 8.64 592.039385 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_18">
    <path d="M 8.64 592.039385 
L 1403.64 592.039385 
L 1403.64 608.244923 
L 8.64 608.244923 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_19">
    <path d="M 8.64 608.244923 
L 1403.64 608.244923 
L 1403.64 624.450462 
L 8.64 624.450462 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_20">
    <path d="M 8.64 624.450462 
L 1403.64 624.450462 
L 1403.64 640.656 
L 8.64 640.656 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_21">
    <path d="M 8.64 640.656 
L 1403.64 640.656 
L 1403.64 656.861538 
L 8.64 656.861538 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_22">
    <path d="M 8.64 656.861538 
L 1403.64 656.861538 
L 1403.64 673.067077 
L 8.64 673.067077 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_23">
    <path d="M 8.64 673.067077 
L 1403.64 673.067077 
L 1403.64 689.272615 
L 8.64 689.272615 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_24">
    <path d="M 8.64 689.272615 
L 1403.64 689.272615 
L 1403.64 705.478154 
L 8.64 705.478154 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_25">
    <path d="M 8.64 705.478154 
L 1403.64 705.478154 
L 1403.64 721.683692 
L 8.64 721.683692 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_26">
    <path d="M 8.64 721.683692 
L 1403.64 721.683692 
L 1403.64 737.889231 
L 8.64 737.889231 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_27">
    <path d="M 8.64 737.889231 
L 1403.64 737.889231 
L 1403.64 754.094769 
L 8.64 754.094769 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_28">
    <path d="M 8.64 754.094769 
L 1403.64 754.094769 
L 1403.64 770.300308 
L 8.64 770.300308 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_29">
    <path d="M 8.64 770.300308 
L 1403.64 770.300308 
L 1403.64 786.505846 
L 8.64 786.505846 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_30">
    <path d="M 8.64 786.505846 
L 1403.64 786.505846 
L 1403.64 802.711385 
L 8.64 802.711385 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_31">
    <path d="M 8.64 802.711385 
L 1403.64 802.711385 
L 1403.64 818.916923 
L 8.64 818.916923 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_32">
    <path d="M 8.64 818.916923 
L 1403.64 818.916923 
L 1403.64 835.122462 
L 8.64 835.122462 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_33">
    <path d="M 8.64 835.122462 
L 1403.64 835.122462 
L 1403.64 851.328 
L 8.64 851.328 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_34">
    <path d="M 8.64 851.328 
L 1403.64 851.328 
L 1403.64 867.533538 
L 8.64 867.533538 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_35">
    <path d="M 8.64 867.533538 
L 1403.64 867.533538 
L 1403.64 883.739077 
L 8.64 883.739077 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_36">
    <path d="M 8.64 883.739077 
L 1403.64 883.739077 
L 1403.64 899.944615 
L 8.64 899.944615 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_37">
    <path d="M 8.64 899.944615 
L 1403.64 899.944615 
L 1403.64 916.150154 
L 8.64 916.150154 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_38">
    <path d="M 8.64 916.150154 
L 1403.64 916.150154 
L 1403.64 932.355692 
L 8.64 932.355692 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_39">
    <path d="M 8.64 932.355692 
L 1403.64 932.355692 
L 1403.64 948.561231 
L 8.64 948.561231 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_40">
    <path d="M 8.64 948.561231 
L 1403.64 948.561231 
L 1403.64 964.766769 
L 8.64 964.766769 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_41">
    <path d="M 8.64 964.766769 
L 1403.64 964.766769 
L 1403.64 980.972308 
L 8.64 980.972308 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_42">
    <path d="M 8.64 980.972308 
L 1403.64 980.972308 
L 1403.64 997.177846 
L 8.64 997.177846 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_43">
    <path d="M 8.64 997.177846 
L 1403.64 997.177846 
L 1403.64 1013.383385 
L 8.64 1013.383385 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_44">
    <path d="M 8.64 1013.383385 
L 1403.64 1013.383385 
L 1403.64 1029.588923 
L 8.64 1029.588923 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="patch_45">
    <path d="M 8.64 1029.588923 
L 1403.64 1029.588923 
L 1403.64 1045.794462 
L 8.64 1045.794462 
z
" clip-path="url(#pd3fcb77434)" style="fill: #eaf0f4"/>
   </g>
   <g id="patch_46">
    <path d="M 8.64 1045.794462 
L 1403.64 1045.794462 
L 1403.64 1062 
L 8.64 1062 
z
" clip-path="url(#pd3fcb77434)" style="fill: #ffffff"/>
   </g>
   <g id="line2d_1">
    <path d="M 262.276364 41.051077 
L 262.276364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_2">
    <path d="M 283.412727 41.051077 
L 283.412727 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_3">
    <path d="M 304.549091 41.051077 
L 304.549091 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_4">
    <path d="M 325.685455 41.051077 
L 325.685455 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_5">
    <path d="M 346.821818 41.051077 
L 346.821818 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_6">
    <path d="M 367.958182 41.051077 
L 367.958182 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_7">
    <path d="M 389.094545 41.051077 
L 389.094545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_8">
    <path d="M 410.230909 41.051077 
L 410.230909 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_9">
    <path d="M 431.367273 41.051077 
L 431.367273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_10">
    <path d="M 452.503636 41.051077 
L 452.503636 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_11">
    <path d="M 473.64 41.051077 
L 473.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_12">
    <path d="M 494.776364 41.051077 
L 494.776364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_13">
    <path d="M 515.912727 41.051077 
L 515.912727 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_14">
    <path d="M 537.049091 41.051077 
L 537.049091 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_15">
    <path d="M 558.185455 41.051077 
L 558.185455 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_16">
    <path d="M 579.321818 41.051077 
L 579.321818 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_17">
    <path d="M 600.458182 41.051077 
L 600.458182 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_18">
    <path d="M 621.594545 41.051077 
L 621.594545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_19">
    <path d="M 642.730909 41.051077 
L 642.730909 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_20">
    <path d="M 663.867273 41.051077 
L 663.867273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_21">
    <path d="M 685.003636 41.051077 
L 685.003636 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_22">
    <path d="M 706.14 41.051077 
L 706.14 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_23">
    <path d="M 727.276364 41.051077 
L 727.276364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_24">
    <path d="M 748.412727 41.051077 
L 748.412727 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_25">
    <path d="M 769.549091 41.051077 
L 769.549091 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_26">
    <path d="M 790.685455 41.051077 
L 790.685455 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_27">
    <path d="M 811.821818 41.051077 
L 811.821818 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_28">
    <path d="M 832.958182 41.051077 
L 832.958182 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_29">
    <path d="M 854.094545 41.051077 
L 854.094545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_30">
    <path d="M 875.230909 41.051077 
L 875.230909 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_31">
    <path d="M 896.367273 41.051077 
L 896.367273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_32">
    <path d="M 917.503636 41.051077 
L 917.503636 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_33">
    <path d="M 938.64 41.051077 
L 938.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_34">
    <path d="M 959.776364 41.051077 
L 959.776364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_35">
    <path d="M 980.912727 41.051077 
L 980.912727 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_36">
    <path d="M 1002.049091 41.051077 
L 1002.049091 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_37">
    <path d="M 1023.185455 41.051077 
L 1023.185455 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_38">
    <path d="M 1044.321818 41.051077 
L 1044.321818 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_39">
    <path d="M 1065.458182 41.051077 
L 1065.458182 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_40">
    <path d="M 1086.594545 41.051077 
L 1086.594545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_41">
    <path d="M 1107.730909 41.051077 
L 1107.730909 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_42">
    <path d="M 1128.867273 41.051077 
L 1128.867273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_43">
    <path d="M 1150.003636 41.051077 
L 1150.003636 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_44">
    <path d="M 1171.14 41.051077 
L 1171.14 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_45">
    <path d="M 1192.276364 41.051077 
L 1192.276364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_46">
    <path d="M 1213.412727 41.051077 
L 1213.412727 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_47">
    <path d="M 1234.549091 41.051077 
L 1234.549091 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_48">
    <path d="M 1255.685455 41.051077 
L 1255.685455 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_49">
    <path d="M 1276.821818 41.051077 
L 1276.821818 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_50">
    <path d="M 1297.958182 41.051077 
L 1297.958182 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_51">
    <path d="M 1319.094545 41.051077 
L 1319.094545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_52">
    <path d="M 1340.230909 41.051077 
L 1340.230909 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_53">
    <path d="M 1361.367273 41.051077 
L 1361.367273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_54">
    <path d="M 1382.503636 41.051077 
L 1382.503636 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_55">
    <path d="M 1403.64 41.051077 
L 1403.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #c4c9ce; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_56">
    <path d="M 8.64 332.750769 
L 1403.64 332.750769 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_57">
    <path d="M 8.64 348.956308 
L 1403.64 348.956308 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_58">
    <path d="M 8.64 365.161846 
L 1403.64 365.161846 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_59">
    <path d="M 8.64 381.367385 
L 1403.64 381.367385 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_60">
    <path d="M 8.64 397.572923 
L 1403.64 397.572923 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_61">
    <path d="M 8.64 413.778462 
L 1403.64 413.778462 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_62">
    <path d="M 8.64 429.984 
L 1403.64 429.984 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_63">
    <path d="M 8.64 446.189538 
L 1403.64 446.189538 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_64">
    <path d="M 8.64 462.395077 
L 1403.64 462.395077 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_65">
    <path d="M 8.64 478.600615 
L 1403.64 478.600615 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_66">
    <path d="M 8.64 494.806154 
L 1403.64 494.806154 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_67">
    <path d="M 8.64 511.011692 
L 1403.64 511.011692 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_68">
    <path d="M 8.64 527.217231 
L 1403.64 527.217231 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_69">
    <path d="M 8.64 543.422769 
L 1403.64 543.422769 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_70">
    <path d="M 8.64 559.628308 
L 1403.64 559.628308 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_71">
    <path d="M 8.64 575.833846 
L 1403.64 575.833846 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_72">
    <path d="M 8.64 592.039385 
L 1403.64 592.039385 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_73">
    <path d="M 8.64 608.244923 
L 1403.64 608.244923 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_74">
    <path d="M 8.64 624.450462 
L 1403.64 624.450462 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_75">
    <path d="M 8.64 640.656 
L 1403.64 640.656 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_76">
    <path d="M 8.64 656.861538 
L 1403.64 656.861538 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_77">
    <path d="M 8.64 673.067077 
L 1403.64 673.067077 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_78">
    <path d="M 8.64 689.272615 
L 1403.64 689.272615 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_79">
    <path d="M 8.64 705.478154 
L 1403.64 705.478154 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_80">
    <path d="M 8.64 721.683692 
L 1403.64 721.683692 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_81">
    <path d="M 8.64 737.889231 
L 1403.64 737.889231 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_82">
    <path d="M 8.64 754.094769 
L 1403.64 754.094769 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_83">
    <path d="M 8.64 770.300308 
L 1403.64 770.300308 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_84">
    <path d="M 8.64 786.505846 
L 1403.64 786.505846 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_85">
    <path d="M 8.64 802.711385 
L 1403.64 802.711385 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_86">
    <path d="M 8.64 818.916923 
L 1403.64 818.916923 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_87">
    <path d="M 8.64 835.122462 
L 1403.64 835.122462 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_88">
    <path d="M 8.64 851.328 
L 1403.64 851.328 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_89">
    <path d="M 8.64 867.533538 
L 1403.64 867.533538 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_90">
    <path d="M 8.64 883.739077 
L 1403.64 883.739077 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_91">
    <path d="M 8.64 899.944615 
L 1403.64 899.944615 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_92">
    <path d="M 8.64 916.150154 
L 1403.64 916.150154 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_93">
    <path d="M 8.64 932.355692 
L 1403.64 932.355692 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_94">
    <path d="M 8.64 948.561231 
L 1403.64 948.561231 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_95">
    <path d="M 8.64 964.766769 
L 1403.64 964.766769 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_96">
    <path d="M 8.64 980.972308 
L 1403.64 980.972308 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_97">
    <path d="M 8.64 997.177846 
L 1403.64 997.177846 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_98">
    <path d="M 8.64 1013.383385 
L 1403.64 1013.383385 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_99">
    <path d="M 8.64 1029.588923 
L 1403.64 1029.588923 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_100">
    <path d="M 8.64 1045.794462 
L 1403.64 1045.794462 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_101">
    <path d="M 8.64 1062 
L 1403.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #aab0b5; stroke-width: 0.45; stroke-linecap: square"/>
   </g>
   <g id="line2d_102">
    <path d="M 8.64 8.64 
L 8.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_103">
    <path d="M 262.276364 8.64 
L 262.276364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_104">
    <path d="M 727.276364 8.64 
L 727.276364 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_105">
    <path d="M 896.367273 8.64 
L 896.367273 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_106">
    <path d="M 1319.094545 8.64 
L 1319.094545 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_107">
    <path d="M 1403.64 8.64 
L 1403.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_108">
    <path d="M 8.64 8.64 
L 1403.64 8.64 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_109">
    <path d="M 8.64 41.051077 
L 1403.64 41.051077 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_110">
    <path d="M 8.64 332.750769 
L 1403.64 332.750769 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_111">
    <path d="M 8.64 705.478154 
L 1403.64 705.478154 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_112">
    <path d="M 8.64 802.711385 
L 1403.64 802.711385 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="line2d_113">
    <path d="M 8.64 1062 
L 1403.64 1062 
" clip-path="url(#pd3fcb77434)" style="fill: none; stroke: #000000; stroke-linecap: square"/>
   </g>
   <g id="text_1">
    <!-- Usuarios -->
    <g transform="translate(12.867273 343.061038) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-55" d="M 556 4666 
L 1191 4666 
L 1191 1831 
Q 1191 1081 1462 751 
Q 1734 422 2344 422 
Q 2950 422 3222 751 
Q 3494 1081 3494 1831 
L 3494 4666 
L 4128 4666 
L 4128 1753 
Q 4128 841 3676 375 
Q 3225 -91 2344 -91 
Q 1459 -91 1007 375 
Q 556 841 556 1753 
L 556 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-73" d="M 2834 3397 
L 2834 2853 
Q 2591 2978 2328 3040 
Q 2066 3103 1784 3103 
Q 1356 3103 1142 2972 
Q 928 2841 928 2578 
Q 928 2378 1081 2264 
Q 1234 2150 1697 2047 
L 1894 2003 
Q 2506 1872 2764 1633 
Q 3022 1394 3022 966 
Q 3022 478 2636 193 
Q 2250 -91 1575 -91 
Q 1294 -91 989 -36 
Q 684 19 347 128 
L 347 722 
Q 666 556 975 473 
Q 1284 391 1588 391 
Q 1994 391 2212 530 
Q 2431 669 2431 922 
Q 2431 1156 2273 1281 
Q 2116 1406 1581 1522 
L 1381 1569 
Q 847 1681 609 1914 
Q 372 2147 372 2553 
Q 372 3047 722 3315 
Q 1072 3584 1716 3584 
Q 2034 3584 2315 3537 
Q 2597 3491 2834 3397 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-75" d="M 544 1381 
L 544 3500 
L 1119 3500 
L 1119 1403 
Q 1119 906 1312 657 
Q 1506 409 1894 409 
Q 2359 409 2629 706 
Q 2900 1003 2900 1516 
L 2900 3500 
L 3475 3500 
L 3475 0 
L 2900 0 
L 2900 538 
Q 2691 219 2414 64 
Q 2138 -91 1772 -91 
Q 1169 -91 856 284 
Q 544 659 544 1381 
z
M 1991 3584 
L 1991 3584 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-61" d="M 2194 1759 
Q 1497 1759 1228 1600 
Q 959 1441 959 1056 
Q 959 750 1161 570 
Q 1363 391 1709 391 
Q 2188 391 2477 730 
Q 2766 1069 2766 1631 
L 2766 1759 
L 2194 1759 
z
M 3341 1997 
L 3341 0 
L 2766 0 
L 2766 531 
Q 2569 213 2275 61 
Q 1981 -91 1556 -91 
Q 1019 -91 701 211 
Q 384 513 384 1019 
Q 384 1609 779 1909 
Q 1175 2209 1959 2209 
L 2766 2209 
L 2766 2266 
Q 2766 2663 2505 2880 
Q 2244 3097 1772 3097 
Q 1472 3097 1187 3025 
Q 903 2953 641 2809 
L 641 3341 
Q 956 3463 1253 3523 
Q 1550 3584 1831 3584 
Q 2591 3584 2966 3190 
Q 3341 2797 3341 1997 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-72" d="M 2631 2963 
Q 2534 3019 2420 3045 
Q 2306 3072 2169 3072 
Q 1681 3072 1420 2755 
Q 1159 2438 1159 1844 
L 1159 0 
L 581 0 
L 581 3500 
L 1159 3500 
L 1159 2956 
Q 1341 3275 1631 3429 
Q 1922 3584 2338 3584 
Q 2397 3584 2469 3576 
Q 2541 3569 2628 3553 
L 2631 2963 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-69" d="M 603 3500 
L 1178 3500 
L 1178 0 
L 603 0 
L 603 3500 
z
M 603 4863 
L 1178 4863 
L 1178 4134 
L 603 4134 
L 603 4863 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-6f" d="M 1959 3097 
Q 1497 3097 1228 2736 
Q 959 2375 959 1747 
Q 959 1119 1226 758 
Q 1494 397 1959 397 
Q 2419 397 2687 759 
Q 2956 1122 2956 1747 
Q 2956 2369 2687 2733 
Q 2419 3097 1959 3097 
z
M 1959 3584 
Q 2709 3584 3137 3096 
Q 3566 2609 3566 1747 
Q 3566 888 3137 398 
Q 2709 -91 1959 -91 
Q 1206 -91 779 398 
Q 353 888 353 1747 
Q 353 2609 779 3096 
Q 1206 3584 1959 3584 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-55"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(73.193359 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(125.292969 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(188.671875 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(249.951172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(291.064453 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(318.847656 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(380.029297 0)"/>
    </g>
   </g>
   <g id="text_2">
    <!-- X -->
    <g transform="translate(270.104545 343.061038) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-58" d="M 403 4666 
L 1081 4666 
L 2241 2931 
L 3406 4666 
L 4084 4666 
L 2584 2425 
L 4184 0 
L 3506 0 
L 2194 1984 
L 872 0 
L 191 0 
L 1856 2491 
L 403 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_3">
    <!-- X -->
    <g transform="translate(1326.922727 343.061038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_4">
    <!-- Clientes -->
    <g transform="translate(12.867273 359.266577) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-43" d="M 4122 4306 
L 4122 3641 
Q 3803 3938 3442 4084 
Q 3081 4231 2675 4231 
Q 1875 4231 1450 3742 
Q 1025 3253 1025 2328 
Q 1025 1406 1450 917 
Q 1875 428 2675 428 
Q 3081 428 3442 575 
Q 3803 722 4122 1019 
L 4122 359 
Q 3791 134 3420 21 
Q 3050 -91 2638 -91 
Q 1578 -91 968 557 
Q 359 1206 359 2328 
Q 359 3453 968 4101 
Q 1578 4750 2638 4750 
Q 3056 4750 3426 4639 
Q 3797 4528 4122 4306 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-6c" d="M 603 4863 
L 1178 4863 
L 1178 0 
L 603 0 
L 603 4863 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-65" d="M 3597 1894 
L 3597 1613 
L 953 1613 
Q 991 1019 1311 708 
Q 1631 397 2203 397 
Q 2534 397 2845 478 
Q 3156 559 3463 722 
L 3463 178 
Q 3153 47 2828 -22 
Q 2503 -91 2169 -91 
Q 1331 -91 842 396 
Q 353 884 353 1716 
Q 353 2575 817 3079 
Q 1281 3584 2069 3584 
Q 2775 3584 3186 3129 
Q 3597 2675 3597 1894 
z
M 3022 2063 
Q 3016 2534 2758 2815 
Q 2500 3097 2075 3097 
Q 1594 3097 1305 2825 
Q 1016 2553 972 2059 
L 3022 2063 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-6e" d="M 3513 2113 
L 3513 0 
L 2938 0 
L 2938 2094 
Q 2938 2591 2744 2837 
Q 2550 3084 2163 3084 
Q 1697 3084 1428 2787 
Q 1159 2491 1159 1978 
L 1159 0 
L 581 0 
L 581 3500 
L 1159 3500 
L 1159 2956 
Q 1366 3272 1645 3428 
Q 1925 3584 2291 3584 
Q 2894 3584 3203 3211 
Q 3513 2838 3513 2113 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-74" d="M 1172 4494 
L 1172 3500 
L 2356 3500 
L 2356 3053 
L 1172 3053 
L 1172 1153 
Q 1172 725 1289 603 
Q 1406 481 1766 481 
L 2356 481 
L 2356 0 
L 1766 0 
Q 1100 0 847 248 
Q 594 497 594 1153 
L 594 3053 
L 172 3053 
L 172 3500 
L 594 3500 
L 594 4494 
L 1172 4494 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-43"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(69.824219 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(97.607422 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(125.390625 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(186.914062 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(250.292969 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(289.501953 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(351.025391 0)"/>
    </g>
   </g>
   <g id="text_5">
    <!-- X -->
    <g transform="translate(291.240909 359.266577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_6">
    <!-- X -->
    <g transform="translate(1326.922727 359.266577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_7">
    <!-- Empleados -->
    <g transform="translate(12.867273 375.472115) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-45" d="M 628 4666 
L 3578 4666 
L 3578 4134 
L 1259 4134 
L 1259 2753 
L 3481 2753 
L 3481 2222 
L 1259 2222 
L 1259 531 
L 3634 531 
L 3634 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-6d" d="M 3328 2828 
Q 3544 3216 3844 3400 
Q 4144 3584 4550 3584 
Q 5097 3584 5394 3201 
Q 5691 2819 5691 2113 
L 5691 0 
L 5113 0 
L 5113 2094 
Q 5113 2597 4934 2840 
Q 4756 3084 4391 3084 
Q 3944 3084 3684 2787 
Q 3425 2491 3425 1978 
L 3425 0 
L 2847 0 
L 2847 2094 
Q 2847 2600 2669 2842 
Q 2491 3084 2119 3084 
Q 1678 3084 1418 2786 
Q 1159 2488 1159 1978 
L 1159 0 
L 581 0 
L 581 3500 
L 1159 3500 
L 1159 2956 
Q 1356 3278 1631 3431 
Q 1906 3584 2284 3584 
Q 2666 3584 2933 3390 
Q 3200 3197 3328 2828 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-70" d="M 1159 525 
L 1159 -1331 
L 581 -1331 
L 581 3500 
L 1159 3500 
L 1159 2969 
Q 1341 3281 1617 3432 
Q 1894 3584 2278 3584 
Q 2916 3584 3314 3078 
Q 3713 2572 3713 1747 
Q 3713 922 3314 415 
Q 2916 -91 2278 -91 
Q 1894 -91 1617 61 
Q 1341 213 1159 525 
z
M 3116 1747 
Q 3116 2381 2855 2742 
Q 2594 3103 2138 3103 
Q 1681 3103 1420 2742 
Q 1159 2381 1159 1747 
Q 1159 1113 1420 752 
Q 1681 391 2138 391 
Q 2594 391 2855 752 
Q 3116 1113 3116 1747 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-64" d="M 2906 2969 
L 2906 4863 
L 3481 4863 
L 3481 0 
L 2906 0 
L 2906 525 
Q 2725 213 2448 61 
Q 2172 -91 1784 -91 
Q 1150 -91 751 415 
Q 353 922 353 1747 
Q 353 2572 751 3078 
Q 1150 3584 1784 3584 
Q 2172 3584 2448 3432 
Q 2725 3281 2906 2969 
z
M 947 1747 
Q 947 1113 1208 752 
Q 1469 391 1925 391 
Q 2381 391 2643 752 
Q 2906 1113 2906 1747 
Q 2906 2381 2643 2742 
Q 2381 3103 1925 3103 
Q 1469 3103 1208 2742 
Q 947 2381 947 1747 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(160.595703 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(224.072266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(251.855469 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(313.378906 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(374.658203 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(438.134766 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(499.316406 0)"/>
    </g>
   </g>
   <g id="text_8">
    <!-- X -->
    <g transform="translate(312.377273 375.472115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_9">
    <!-- X -->
    <g transform="translate(1348.059091 375.472115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_10">
    <!-- X -->
    <g transform="translate(1326.922727 375.472115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_11">
    <!-- Administradores -->
    <g transform="translate(12.867273 391.677654) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-41" d="M 2188 4044 
L 1331 1722 
L 3047 1722 
L 2188 4044 
z
M 1831 4666 
L 2547 4666 
L 4325 0 
L 3669 0 
L 3244 1197 
L 1141 1197 
L 716 0 
L 50 0 
L 1831 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-41"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(66.658203 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(130.134766 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(227.546875 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(255.330078 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(318.708984 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(346.492188 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(398.591797 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(437.800781 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(478.914062 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(540.193359 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(603.669922 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(664.851562 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(703.714844 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(765.238281 0)"/>
    </g>
   </g>
   <g id="text_12">
    <!-- X -->
    <g transform="translate(1348.059091 391.677654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_13">
    <!-- X -->
    <g transform="translate(333.513636 391.677654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_14">
    <!-- Establecimientos -->
    <g transform="translate(12.867273 407.883192) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-62" d="M 3116 1747 
Q 3116 2381 2855 2742 
Q 2594 3103 2138 3103 
Q 1681 3103 1420 2742 
Q 1159 2381 1159 1747 
Q 1159 1113 1420 752 
Q 1681 391 2138 391 
Q 2594 391 2855 752 
Q 3116 1113 3116 1747 
z
M 1159 2969 
Q 1341 3281 1617 3432 
Q 1894 3584 2278 3584 
Q 2916 3584 3314 3078 
Q 3713 2572 3713 1747 
Q 3713 922 3314 415 
Q 2916 -91 2278 -91 
Q 1894 -91 1617 61 
Q 1341 213 1159 525 
L 1159 0 
L 581 0 
L 581 4863 
L 1159 4863 
L 1159 2969 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-63" d="M 3122 3366 
L 3122 2828 
Q 2878 2963 2633 3030 
Q 2388 3097 2138 3097 
Q 1578 3097 1268 2742 
Q 959 2388 959 1747 
Q 959 1106 1268 751 
Q 1578 397 2138 397 
Q 2388 397 2633 464 
Q 2878 531 3122 666 
L 3122 134 
Q 2881 22 2623 -34 
Q 2366 -91 2075 -91 
Q 1284 -91 818 406 
Q 353 903 353 1747 
Q 353 2603 823 3093 
Q 1294 3584 2113 3584 
Q 2378 3584 2631 3529 
Q 2884 3475 3122 3366 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.283203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(154.492188 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(215.771484 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(279.248047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(307.03125 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(368.554688 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(423.535156 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(451.318359 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(548.730469 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(576.513672 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(638.037109 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(701.416016 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(740.625 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(801.806641 0)"/>
    </g>
   </g>
   <g id="text_15">
    <!-- X -->
    <g transform="translate(1369.195455 407.883192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_16">
    <!-- X -->
    <g transform="translate(418.059091 407.883192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_17">
    <!-- PuntosDeVenta -->
    <g transform="translate(12.867273 424.088731) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-50" d="M 1259 4147 
L 1259 2394 
L 2053 2394 
Q 2494 2394 2734 2622 
Q 2975 2850 2975 3272 
Q 2975 3691 2734 3919 
Q 2494 4147 2053 4147 
L 1259 4147 
z
M 628 4666 
L 2053 4666 
Q 2838 4666 3239 4311 
Q 3641 3956 3641 3272 
Q 3641 2581 3239 2228 
Q 2838 1875 2053 1875 
L 1259 1875 
L 1259 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-44" d="M 1259 4147 
L 1259 519 
L 2022 519 
Q 2988 519 3436 956 
Q 3884 1394 3884 2338 
Q 3884 3275 3436 3711 
Q 2988 4147 2022 4147 
L 1259 4147 
z
M 628 4666 
L 1925 4666 
Q 3281 4666 3915 4102 
Q 4550 3538 4550 2338 
Q 4550 1131 3912 565 
Q 3275 0 1925 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-56" d="M 1831 0 
L 50 4666 
L 709 4666 
L 2188 738 
L 3669 4666 
L 4325 4666 
L 2547 0 
L 1831 0 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-50"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(58.552734 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(121.931641 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(185.310547 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(224.519531 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(285.701172 0)"/>
     <use xlink:href="#DejaVuSans-44" transform="translate(337.800781 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(414.802734 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(476.326172 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(536.984375 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(598.507812 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(661.886719 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(701.095703 0)"/>
    </g>
   </g>
   <g id="text_18">
    <!-- X -->
    <g transform="translate(439.195455 424.088731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_19">
    <!-- X -->
    <g transform="translate(1369.195455 424.088731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_20">
    <!-- Gestorias -->
    <g transform="translate(12.867273 440.294269) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-47" d="M 3809 666 
L 3809 1919 
L 2778 1919 
L 2778 2438 
L 4434 2438 
L 4434 434 
Q 4069 175 3628 42 
Q 3188 -91 2688 -91 
Q 1594 -91 976 548 
Q 359 1188 359 2328 
Q 359 3472 976 4111 
Q 1594 4750 2688 4750 
Q 3144 4750 3555 4637 
Q 3966 4525 4313 4306 
L 4313 3634 
Q 3963 3931 3569 4081 
Q 3175 4231 2741 4231 
Q 1884 4231 1454 3753 
Q 1025 3275 1025 2328 
Q 1025 1384 1454 906 
Q 1884 428 2741 428 
Q 3075 428 3337 486 
Q 3600 544 3809 666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-47"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(77.490234 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(139.013672 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(191.113281 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(230.322266 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(291.503906 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(332.617188 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(360.400391 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(421.679688 0)"/>
    </g>
   </g>
   <g id="text_21">
    <!-- X -->
    <g transform="translate(460.331818 440.294269) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_22">
    <!-- X -->
    <g transform="translate(1369.195455 440.294269) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_23">
    <!-- Talleres -->
    <g transform="translate(12.867273 456.499808) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-54" d="M -19 4666 
L 3928 4666 
L 3928 4134 
L 2272 4134 
L 2272 0 
L 1638 0 
L 1638 4134 
L -19 4134 
L -19 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(44.583984 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(105.863281 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(133.646484 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(161.429688 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(222.953125 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(261.816406 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(323.339844 0)"/>
    </g>
   </g>
   <g id="text_24">
    <!-- X -->
    <g transform="translate(481.468182 456.499808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_25">
    <!-- X -->
    <g transform="translate(1369.195455 456.499808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_26">
    <!-- Horarios -->
    <g transform="translate(12.867273 472.705346) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-48" d="M 628 4666 
L 1259 4666 
L 1259 2753 
L 3553 2753 
L 3553 4666 
L 4184 4666 
L 4184 0 
L 3553 0 
L 3553 2222 
L 1259 2222 
L 1259 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-48"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(75.195312 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(136.376953 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(177.490234 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(238.769531 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(279.882812 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(307.666016 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(368.847656 0)"/>
    </g>
   </g>
   <g id="text_27">
    <!-- X -->
    <g transform="translate(502.604545 472.705346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_28">
    <!-- X -->
    <g transform="translate(1242.377273 472.705346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_29">
    <!-- Comerciales -->
    <g transform="translate(12.867273 488.910885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-43"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(69.824219 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(131.005859 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(228.417969 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(289.941406 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(328.804688 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(383.785156 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(411.568359 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(472.847656 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(500.630859 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(562.154297 0)"/>
    </g>
   </g>
   <g id="text_30">
    <!-- X -->
    <g transform="translate(1284.65 488.910885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_31">
    <!-- X -->
    <g transform="translate(1348.059091 488.910885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_32">
    <!-- X -->
    <g transform="translate(354.65 488.910885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_33">
    <!-- Gestores -->
    <g transform="translate(12.867273 505.116423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-47"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(77.490234 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(139.013672 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(191.113281 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(230.322266 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(291.503906 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(330.367188 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(391.890625 0)"/>
    </g>
   </g>
   <g id="text_34">
    <!-- X -->
    <g transform="translate(1305.786364 505.116423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_35">
    <!-- X -->
    <g transform="translate(1348.059091 505.116423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_36">
    <!-- X -->
    <g transform="translate(375.786364 505.116423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_37">
    <!-- Mecanicos -->
    <g transform="translate(12.867273 521.321962) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-4d" d="M 628 4666 
L 1569 4666 
L 2759 1491 
L 3956 4666 
L 4897 4666 
L 4897 0 
L 4281 0 
L 4281 4097 
L 3078 897 
L 2444 897 
L 1241 4097 
L 1241 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-4d"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(86.279297 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(147.802734 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(202.783203 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(264.0625 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(327.441406 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(355.224609 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(410.205078 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(471.386719 0)"/>
    </g>
   </g>
   <g id="text_38">
    <!-- X -->
    <g transform="translate(1348.059091 521.321962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_39">
    <!-- X -->
    <g transform="translate(1263.513636 521.321962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_40">
    <!-- X -->
    <g transform="translate(396.922727 521.321962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_41">
    <!-- X -->
    <g transform="translate(735.104545 521.321962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_42">
    <!-- Vehiculos -->
    <g transform="translate(12.867273 537.5275) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-68" d="M 3513 2113 
L 3513 0 
L 2938 0 
L 2938 2094 
Q 2938 2591 2744 2837 
Q 2550 3084 2163 3084 
Q 1697 3084 1428 2787 
Q 1159 2491 1159 1978 
L 1159 0 
L 581 0 
L 581 4863 
L 1159 4863 
L 1159 2956 
Q 1366 3272 1645 3428 
Q 1925 3584 2291 3584 
Q 2894 3584 3203 3211 
Q 3513 2838 3513 2113 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-56"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(60.658203 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(122.181641 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(185.560547 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(213.34375 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(268.324219 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(331.703125 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(359.486328 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(420.667969 0)"/>
    </g>
   </g>
   <g id="text_43">
    <!-- X -->
    <g transform="translate(523.740909 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_44">
    <!-- X -->
    <g transform="translate(1221.240909 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_45">
    <!-- X -->
    <g transform="translate(777.377273 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_46">
    <!-- X -->
    <g transform="translate(798.513636 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_47">
    <!-- X -->
    <g transform="translate(819.65 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_48">
    <!-- X -->
    <g transform="translate(904.195455 537.5275) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_49">
    <!-- Fotos -->
    <g transform="translate(12.867273 553.733038) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-46" d="M 628 4666 
L 3309 4666 
L 3309 4134 
L 1259 4134 
L 1259 2759 
L 3109 2759 
L 3109 2228 
L 1259 2228 
L 1259 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-46"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(53.894531 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.076172 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(154.285156 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(215.466797 0)"/>
    </g>
   </g>
   <g id="text_50">
    <!-- X -->
    <g transform="translate(1200.104545 553.733038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_51">
    <!-- X -->
    <g transform="translate(544.877273 553.733038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_52">
    <!-- Seguros -->
    <g transform="translate(12.867273 569.938577) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-53" d="M 3425 4513 
L 3425 3897 
Q 3066 4069 2747 4153 
Q 2428 4238 2131 4238 
Q 1616 4238 1336 4038 
Q 1056 3838 1056 3469 
Q 1056 3159 1242 3001 
Q 1428 2844 1947 2747 
L 2328 2669 
Q 3034 2534 3370 2195 
Q 3706 1856 3706 1288 
Q 3706 609 3251 259 
Q 2797 -91 1919 -91 
Q 1588 -91 1214 -16 
Q 841 59 441 206 
L 441 856 
Q 825 641 1194 531 
Q 1563 422 1919 422 
Q 2459 422 2753 634 
Q 3047 847 3047 1241 
Q 3047 1584 2836 1778 
Q 2625 1972 2144 2069 
L 1759 2144 
Q 1053 2284 737 2584 
Q 422 2884 422 3419 
Q 422 4038 858 4394 
Q 1294 4750 2059 4750 
Q 2388 4750 2728 4690 
Q 3069 4631 3425 4513 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-67" d="M 2906 1791 
Q 2906 2416 2648 2759 
Q 2391 3103 1925 3103 
Q 1463 3103 1205 2759 
Q 947 2416 947 1791 
Q 947 1169 1205 825 
Q 1463 481 1925 481 
Q 2391 481 2648 825 
Q 2906 1169 2906 1791 
z
M 3481 434 
Q 3481 -459 3084 -895 
Q 2688 -1331 1869 -1331 
Q 1566 -1331 1297 -1286 
Q 1028 -1241 775 -1147 
L 775 -588 
Q 1028 -725 1275 -790 
Q 1522 -856 1778 -856 
Q 2344 -856 2625 -561 
Q 2906 -266 2906 331 
L 2906 616 
Q 2728 306 2450 153 
Q 2172 0 1784 0 
Q 1141 0 747 490 
Q 353 981 353 1791 
Q 353 2603 747 3093 
Q 1141 3584 1784 3584 
Q 2172 3584 2450 3431 
Q 2728 3278 2906 2969 
L 2906 3500 
L 3481 3500 
L 3481 434 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-53"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(125 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(188.476562 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(251.855469 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(290.71875 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(351.900391 0)"/>
    </g>
   </g>
   <g id="text_53">
    <!-- X -->
    <g transform="translate(1157.831818 569.938577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_54">
    <!-- X -->
    <g transform="translate(1178.968182 569.938577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_55">
    <!-- X -->
    <g transform="translate(713.968182 569.938577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_56">
    <!-- X -->
    <g transform="translate(840.786364 569.938577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_57">
    <!-- X -->
    <g transform="translate(861.922727 569.938577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_58">
    <!-- Servicios -->
    <g transform="translate(12.867273 586.144115) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-76" d="M 191 3500 
L 800 3500 
L 1894 563 
L 2988 3500 
L 3597 3500 
L 2284 0 
L 1503 0 
L 191 3500 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-53"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(125 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(166.113281 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(225.292969 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(253.076172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(308.056641 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(335.839844 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(397.021484 0)"/>
    </g>
   </g>
   <g id="text_59">
    <!-- X -->
    <g transform="translate(988.740909 586.144115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_60">
    <!-- X -->
    <g transform="translate(1390.331818 586.144115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_61">
    <!-- X -->
    <g transform="translate(566.013636 586.144115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_62">
    <!-- Ventas -->
    <g transform="translate(12.867273 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-56"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(60.658203 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(122.181641 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(185.560547 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(224.769531 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(286.048828 0)"/>
    </g>
   </g>
   <g id="text_63">
    <!-- X -->
    <g transform="translate(946.468182 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_64">
    <!-- X -->
    <g transform="translate(967.604545 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_65">
    <!-- X -->
    <g transform="translate(1009.877273 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_66">
    <!-- X -->
    <g transform="translate(587.15 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_67">
    <!-- X -->
    <g transform="translate(1390.331818 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_68">
    <!-- X -->
    <g transform="translate(756.240909 602.349654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_69">
    <!-- Reparaciones -->
    <g transform="translate(12.867273 618.555192) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-52" d="M 2841 2188 
Q 3044 2119 3236 1894 
Q 3428 1669 3622 1275 
L 4263 0 
L 3584 0 
L 2988 1197 
Q 2756 1666 2539 1819 
Q 2322 1972 1947 1972 
L 1259 1972 
L 1259 0 
L 628 0 
L 628 4666 
L 2053 4666 
Q 2853 4666 3247 4331 
Q 3641 3997 3641 3322 
Q 3641 2881 3436 2590 
Q 3231 2300 2841 2188 
z
M 1259 4147 
L 1259 2491 
L 2053 2491 
Q 2509 2491 2742 2702 
Q 2975 2913 2975 3322 
Q 2975 3731 2742 3939 
Q 2509 4147 2053 4147 
L 1259 4147 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(189.982422 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(251.261719 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(292.375 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(353.654297 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(408.634766 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(436.417969 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(497.599609 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(560.978516 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(622.501953 0)"/>
    </g>
   </g>
   <g id="text_70">
    <!-- X -->
    <g transform="translate(1031.013636 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_71">
    <!-- X -->
    <g transform="translate(1052.15 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_72">
    <!-- X -->
    <g transform="translate(608.286364 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_73">
    <!-- X -->
    <g transform="translate(1390.331818 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_74">
    <!-- X -->
    <g transform="translate(735.104545 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_75">
    <!-- X -->
    <g transform="translate(883.059091 618.555192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_76">
    <!-- Resenas -->
    <g transform="translate(12.867273 634.760731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(178.605469 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(240.128906 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(303.507812 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(364.787109 0)"/>
    </g>
   </g>
   <g id="text_77">
    <!-- X -->
    <g transform="translate(629.422727 634.760731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_78">
    <!-- X -->
    <g transform="translate(925.331818 634.760731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_79">
    <!-- Recambios -->
    <g transform="translate(12.867273 650.966269) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(181.486328 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(242.765625 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(340.177734 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(403.654297 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(431.4375 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(492.619141 0)"/>
    </g>
   </g>
   <g id="text_80">
    <!-- X -->
    <g transform="translate(650.559091 650.966269) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_81">
    <!-- PedidosRecambios -->
    <g transform="translate(12.867273 667.171808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-50"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(56.677734 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(118.201172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(181.677734 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(209.460938 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(272.9375 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(334.119141 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(386.21875 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(451.201172 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(512.724609 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(567.705078 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(628.984375 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(726.396484 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(789.873047 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(817.65625 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(878.837891 0)"/>
    </g>
   </g>
   <g id="text_82">
    <!-- X -->
    <g transform="translate(1115.559091 667.171808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_83">
    <!-- X -->
    <g transform="translate(1136.695455 667.171808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_84">
    <!-- X -->
    <g transform="translate(692.831818 667.171808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_85">
    <!-- UsosRecambios -->
    <g transform="translate(12.867273 683.377346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-55"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(73.193359 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(125.292969 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(186.474609 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(238.574219 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(303.556641 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(365.080078 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(420.060547 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(481.339844 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(578.751953 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(642.228516 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(670.011719 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(731.193359 0)"/>
    </g>
   </g>
   <g id="text_86">
    <!-- X -->
    <g transform="translate(671.695455 683.377346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_87">
    <!-- X -->
    <g transform="translate(1073.286364 683.377346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_88">
    <!-- VehiculosRecambios -->
    <g transform="translate(12.867273 699.582885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-56"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(60.658203 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(122.181641 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(185.560547 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(213.34375 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(268.324219 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(331.703125 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(359.486328 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(420.667969 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(472.767578 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(537.75 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(599.273438 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(654.253906 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(715.533203 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(812.945312 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(876.421875 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(904.205078 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(965.386719 0)"/>
    </g>
   </g>
   <g id="text_89">
    <!-- X -->
    <g transform="translate(1094.422727 699.582885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_90">
    <!-- RN2_reparacion_vehiculo_con_cliente -->
    <g transform="translate(12.867273 715.677173) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-4e" d="M 628 4666 
L 1478 4666 
L 3547 763 
L 3547 4666 
L 4159 4666 
L 4159 0 
L 3309 0 
L 1241 3903 
L 1241 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-32" d="M 1228 531 
L 3431 531 
L 3431 0 
L 469 0 
L 469 531 
Q 828 903 1448 1529 
Q 2069 2156 2228 2338 
Q 2531 2678 2651 2914 
Q 2772 3150 2772 3378 
Q 2772 3750 2511 3984 
Q 2250 4219 1831 4219 
Q 1534 4219 1204 4116 
Q 875 4013 500 3803 
L 500 4441 
Q 881 4594 1212 4672 
Q 1544 4750 1819 4750 
Q 2544 4750 2975 4387 
Q 3406 4025 3406 3419 
Q 3406 3131 3298 2873 
Q 3191 2616 2906 2266 
Q 2828 2175 2409 1742 
Q 1991 1309 1228 531 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-5f" d="M 3263 -1063 
L 3263 -1509 
L -63 -1509 
L -63 -1063 
L 3263 -1063 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-32" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(296.773438 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(358.296875 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(421.773438 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(483.052734 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(524.166016 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(585.445312 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(640.425781 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(668.208984 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(729.390625 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(792.769531 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(842.769531 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(901.949219 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(963.472656 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1026.851562 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1054.634766 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1109.615234 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1172.994141 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1200.777344 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(1261.958984 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1311.958984 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1366.939453 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1428.121094 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(1491.5 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1541.5 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1596.480469 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1624.263672 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1652.046875 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1713.570312 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1776.949219 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1816.158203 0)"/>
    </g>
   </g>
   <g id="text_91">
    <!-- X -->
    <g transform="translate(291.240909 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_92">
    <!-- X -->
    <g transform="translate(988.740909 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_93">
    <!-- X -->
    <g transform="translate(523.740909 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_94">
    <!-- X -->
    <g transform="translate(566.013636 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_95">
    <!-- X -->
    <g transform="translate(608.286364 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_96">
    <!-- X -->
    <g transform="translate(904.195455 715.788423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_97">
    <!-- RN5_comerciales -->
    <g transform="translate(12.867273 731.882712) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-35" d="M 691 4666 
L 3169 4666 
L 3169 4134 
L 1269 4134 
L 1269 2991 
Q 1406 3038 1543 3061 
Q 1681 3084 1819 3084 
Q 2600 3084 3056 2656 
Q 3513 2228 3513 1497 
Q 3513 744 3044 326 
Q 2575 -91 1722 -91 
Q 1428 -91 1123 -41 
Q 819 9 494 109 
L 494 744 
Q 775 591 1075 516 
Q 1375 441 1709 441 
Q 2250 441 2565 725 
Q 2881 1009 2881 1497 
Q 2881 1984 2565 2268 
Q 2250 2553 1709 2553 
Q 1456 2553 1204 2497 
Q 953 2441 691 2322 
L 691 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-35" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(312.890625 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(374.072266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(471.484375 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(533.007812 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(571.871094 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(626.851562 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(654.634766 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(715.914062 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(743.697266 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(805.220703 0)"/>
    </g>
   </g>
   <g id="text_98">
    <!-- X -->
    <g transform="translate(312.377273 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_99">
    <!-- X -->
    <g transform="translate(354.65 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_100">
    <!-- X -->
    <g transform="translate(375.786364 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_101">
    <!-- X -->
    <g transform="translate(396.922727 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_102">
    <!-- X -->
    <g transform="translate(418.059091 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_103">
    <!-- X -->
    <g transform="translate(439.195455 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_104">
    <!-- X -->
    <g transform="translate(460.331818 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_105">
    <!-- X -->
    <g transform="translate(481.468182 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_106">
    <!-- X -->
    <g transform="translate(1263.513636 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_107">
    <!-- X -->
    <g transform="translate(1284.65 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_108">
    <!-- X -->
    <g transform="translate(1305.786364 731.993962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_109">
    <!-- RN5_gestores -->
    <g transform="translate(12.867273 747.977) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-35" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(321.386719 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(382.910156 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(435.009766 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(474.21875 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(535.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(574.263672 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(635.787109 0)"/>
    </g>
   </g>
   <g id="text_110">
    <!-- X -->
    <g transform="translate(312.377273 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_111">
    <!-- X -->
    <g transform="translate(354.65 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_112">
    <!-- X -->
    <g transform="translate(375.786364 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_113">
    <!-- X -->
    <g transform="translate(396.922727 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_114">
    <!-- X -->
    <g transform="translate(418.059091 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_115">
    <!-- X -->
    <g transform="translate(439.195455 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_116">
    <!-- X -->
    <g transform="translate(460.331818 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_117">
    <!-- X -->
    <g transform="translate(481.468182 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_118">
    <!-- X -->
    <g transform="translate(1263.513636 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_119">
    <!-- X -->
    <g transform="translate(1284.65 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_120">
    <!-- X -->
    <g transform="translate(1305.786364 748.1995) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_121">
    <!-- RN5_mecanicos -->
    <g transform="translate(12.867273 764.293788) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-35" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(355.322266 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(416.845703 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(471.826172 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(533.105469 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(596.484375 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(624.267578 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(679.248047 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(740.429688 0)"/>
    </g>
   </g>
   <g id="text_122">
    <!-- X -->
    <g transform="translate(312.377273 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_123">
    <!-- X -->
    <g transform="translate(354.65 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_124">
    <!-- X -->
    <g transform="translate(375.786364 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_125">
    <!-- X -->
    <g transform="translate(396.922727 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_126">
    <!-- X -->
    <g transform="translate(418.059091 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_127">
    <!-- X -->
    <g transform="translate(439.195455 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_128">
    <!-- X -->
    <g transform="translate(460.331818 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_129">
    <!-- X -->
    <g transform="translate(481.468182 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_130">
    <!-- X -->
    <g transform="translate(1263.513636 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_131">
    <!-- X -->
    <g transform="translate(1284.65 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_132">
    <!-- X -->
    <g transform="translate(1305.786364 764.405038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_133">
    <!-- RN6_venta_vehiculo_vendido -->
    <g transform="translate(12.867273 780.499327) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-36" d="M 2113 2584 
Q 1688 2584 1439 2293 
Q 1191 2003 1191 1497 
Q 1191 994 1439 701 
Q 1688 409 2113 409 
Q 2538 409 2786 701 
Q 3034 994 3034 1497 
Q 3034 2003 2786 2293 
Q 2538 2584 2113 2584 
z
M 3366 4563 
L 3366 3988 
Q 3128 4100 2886 4159 
Q 2644 4219 2406 4219 
Q 1781 4219 1451 3797 
Q 1122 3375 1075 2522 
Q 1259 2794 1537 2939 
Q 1816 3084 2150 3084 
Q 2853 3084 3261 2657 
Q 3669 2231 3669 1497 
Q 3669 778 3244 343 
Q 2819 -91 2113 -91 
Q 1303 -91 875 529 
Q 447 1150 447 2328 
Q 447 3434 972 4092 
Q 1497 4750 2381 4750 
Q 2619 4750 2861 4703 
Q 3103 4656 3366 4563 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-36" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(317.089844 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(378.613281 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(441.992188 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(481.201172 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(542.480469 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(592.480469 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(651.660156 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(713.183594 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(776.5625 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(804.345703 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(859.326172 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(922.705078 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(950.488281 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(1011.669922 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(1061.669922 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1120.849609 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1182.373047 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1245.751953 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1309.228516 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1337.011719 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1400.488281 0)"/>
    </g>
   </g>
   <g id="text_134">
    <!-- X -->
    <g transform="translate(946.468182 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_135">
    <!-- X -->
    <g transform="translate(291.240909 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_136">
    <!-- X -->
    <g transform="translate(988.740909 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_137">
    <!-- X -->
    <g transform="translate(523.740909 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_138">
    <!-- X -->
    <g transform="translate(566.013636 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_139">
    <!-- X -->
    <g transform="translate(587.15 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_140">
    <!-- X -->
    <g transform="translate(819.65 780.610577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_141">
    <!-- RN7_reparacion_dia_cliente -->
    <g transform="translate(12.867273 796.704865) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-37" d="M 525 4666 
L 3525 4666 
L 3525 4397 
L 1831 0 
L 1172 0 
L 2766 4134 
L 525 4134 
L 525 4666 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-4e" transform="translate(69.482422 0)"/>
     <use xlink:href="#DejaVuSans-37" transform="translate(144.287109 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(207.910156 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(257.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(296.773438 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(358.296875 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(421.773438 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(483.052734 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(524.166016 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(585.445312 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(640.425781 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(668.208984 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(729.390625 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(792.769531 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(842.769531 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(906.246094 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(934.029297 0)"/>
     <use xlink:href="#DejaVuSans-5f" transform="translate(995.308594 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1045.308594 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1100.289062 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1128.072266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1155.855469 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1217.378906 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1280.757812 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1319.966797 0)"/>
    </g>
   </g>
   <g id="text_142">
    <!-- X -->
    <g transform="translate(291.240909 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_143">
    <!-- X -->
    <g transform="translate(988.740909 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_144">
    <!-- X -->
    <g transform="translate(523.740909 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_145">
    <!-- X -->
    <g transform="translate(566.013636 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_146">
    <!-- X -->
    <g transform="translate(608.286364 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_147">
    <!-- X -->
    <g transform="translate(883.059091 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_148">
    <!-- X -->
    <g transform="translate(904.195455 796.816115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_149">
    <!-- CONSTRAINT RN8 -->
    <text x="12.867273" y="813.021654" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN8</text>
   </g>
   <g id="text_150">
    <!-- X -->
    <g transform="translate(270.104545 813.021654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_151">
    <!-- CONSTRAINT RN9 -->
    <text x="12.867273" y="829.227192" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN9</text>
   </g>
   <g id="text_152">
    <!-- X -->
    <g transform="translate(312.377273 829.227192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_153">
    <!-- CONSTRAINT RN10 -->
    <text x="12.867273" y="845.432731" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN10</text>
   </g>
   <g id="text_154">
    <!-- X -->
    <g transform="translate(312.377273 845.432731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_155">
    <!-- CONSTRAINT RN11 -->
    <text x="12.867273" y="861.638269" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN11</text>
   </g>
   <g id="text_156">
    <!-- X -->
    <g transform="translate(502.604545 861.638269) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_157">
    <!-- CONSTRAINT RN12 -->
    <text x="12.867273" y="877.843808" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN12</text>
   </g>
   <g id="text_158">
    <!-- X -->
    <g transform="translate(523.740909 877.843808) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_159">
    <!-- CONSTRAINT RN13 -->
    <text x="12.867273" y="894.049346" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN13</text>
   </g>
   <g id="text_160">
    <!-- X -->
    <g transform="translate(713.968182 894.049346) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_161">
    <!-- CONSTRAINT RN14 -->
    <text x="12.867273" y="910.254885" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN14</text>
   </g>
   <g id="text_162">
    <!-- X -->
    <g transform="translate(608.286364 910.254885) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_163">
    <!-- CONSTRAINT RN15 -->
    <text x="12.867273" y="926.460423" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN15</text>
   </g>
   <g id="text_164">
    <!-- X -->
    <g transform="translate(608.286364 926.460423) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_165">
    <!-- CONSTRAINT RN16 -->
    <text x="12.867273" y="942.665962" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN16</text>
   </g>
   <g id="text_166">
    <!-- X -->
    <g transform="translate(629.422727 942.665962) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_167">
    <!-- CONSTRAINT RN17 -->
    <text x="12.867273" y="958.8715" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN17</text>
   </g>
   <g id="text_168">
    <!-- X -->
    <g transform="translate(650.559091 958.8715) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_169">
    <!-- CONSTRAINT RN18 -->
    <text x="12.867273" y="975.077038" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN18</text>
   </g>
   <g id="text_170">
    <!-- X -->
    <g transform="translate(650.559091 975.077038) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_171">
    <!-- CONSTRAINT RN19 -->
    <text x="12.867273" y="991.282577" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN19</text>
   </g>
   <g id="text_172">
    <!-- X -->
    <g transform="translate(692.831818 991.282577) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_173">
    <!-- CONSTRAINT RN20 -->
    <text x="12.867273" y="1007.488115" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN20</text>
   </g>
   <g id="text_174">
    <!-- X -->
    <g transform="translate(671.695455 1007.488115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_175">
    <!-- X -->
    <g transform="translate(1073.286364 1007.488115) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_176">
    <!-- CONSTRAINT RN21 -->
    <text x="12.867273" y="1023.693654" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN21</text>
   </g>
   <g id="text_177">
    <!-- X -->
    <g transform="translate(587.15 1023.693654) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_178">
    <!-- CONSTRAINT RN22 -->
    <text x="12.867273" y="1039.899192" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN22</text>
   </g>
   <g id="text_179">
    <!-- X -->
    <g transform="translate(713.968182 1039.899192) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_180">
    <!-- CONSTRAINT RN23 -->
    <text x="12.867273" y="1056.104731" font-family="DejaVu Sans, sans-serif" font-size="8">CONSTRAINT RN23</text>
   </g>
   <g id="text_181">
    <!-- X -->
    <g transform="translate(692.831818 1056.104731) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-58"/>
    </g>
   </g>
   <g id="text_182">
    <!-- Usuario -->
    <g transform="translate(275.052045 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-55"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(73.193359 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(125.292969 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(188.671875 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(249.951172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(291.064453 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(318.847656 0)"/>
    </g>
   </g>
   <g id="text_183">
    <!-- Cliente -->
    <g transform="translate(296.188409 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-43"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(69.824219 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(97.607422 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(125.390625 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(186.914062 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(250.292969 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(289.501953 0)"/>
    </g>
   </g>
   <g id="text_184">
    <!-- Empleado -->
    <g transform="translate(317.324773 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(160.595703 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(224.072266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(251.855469 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(313.378906 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(374.658203 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(438.134766 0)"/>
    </g>
   </g>
   <g id="text_185">
    <!-- Administrador -->
    <g transform="translate(338.461136 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-41"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(66.658203 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(130.134766 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(227.546875 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(255.330078 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(318.708984 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(346.492188 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(398.591797 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(437.800781 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(478.914062 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(540.193359 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(603.669922 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(664.851562 0)"/>
    </g>
   </g>
   <g id="text_186">
    <!-- Comercial -->
    <g transform="translate(359.5975 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-43"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(69.824219 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(131.005859 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(228.417969 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(289.941406 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(328.804688 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(383.785156 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(411.568359 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(472.847656 0)"/>
    </g>
   </g>
   <g id="text_187">
    <!-- Gestor -->
    <g transform="translate(380.733864 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-47"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(77.490234 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(139.013672 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(191.113281 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(230.322266 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(291.503906 0)"/>
    </g>
   </g>
   <g id="text_188">
    <!-- Mecánico -->
    <g transform="translate(401.870227 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-e1" d="M 2194 1759 
Q 1497 1759 1228 1600 
Q 959 1441 959 1056 
Q 959 750 1161 570 
Q 1363 391 1709 391 
Q 2188 391 2477 730 
Q 2766 1069 2766 1631 
L 2766 1759 
L 2194 1759 
z
M 3341 1997 
L 3341 0 
L 2766 0 
L 2766 531 
Q 2569 213 2275 61 
Q 1981 -91 1556 -91 
Q 1019 -91 701 211 
Q 384 513 384 1019 
Q 384 1609 779 1909 
Q 1175 2209 1959 2209 
L 2766 2209 
L 2766 2266 
Q 2766 2663 2505 2880 
Q 2244 3097 1772 3097 
Q 1472 3097 1187 3025 
Q 903 2953 641 2809 
L 641 3341 
Q 956 3463 1253 3523 
Q 1550 3584 1831 3584 
Q 2591 3584 2966 3190 
Q 3341 2797 3341 1997 
z
M 2290 5119 
L 2912 5119 
L 1894 3944 
L 1415 3944 
L 2290 5119 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-4d"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(86.279297 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(147.802734 0)"/>
     <use xlink:href="#DejaVuSans-e1" transform="translate(202.783203 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(264.0625 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(327.441406 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(355.224609 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(410.205078 0)"/>
    </g>
   </g>
   <g id="text_189">
    <!-- Establecimiento -->
    <g transform="translate(423.006591 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.283203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(154.492188 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(215.771484 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(279.248047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(307.03125 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(368.554688 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(423.535156 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(451.318359 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(548.730469 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(576.513672 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(638.037109 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(701.416016 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(740.625 0)"/>
    </g>
   </g>
   <g id="text_190">
    <!-- PuntoDeVenta -->
    <g transform="translate(444.142955 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-50"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(58.552734 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(121.931641 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(185.310547 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(224.519531 0)"/>
     <use xlink:href="#DejaVuSans-44" transform="translate(285.701172 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(362.703125 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(424.226562 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(484.884766 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(546.408203 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(609.787109 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(648.996094 0)"/>
    </g>
   </g>
   <g id="text_191">
    <!-- Gestoría -->
    <g transform="translate(465.279318 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-ed" d="M 1322 5119 
L 1944 5119 
L 926 3944 
L 447 3944 
L 1322 5119 
z
M 603 3500 
L 1178 3500 
L 1178 0 
L 603 0 
L 603 3500 
z
M 891 3584 
L 891 3584 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-47"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(77.490234 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(139.013672 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(191.113281 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(230.322266 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(291.503906 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(332.617188 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(360.400391 0)"/>
    </g>
   </g>
   <g id="text_192">
    <!-- Taller -->
    <g transform="translate(486.415682 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(44.583984 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(105.863281 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(133.646484 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(161.429688 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(222.953125 0)"/>
    </g>
   </g>
   <g id="text_193">
    <!-- Horario -->
    <g transform="translate(507.552045 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-48"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(75.195312 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(136.376953 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(177.490234 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(238.769531 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(279.882812 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(307.666016 0)"/>
    </g>
   </g>
   <g id="text_194">
    <!-- Vehículo -->
    <g transform="translate(528.688409 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-56"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(60.658203 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(122.181641 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(185.560547 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(213.34375 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(268.324219 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(331.703125 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(359.486328 0)"/>
    </g>
   </g>
   <g id="text_195">
    <!-- Foto -->
    <g transform="translate(549.824773 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-46"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(53.894531 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.076172 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(154.285156 0)"/>
    </g>
   </g>
   <g id="text_196">
    <!-- Servicio -->
    <g transform="translate(570.961136 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-53"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(125 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(166.113281 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(225.292969 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(253.076172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(308.056641 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(335.839844 0)"/>
    </g>
   </g>
   <g id="text_197">
    <!-- Venta -->
    <g transform="translate(592.0975 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-56"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(60.658203 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(122.181641 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(185.560547 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(224.769531 0)"/>
    </g>
   </g>
   <g id="text_198">
    <!-- Reparación -->
    <g transform="translate(613.393864 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-f3" d="M 1959 3097 
Q 1497 3097 1228 2736 
Q 959 2375 959 1747 
Q 959 1119 1226 758 
Q 1494 397 1959 397 
Q 2419 397 2687 759 
Q 2956 1122 2956 1747 
Q 2956 2369 2687 2733 
Q 2419 3097 1959 3097 
z
M 1959 3584 
Q 2709 3584 3137 3096 
Q 3566 2609 3566 1747 
Q 3566 888 3137 398 
Q 2709 -91 1959 -91 
Q 1206 -91 779 398 
Q 353 888 353 1747 
Q 353 2609 779 3096 
Q 1206 3584 1959 3584 
z
M 2394 5119 
L 3016 5119 
L 1998 3944 
L 1519 3944 
L 2394 5119 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(189.982422 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(251.261719 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(292.375 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(353.654297 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(408.634766 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(436.417969 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(497.599609 0)"/>
    </g>
   </g>
   <g id="text_199">
    <!-- Reseña -->
    <g transform="translate(634.370227 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-f1" d="M 3513 2113 
L 3513 0 
L 2938 0 
L 2938 2094 
Q 2938 2591 2744 2837 
Q 2550 3084 2163 3084 
Q 1697 3084 1428 2787 
Q 1159 2491 1159 1978 
L 1159 0 
L 581 0 
L 581 3500 
L 1159 3500 
L 1159 2956 
Q 1366 3272 1645 3428 
Q 1925 3584 2291 3584 
Q 2894 3584 3203 3211 
Q 3513 2838 3513 2113 
z
M 2060 4281 
L 1881 4453 
Q 1813 4516 1761 4545 
Q 1710 4575 1669 4575 
Q 1550 4575 1494 4461 
Q 1438 4347 1431 4091 
L 1041 4091 
Q 1047 4513 1206 4742 
Q 1366 4972 1650 4972 
Q 1769 4972 1869 4928 
Q 1969 4884 2085 4781 
L 2263 4609 
Q 2331 4547 2383 4517 
Q 2435 4488 2475 4488 
Q 2594 4488 2650 4602 
Q 2706 4716 2713 4972 
L 3103 4972 
Q 3097 4550 2937 4320 
Q 2778 4091 2494 4091 
Q 2375 4091 2275 4134 
Q 2175 4178 2060 4281 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(178.605469 0)"/>
     <use xlink:href="#DejaVuSans-f1" transform="translate(240.128906 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(303.507812 0)"/>
    </g>
   </g>
   <g id="text_200">
    <!-- Recambio -->
    <g transform="translate(655.506591 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-52"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(64.982422 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(126.505859 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(181.486328 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(242.765625 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(340.177734 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(403.654297 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(431.4375 0)"/>
    </g>
   </g>
   <g id="text_201">
    <!-- UsoRecambio -->
    <g transform="translate(676.642955 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-55"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(73.193359 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(125.292969 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(186.474609 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(251.457031 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(312.980469 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(367.960938 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(429.240234 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(526.652344 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(590.128906 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(617.912109 0)"/>
    </g>
   </g>
   <g id="text_202">
    <!-- PedidoRecambio -->
    <g transform="translate(697.779318 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-50"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(56.677734 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(118.201172 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(181.677734 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(209.460938 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(272.9375 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(334.119141 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(399.101562 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(460.625 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(515.605469 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(576.884766 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(674.296875 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(737.773438 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(765.556641 0)"/>
    </g>
   </g>
   <g id="text_203">
    <!-- Seguro -->
    <g transform="translate(718.915682 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-53"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(125 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(188.476562 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(251.855469 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(290.71875 0)"/>
    </g>
   </g>
   <g id="text_204">
    <!-- TipoReparación -->
    <g transform="translate(740.212045 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(57.958984 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(85.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(149.21875 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(210.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(275.382812 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(336.90625 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(400.382812 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(461.662109 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(502.775391 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(564.054688 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(619.035156 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(646.818359 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(708 0)"/>
    </g>
   </g>
   <g id="text_205">
    <!-- TipoVenta -->
    <g transform="translate(761.188409 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(57.958984 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(85.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(149.21875 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(210.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(271.058594 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(332.582031 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(395.960938 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(435.169922 0)"/>
    </g>
   </g>
   <g id="text_206">
    <!-- TipoVehículo -->
    <g transform="translate(782.484773 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(57.958984 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(85.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(149.21875 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(210.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(271.058594 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(332.582031 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(395.960938 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(423.744141 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(478.724609 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(542.103516 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(569.886719 0)"/>
    </g>
   </g>
   <g id="text_207">
    <!-- TipoCombustible -->
    <g transform="translate(803.461136 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(57.958984 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(85.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(149.21875 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(210.400391 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(280.224609 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(341.40625 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(438.818359 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(502.294922 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(565.673828 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(617.773438 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(656.982422 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(684.765625 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(748.242188 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(776.025391 0)"/>
    </g>
   </g>
   <g id="text_208">
    <!-- EstadoVehículo -->
    <g transform="translate(824.5975 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.283203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(154.492188 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(215.771484 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(279.248047 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(340.429688 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(401.087891 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(462.611328 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(525.990234 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(553.773438 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(608.753906 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(672.132812 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(699.916016 0)"/>
    </g>
   </g>
   <g id="text_209">
    <!-- SistemaPagos -->
    <g transform="translate(845.733864 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-53"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(91.259766 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(143.359375 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(182.568359 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(244.091797 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(341.503906 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(402.783203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(458.585938 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(519.865234 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(583.341797 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(644.523438 0)"/>
    </g>
   </g>
   <g id="text_210">
    <!-- TipoSeguro -->
    <g transform="translate(866.870227 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-54"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(57.958984 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(85.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(149.21875 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(210.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(273.876953 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(335.400391 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(398.876953 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(462.255859 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(501.119141 0)"/>
    </g>
   </g>
   <g id="text_211">
    <!-- EstadoReparación -->
    <g transform="translate(888.166591 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-45"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(63.183594 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(115.283203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(154.492188 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(215.771484 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(279.248047 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(340.429688 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(405.412109 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(466.935547 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(530.412109 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(591.691406 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(632.804688 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(694.083984 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(749.064453 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(776.847656 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(838.029297 0)"/>
    </g>
   </g>
   <g id="text_212">
    <!-- tiene (Cliente–Vehículo) -->
    <g transform="translate(909.142955 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-20" transform="scale(0.015625)"/>
      <path id="DejaVuSans-28" d="M 1984 4856 
Q 1566 4138 1362 3434 
Q 1159 2731 1159 2009 
Q 1159 1288 1364 580 
Q 1569 -128 1984 -844 
L 1484 -844 
Q 1016 -109 783 600 
Q 550 1309 550 2009 
Q 550 2706 781 3412 
Q 1013 4119 1484 4856 
L 1984 4856 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-2013" d="M 313 1978 
L 2888 1978 
L 2888 1528 
L 313 1528 
L 313 1978 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-29" d="M 513 4856 
L 1013 4856 
Q 1481 4119 1714 3412 
Q 1947 2706 1947 2009 
Q 1947 1309 1714 600 
Q 1481 -109 1013 -844 
L 513 -844 
Q 928 -128 1133 580 
Q 1338 1288 1338 2009 
Q 1338 2731 1133 3434 
Q 928 4138 513 4856 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(66.992188 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(128.515625 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(191.894531 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(253.417969 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(285.205078 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(324.21875 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(394.042969 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(421.826172 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(449.609375 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(511.132812 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(574.511719 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(613.720703 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(675.244141 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(725.244141 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(785.902344 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(847.425781 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(910.804688 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(938.587891 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(993.568359 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1056.947266 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1084.730469 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1145.912109 0)"/>
    </g>
   </g>
   <g id="text_213">
    <!-- valora (Cliente–Servicio) [Reseña] -->
    <g transform="translate(930.279318 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-5b" d="M 550 4863 
L 1875 4863 
L 1875 4416 
L 1125 4416 
L 1125 -397 
L 1875 -397 
L 1875 -844 
L 550 -844 
L 550 4863 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-5d" d="M 1947 4863 
L 1947 -844 
L 622 -844 
L 622 -397 
L 1369 -397 
L 1369 4416 
L 622 4416 
L 622 4863 
L 1947 4863 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-76"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(59.179688 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(120.458984 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(148.242188 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(209.423828 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(250.537109 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(311.816406 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(343.603516 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(382.617188 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(452.441406 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(480.224609 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(508.007812 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(569.53125 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(632.910156 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(672.119141 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(733.642578 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(783.642578 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(847.119141 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(908.642578 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(949.755859 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1008.935547 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1036.71875 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1091.699219 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1119.482422 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1180.664062 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1219.677734 0)"/>
     <use xlink:href="#DejaVuSans-5b" transform="translate(1251.464844 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(1290.478516 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1355.460938 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(1416.984375 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1469.083984 0)"/>
     <use xlink:href="#DejaVuSans-f1" transform="translate(1530.607422 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1593.986328 0)"/>
     <use xlink:href="#DejaVuSans-5d" transform="translate(1655.265625 0)"/>
    </g>
   </g>
   <g id="text_214">
    <!-- comprador (Cliente–Venta) -->
    <g transform="translate(951.415682 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-63"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(54.980469 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(116.162109 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(213.574219 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(277.050781 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(318.164062 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(379.443359 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(442.919922 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(504.101562 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(545.214844 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(577.001953 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(616.015625 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(685.839844 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(713.623047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(741.40625 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(802.929688 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(866.308594 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(905.517578 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(967.041016 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(1017.041016 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1077.699219 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1139.222656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1202.601562 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1241.810547 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1303.089844 0)"/>
    </g>
   </g>
   <g id="text_215">
    <!-- vendedor (Cliente–Venta) -->
    <g transform="translate(972.552045 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-76"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(59.179688 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(120.703125 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(184.082031 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(247.558594 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(309.082031 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(372.558594 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(433.740234 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(474.853516 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(506.640625 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(545.654297 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(615.478516 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(643.261719 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(671.044922 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(732.568359 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(795.947266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(835.15625 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(896.679688 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(946.679688 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1007.337891 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1068.861328 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1132.240234 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1171.449219 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1232.728516 0)"/>
    </g>
   </g>
   <g id="text_216">
    <!-- seLeRealiza (Vehículo–Servicio) -->
    <g transform="translate(993.688409 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-4c" d="M 628 4666 
L 1259 4666 
L 1259 531 
L 3531 531 
L 3531 0 
L 628 0 
L 628 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-7a" d="M 353 3500 
L 3084 3500 
L 3084 2975 
L 922 459 
L 3084 459 
L 3084 0 
L 275 0 
L 275 525 
L 2438 3041 
L 353 3041 
L 353 3500 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-73"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(52.099609 0)"/>
     <use xlink:href="#DejaVuSans-4c" transform="translate(113.623047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(167.585938 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(229.109375 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(294.091797 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(355.615234 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(416.894531 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(444.677734 0)"/>
     <use xlink:href="#DejaVuSans-7a" transform="translate(472.460938 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(524.951172 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(586.230469 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(618.017578 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(657.03125 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(717.689453 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(779.212891 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(842.591797 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(870.375 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(925.355469 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(988.734375 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1016.517578 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1077.699219 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(1127.699219 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1191.175781 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1252.699219 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(1293.8125 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1352.992188 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1380.775391 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1435.755859 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1463.539062 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1524.720703 0)"/>
    </g>
   </g>
   <g id="text_217">
    <!-- registra (Comercial–Venta) -->
    <g transform="translate(1014.824773 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-72"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(38.863281 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(100.386719 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(163.863281 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(191.646484 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(243.746094 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(282.955078 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(324.068359 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(385.347656 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(417.134766 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(456.148438 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(525.972656 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(587.154297 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(684.566406 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(746.089844 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(784.953125 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(839.933594 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(867.716797 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(928.996094 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(956.779297 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(1006.779297 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1067.4375 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1128.960938 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1192.339844 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1231.548828 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1292.828125 0)"/>
    </g>
   </g>
   <g id="text_218">
    <!-- realiza (Mecánico–Reparación) -->
    <g transform="translate(1036.121136 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-72"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(38.863281 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(100.386719 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(161.666016 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(189.449219 0)"/>
     <use xlink:href="#DejaVuSans-7a" transform="translate(217.232422 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(269.722656 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(331.001953 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(362.789062 0)"/>
     <use xlink:href="#DejaVuSans-4d" transform="translate(401.802734 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(488.082031 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(549.605469 0)"/>
     <use xlink:href="#DejaVuSans-e1" transform="translate(604.585938 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(665.865234 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(729.244141 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(757.027344 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(812.007812 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(873.189453 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(923.189453 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(988.171875 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(1049.695312 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1113.171875 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1174.451172 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1215.564453 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1276.84375 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1331.824219 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(1359.607422 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1420.789062 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1484.167969 0)"/>
    </g>
   </g>
   <g id="text_219">
    <!-- seRealizaEn (Reparación–Taller) -->
    <g transform="translate(1057.2575 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-73"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(52.099609 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(113.623047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(178.605469 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(240.128906 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(301.408203 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(329.191406 0)"/>
     <use xlink:href="#DejaVuSans-7a" transform="translate(356.974609 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(409.464844 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(470.744141 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(533.927734 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(597.306641 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(629.09375 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(668.107422 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(733.089844 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(794.613281 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(858.089844 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(919.369141 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(960.482422 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1021.761719 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1076.742188 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(1104.525391 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1165.707031 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1229.085938 0)"/>
     <use xlink:href="#DejaVuSans-54" transform="translate(1279.085938 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1323.669922 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1384.949219 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1412.732422 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1440.515625 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1502.039062 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1543.152344 0)"/>
    </g>
   </g>
   <g id="text_220">
    <!-- necesita (Reparación–Recambio) [UsoRecambio] -->
    <g transform="translate(1078.393864 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-6e"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.378906 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(124.902344 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(179.882812 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(241.40625 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(293.505859 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(321.289062 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(360.498047 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(421.777344 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(453.564453 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(492.578125 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(557.560547 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(619.083984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(682.560547 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(743.839844 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(784.953125 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(846.232422 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(901.212891 0)"/>
     <use xlink:href="#DejaVuSans-f3" transform="translate(928.996094 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(990.177734 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1053.556641 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(1103.556641 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1168.539062 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1230.0625 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1285.042969 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1346.322266 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(1443.734375 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1507.210938 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1534.994141 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1596.175781 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1635.189453 0)"/>
     <use xlink:href="#DejaVuSans-5b" transform="translate(1666.976562 0)"/>
     <use xlink:href="#DejaVuSans-55" transform="translate(1705.990234 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(1779.183594 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1831.283203 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(1892.464844 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1957.447266 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(2018.970703 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(2073.951172 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(2135.230469 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(2232.642578 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(2296.119141 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(2323.902344 0)"/>
     <use xlink:href="#DejaVuSans-5d" transform="translate(2385.083984 0)"/>
    </g>
   </g>
   <g id="text_221">
    <!-- esCompatibleCon (Recambio–Vehículo) -->
    <g transform="translate(1099.530227 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-65"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(61.523438 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(113.623047 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(183.447266 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(244.628906 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(342.041016 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(405.517578 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(466.796875 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(506.005859 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(533.789062 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(597.265625 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(625.048828 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(686.572266 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(756.396484 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(817.578125 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(880.957031 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(912.744141 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(951.757812 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1016.740234 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1078.263672 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1133.244141 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1194.523438 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(1291.935547 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1355.412109 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1383.195312 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1444.376953 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(1494.376953 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1555.035156 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(1616.558594 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(1679.9375 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1707.720703 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1762.701172 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1826.080078 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1853.863281 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1915.044922 0)"/>
    </g>
   </g>
   <g id="text_222">
    <!-- esPedidoEn (Recambio–PedidoRecambio) -->
    <g transform="translate(1120.506591 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-65"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(61.523438 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(113.623047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(170.300781 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(231.824219 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(295.300781 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(323.083984 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(386.560547 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(447.742188 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(510.925781 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(574.304688 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(606.091797 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(645.105469 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(710.087891 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(771.611328 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(826.591797 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(887.871094 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(985.283203 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1048.759766 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1076.542969 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1137.724609 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(1187.724609 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1244.402344 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1305.925781 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1369.402344 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1397.185547 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1460.662109 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(1521.84375 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1586.826172 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1648.349609 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1703.330078 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1764.609375 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(1862.021484 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1925.498047 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1953.28125 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(2014.462891 0)"/>
    </g>
   </g>
   <g id="text_223">
    <!-- pide (Mecánico–PedidoRecambio) -->
    <g transform="translate(1141.802955 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-70"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(91.259766 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(154.736328 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(216.259766 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(248.046875 0)"/>
     <use xlink:href="#DejaVuSans-4d" transform="translate(287.060547 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(373.339844 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(434.863281 0)"/>
     <use xlink:href="#DejaVuSans-e1" transform="translate(489.84375 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(551.123047 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(614.501953 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(642.285156 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(697.265625 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(758.447266 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(808.447266 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(865.125 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(926.648438 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(990.125 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1017.908203 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1081.384766 0)"/>
     <use xlink:href="#DejaVuSans-52" transform="translate(1142.566406 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1207.548828 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1269.072266 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1324.052734 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1385.332031 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(1482.744141 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1546.220703 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1574.003906 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1635.185547 0)"/>
    </g>
   </g>
   <g id="text_224">
    <!-- gestiona (Gestoría–Seguro) -->
    <g transform="translate(1162.939318 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-67"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(125 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(177.099609 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(216.308594 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(244.091797 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(305.273438 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(368.652344 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(429.931641 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(461.71875 0)"/>
     <use xlink:href="#DejaVuSans-47" transform="translate(500.732422 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(578.222656 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(639.746094 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(691.845703 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(731.054688 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(792.236328 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(833.349609 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(861.132812 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(922.412109 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(972.412109 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1035.888672 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(1097.412109 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1160.888672 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1224.267578 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1263.130859 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1324.3125 0)"/>
    </g>
   </g>
   <g id="text_225">
    <!-- tiene (Vehículo–Seguro) -->
    <g transform="translate(1184.075682 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(66.992188 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(128.515625 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(191.894531 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(253.417969 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(285.205078 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(324.21875 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(384.876953 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(446.400391 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(509.779297 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(537.5625 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(592.542969 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(655.921875 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(683.705078 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(744.886719 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(794.886719 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(858.363281 0)"/>
     <use xlink:href="#DejaVuSans-67" transform="translate(919.886719 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(983.363281 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1046.742188 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1085.605469 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1146.787109 0)"/>
    </g>
   </g>
   <g id="text_226">
    <!-- posee (Vehículo–Foto) -->
    <g transform="translate(1205.212045 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-70"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(63.476562 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(124.658203 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(176.757812 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(238.28125 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(299.804688 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(331.591797 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(370.605469 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(431.263672 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(492.787109 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(556.166016 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(583.949219 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(638.929688 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(702.308594 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(730.091797 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(791.273438 0)"/>
     <use xlink:href="#DejaVuSans-46" transform="translate(841.273438 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(895.167969 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(956.349609 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(995.558594 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1056.740234 0)"/>
    </g>
   </g>
   <g id="text_227">
    <!-- exhibe (PuntoDeVenta–Vehículo) -->
    <g transform="translate(1226.188409 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-78" d="M 3513 3500 
L 2247 1797 
L 3578 0 
L 2900 0 
L 1881 1375 
L 863 0 
L 184 0 
L 1544 1831 
L 300 3500 
L 978 3500 
L 1906 2253 
L 2834 3500 
L 3513 3500 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-65"/>
     <use xlink:href="#DejaVuSans-78" transform="translate(59.773438 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(118.953125 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(182.332031 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(210.115234 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(273.591797 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(335.115234 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(366.902344 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(405.916016 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(464.46875 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(527.847656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(591.226562 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(630.435547 0)"/>
     <use xlink:href="#DejaVuSans-44" transform="translate(691.617188 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(768.619141 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(830.142578 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(890.800781 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(952.324219 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1015.703125 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1054.912109 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1116.191406 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(1166.191406 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1226.849609 0)"/>
     <use xlink:href="#DejaVuSans-68" transform="translate(1288.373047 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(1351.751953 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1379.535156 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1434.515625 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1497.894531 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1525.677734 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1586.859375 0)"/>
    </g>
   </g>
   <g id="text_228">
    <!-- tiene (Establecimiento–Horario) -->
    <g transform="translate(1247.324773 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(66.992188 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(128.515625 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(191.894531 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(253.417969 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(285.205078 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(324.21875 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(387.402344 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(439.501953 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(478.710938 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(539.990234 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(603.466797 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(631.25 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(692.773438 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(747.753906 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(775.537109 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(872.949219 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(900.732422 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(962.255859 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1025.634766 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1064.84375 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1126.025391 0)"/>
     <use xlink:href="#DejaVuSans-48" transform="translate(1176.025391 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1251.220703 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1312.402344 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1353.515625 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1414.794922 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1455.908203 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1483.691406 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1544.873047 0)"/>
    </g>
   </g>
   <g id="text_229">
    <!-- trabajaEn (Mecánico–Taller) -->
    <g transform="translate(1268.621136 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-6a" d="M 603 3500 
L 1178 3500 
L 1178 -63 
Q 1178 -731 923 -1031 
Q 669 -1331 103 -1331 
L -116 -1331 
L -116 -844 
L 38 -844 
Q 366 -844 484 -692 
Q 603 -541 603 -63 
L 603 3500 
z
M 603 4863 
L 1178 4863 
L 1178 4134 
L 603 4134 
L 603 4863 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(80.322266 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(141.601562 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(205.078125 0)"/>
     <use xlink:href="#DejaVuSans-6a" transform="translate(266.357422 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(294.140625 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(355.419922 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(418.603516 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(481.982422 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(513.769531 0)"/>
     <use xlink:href="#DejaVuSans-4d" transform="translate(552.783203 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(639.0625 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(700.585938 0)"/>
     <use xlink:href="#DejaVuSans-e1" transform="translate(755.566406 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(816.845703 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(880.224609 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(908.007812 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(962.988281 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1024.169922 0)"/>
     <use xlink:href="#DejaVuSans-54" transform="translate(1074.169922 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1118.753906 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1180.033203 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1207.816406 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1235.599609 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1297.123047 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1338.236328 0)"/>
    </g>
   </g>
   <g id="text_230">
    <!-- trabajaEn (Comercial–PuntoDeVenta) -->
    <g transform="translate(1289.5975 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(80.322266 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(141.601562 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(205.078125 0)"/>
     <use xlink:href="#DejaVuSans-6a" transform="translate(266.357422 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(294.140625 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(355.419922 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(418.603516 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(481.982422 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(513.769531 0)"/>
     <use xlink:href="#DejaVuSans-43" transform="translate(552.783203 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(622.607422 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(683.789062 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(781.201172 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(842.724609 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(881.587891 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(936.568359 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(964.351562 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1025.630859 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(1053.414062 0)"/>
     <use xlink:href="#DejaVuSans-50" transform="translate(1103.414062 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1161.966797 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1225.345703 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1288.724609 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1327.933594 0)"/>
     <use xlink:href="#DejaVuSans-44" transform="translate(1389.115234 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1466.117188 0)"/>
     <use xlink:href="#DejaVuSans-56" transform="translate(1527.640625 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1588.298828 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1649.822266 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1713.201172 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1752.410156 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1813.689453 0)"/>
    </g>
   </g>
   <g id="text_231">
    <!-- trabajaEn (Gestor–Gestoría) -->
    <g transform="translate(1310.893864 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-74"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(39.208984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(80.322266 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(141.601562 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(205.078125 0)"/>
     <use xlink:href="#DejaVuSans-6a" transform="translate(266.357422 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(294.140625 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(355.419922 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(418.603516 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(481.982422 0)"/>
     <use xlink:href="#DejaVuSans-28" transform="translate(513.769531 0)"/>
     <use xlink:href="#DejaVuSans-47" transform="translate(552.783203 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(630.273438 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(691.796875 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(743.896484 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(783.105469 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(844.287109 0)"/>
     <use xlink:href="#DejaVuSans-2013" transform="translate(885.400391 0)"/>
     <use xlink:href="#DejaVuSans-47" transform="translate(935.400391 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1012.890625 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(1074.414062 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1126.513672 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1165.722656 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1226.904297 0)"/>
     <use xlink:href="#DejaVuSans-ed" transform="translate(1268.017578 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1295.800781 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1357.080078 0)"/>
    </g>
   </g>
   <g id="text_232">
    <!-- (completa, disjunta) Usuario -->
    <g transform="translate(1331.870227 328.699385) rotate(-90) scale(0.08 -0.08)">
     <defs>
      <path id="DejaVuSans-2c" d="M 750 794 
L 1409 794 
L 1409 256 
L 897 -744 
L 494 -744 
L 750 256 
L 750 794 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-28"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(39.013672 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(93.994141 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(155.175781 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(252.587891 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(316.064453 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(343.847656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(405.371094 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(444.580078 0)"/>
     <use xlink:href="#DejaVuSans-2c" transform="translate(505.859375 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(537.646484 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(569.433594 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(632.910156 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(660.693359 0)"/>
     <use xlink:href="#DejaVuSans-6a" transform="translate(712.792969 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(740.576172 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(803.955078 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(867.333984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(906.542969 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(967.822266 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1006.835938 0)"/>
     <use xlink:href="#DejaVuSans-55" transform="translate(1038.623047 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(1111.816406 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(1163.916016 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1227.294922 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1288.574219 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1329.6875 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1357.470703 0)"/>
    </g>
   </g>
   <g id="text_233">
    <!-- (completa, solapada) Empleado -->
    <g transform="translate(1353.006591 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-28"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(39.013672 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(93.994141 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(155.175781 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(252.587891 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(316.064453 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(343.847656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(405.371094 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(444.580078 0)"/>
     <use xlink:href="#DejaVuSans-2c" transform="translate(505.859375 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(537.646484 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(569.433594 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(621.533203 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(682.714844 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(710.498047 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(771.777344 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(835.253906 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(896.533203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(960.009766 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1021.289062 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1060.302734 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(1092.089844 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1155.273438 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(1252.685547 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1316.162109 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1343.945312 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1405.46875 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(1466.748047 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1530.224609 0)"/>
    </g>
   </g>
   <g id="text_234">
    <!-- (completa, solapada) Establecimiento -->
    <g transform="translate(1374.142955 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-28"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(39.013672 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(93.994141 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(155.175781 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(252.587891 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(316.064453 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(343.847656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(405.371094 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(444.580078 0)"/>
     <use xlink:href="#DejaVuSans-2c" transform="translate(505.859375 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(537.646484 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(569.433594 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(621.533203 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(682.714844 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(710.498047 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(771.777344 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(835.253906 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(896.533203 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(960.009766 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(1021.289062 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1060.302734 0)"/>
     <use xlink:href="#DejaVuSans-45" transform="translate(1092.089844 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(1155.273438 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1207.373047 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(1246.582031 0)"/>
     <use xlink:href="#DejaVuSans-62" transform="translate(1307.861328 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(1371.337891 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1399.121094 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1460.644531 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1515.625 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(1543.408203 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1640.820312 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1668.603516 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(1730.126953 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(1793.505859 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1832.714844 0)"/>
    </g>
   </g>
   <g id="text_235">
    <!-- (completa, disjunta) Servicio -->
    <g transform="translate(1395.279318 328.699385) rotate(-90) scale(0.08 -0.08)">
     <use xlink:href="#DejaVuSans-28"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(39.013672 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(93.994141 0)"/>
     <use xlink:href="#DejaVuSans-6d" transform="translate(155.175781 0)"/>
     <use xlink:href="#DejaVuSans-70" transform="translate(252.587891 0)"/>
     <use xlink:href="#DejaVuSans-6c" transform="translate(316.064453 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(343.847656 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(405.371094 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(444.580078 0)"/>
     <use xlink:href="#DejaVuSans-2c" transform="translate(505.859375 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(537.646484 0)"/>
     <use xlink:href="#DejaVuSans-64" transform="translate(569.433594 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(632.910156 0)"/>
     <use xlink:href="#DejaVuSans-73" transform="translate(660.693359 0)"/>
     <use xlink:href="#DejaVuSans-6a" transform="translate(712.792969 0)"/>
     <use xlink:href="#DejaVuSans-75" transform="translate(740.576172 0)"/>
     <use xlink:href="#DejaVuSans-6e" transform="translate(803.955078 0)"/>
     <use xlink:href="#DejaVuSans-74" transform="translate(867.333984 0)"/>
     <use xlink:href="#DejaVuSans-61" transform="translate(906.542969 0)"/>
     <use xlink:href="#DejaVuSans-29" transform="translate(967.822266 0)"/>
     <use xlink:href="#DejaVuSans-20" transform="translate(1006.835938 0)"/>
     <use xlink:href="#DejaVuSans-53" transform="translate(1038.623047 0)"/>
     <use xlink:href="#DejaVuSans-65" transform="translate(1102.099609 0)"/>
     <use xlink:href="#DejaVuSans-72" transform="translate(1163.623047 0)"/>
     <use xlink:href="#DejaVuSans-76" transform="translate(1204.736328 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1263.916016 0)"/>
     <use xlink:href="#DejaVuSans-63" transform="translate(1291.699219 0)"/>
     <use xlink:href="#DejaVuSans-69" transform="translate(1346.679688 0)"/>
     <use xlink:href="#DejaVuSans-6f" transform="translate(1374.462891 0)"/>
    </g>
   </g>
   <g id="text_236">
    <!-- Entidades -->
    <g transform="translate(464.000426 27.880851) scale(0.11 -0.11)">
     <defs>
      <path id="DejaVuSans-Bold-45" d="M 588 4666 
L 3834 4666 
L 3834 3756 
L 1791 3756 
L 1791 2888 
L 3713 2888 
L 3713 1978 
L 1791 1978 
L 1791 909 
L 3903 909 
L 3903 0 
L 588 0 
L 588 4666 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-6e" d="M 4056 2131 
L 4056 0 
L 2931 0 
L 2931 347 
L 2931 1631 
Q 2931 2084 2911 2256 
Q 2891 2428 2841 2509 
Q 2775 2619 2662 2680 
Q 2550 2741 2406 2741 
Q 2056 2741 1856 2470 
Q 1656 2200 1656 1722 
L 1656 0 
L 538 0 
L 538 3500 
L 1656 3500 
L 1656 2988 
Q 1909 3294 2193 3439 
Q 2478 3584 2822 3584 
Q 3428 3584 3742 3212 
Q 4056 2841 4056 2131 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-74" d="M 1759 4494 
L 1759 3500 
L 2913 3500 
L 2913 2700 
L 1759 2700 
L 1759 1216 
Q 1759 972 1856 886 
Q 1953 800 2241 800 
L 2816 800 
L 2816 0 
L 1856 0 
Q 1194 0 917 276 
Q 641 553 641 1216 
L 641 2700 
L 84 2700 
L 84 3500 
L 641 3500 
L 641 4494 
L 1759 4494 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-69" d="M 538 3500 
L 1656 3500 
L 1656 0 
L 538 0 
L 538 3500 
z
M 538 4863 
L 1656 4863 
L 1656 3950 
L 538 3950 
L 538 4863 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-64" d="M 2919 2988 
L 2919 4863 
L 4044 4863 
L 4044 0 
L 2919 0 
L 2919 506 
Q 2688 197 2409 53 
Q 2131 -91 1766 -91 
Q 1119 -91 703 423 
Q 288 938 288 1747 
Q 288 2556 703 3070 
Q 1119 3584 1766 3584 
Q 2128 3584 2408 3439 
Q 2688 3294 2919 2988 
z
M 2181 722 
Q 2541 722 2730 984 
Q 2919 1247 2919 1747 
Q 2919 2247 2730 2509 
Q 2541 2772 2181 2772 
Q 1825 2772 1636 2509 
Q 1447 2247 1447 1747 
Q 1447 1247 1636 984 
Q 1825 722 2181 722 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-61" d="M 2106 1575 
Q 1756 1575 1579 1456 
Q 1403 1338 1403 1106 
Q 1403 894 1545 773 
Q 1688 653 1941 653 
Q 2256 653 2472 879 
Q 2688 1106 2688 1447 
L 2688 1575 
L 2106 1575 
z
M 3816 1997 
L 3816 0 
L 2688 0 
L 2688 519 
Q 2463 200 2181 54 
Q 1900 -91 1497 -91 
Q 953 -91 614 226 
Q 275 544 275 1050 
Q 275 1666 698 1953 
Q 1122 2241 2028 2241 
L 2688 2241 
L 2688 2328 
Q 2688 2594 2478 2717 
Q 2269 2841 1825 2841 
Q 1466 2841 1156 2769 
Q 847 2697 581 2553 
L 581 3406 
Q 941 3494 1303 3539 
Q 1666 3584 2028 3584 
Q 2975 3584 3395 3211 
Q 3816 2838 3816 1997 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-65" d="M 4031 1759 
L 4031 1441 
L 1416 1441 
Q 1456 1047 1700 850 
Q 1944 653 2381 653 
Q 2734 653 3104 758 
Q 3475 863 3866 1075 
L 3866 213 
Q 3469 63 3072 -14 
Q 2675 -91 2278 -91 
Q 1328 -91 801 392 
Q 275 875 275 1747 
Q 275 2603 792 3093 
Q 1309 3584 2216 3584 
Q 3041 3584 3536 3087 
Q 4031 2591 4031 1759 
z
M 2881 2131 
Q 2881 2450 2695 2645 
Q 2509 2841 2209 2841 
Q 1884 2841 1681 2658 
Q 1478 2475 1428 2131 
L 2881 2131 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-73" d="M 3272 3391 
L 3272 2541 
Q 2913 2691 2578 2766 
Q 2244 2841 1947 2841 
Q 1628 2841 1473 2761 
Q 1319 2681 1319 2516 
Q 1319 2381 1436 2309 
Q 1553 2238 1856 2203 
L 2053 2175 
Q 2913 2066 3209 1816 
Q 3506 1566 3506 1031 
Q 3506 472 3093 190 
Q 2681 -91 1863 -91 
Q 1516 -91 1145 -36 
Q 775 19 384 128 
L 384 978 
Q 719 816 1070 734 
Q 1422 653 1784 653 
Q 2113 653 2278 743 
Q 2444 834 2444 1013 
Q 2444 1163 2330 1236 
Q 2216 1309 1875 1350 
L 1678 1375 
Q 931 1469 631 1722 
Q 331 1975 331 2491 
Q 331 3047 712 3315 
Q 1094 3584 1881 3584 
Q 2191 3584 2531 3537 
Q 2872 3491 3272 3391 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-Bold-45"/>
     <use xlink:href="#DejaVuSans-Bold-6e" transform="translate(68.310547 0)"/>
     <use xlink:href="#DejaVuSans-Bold-74" transform="translate(139.501953 0)"/>
     <use xlink:href="#DejaVuSans-Bold-69" transform="translate(187.304688 0)"/>
     <use xlink:href="#DejaVuSans-Bold-64" transform="translate(221.582031 0)"/>
     <use xlink:href="#DejaVuSans-Bold-61" transform="translate(293.164062 0)"/>
     <use xlink:href="#DejaVuSans-Bold-64" transform="translate(360.644531 0)"/>
     <use xlink:href="#DejaVuSans-Bold-65" transform="translate(432.226562 0)"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(500.048828 0)"/>
    </g>
   </g>
   <g id="text_237">
    <!-- Enumerados -->
    <g transform="translate(773.359631 27.880851) scale(0.11 -0.11)">
     <defs>
      <path id="DejaVuSans-Bold-75" d="M 500 1363 
L 500 3500 
L 1625 3500 
L 1625 3150 
Q 1625 2866 1622 2436 
Q 1619 2006 1619 1863 
Q 1619 1441 1641 1255 
Q 1663 1069 1716 984 
Q 1784 875 1895 815 
Q 2006 756 2150 756 
Q 2500 756 2700 1025 
Q 2900 1294 2900 1772 
L 2900 3500 
L 4019 3500 
L 4019 0 
L 2900 0 
L 2900 506 
Q 2647 200 2364 54 
Q 2081 -91 1741 -91 
Q 1134 -91 817 281 
Q 500 653 500 1363 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-6d" d="M 3781 2919 
Q 3994 3244 4286 3414 
Q 4578 3584 4928 3584 
Q 5531 3584 5847 3212 
Q 6163 2841 6163 2131 
L 6163 0 
L 5038 0 
L 5038 1825 
Q 5041 1866 5042 1909 
Q 5044 1953 5044 2034 
Q 5044 2406 4934 2573 
Q 4825 2741 4581 2741 
Q 4263 2741 4089 2478 
Q 3916 2216 3909 1719 
L 3909 0 
L 2784 0 
L 2784 1825 
Q 2784 2406 2684 2573 
Q 2584 2741 2328 2741 
Q 2006 2741 1831 2477 
Q 1656 2213 1656 1722 
L 1656 0 
L 531 0 
L 531 3500 
L 1656 3500 
L 1656 2988 
Q 1863 3284 2130 3434 
Q 2397 3584 2719 3584 
Q 3081 3584 3359 3409 
Q 3638 3234 3781 2919 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-72" d="M 3138 2547 
Q 2991 2616 2845 2648 
Q 2700 2681 2553 2681 
Q 2122 2681 1889 2404 
Q 1656 2128 1656 1613 
L 1656 0 
L 538 0 
L 538 3500 
L 1656 3500 
L 1656 2925 
Q 1872 3269 2151 3426 
Q 2431 3584 2822 3584 
Q 2878 3584 2943 3579 
Q 3009 3575 3134 3559 
L 3138 2547 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-6f" d="M 2203 2784 
Q 1831 2784 1636 2517 
Q 1441 2250 1441 1747 
Q 1441 1244 1636 976 
Q 1831 709 2203 709 
Q 2569 709 2762 976 
Q 2956 1244 2956 1747 
Q 2956 2250 2762 2517 
Q 2569 2784 2203 2784 
z
M 2203 3584 
Q 3106 3584 3614 3096 
Q 4122 2609 4122 1747 
Q 4122 884 3614 396 
Q 3106 -91 2203 -91 
Q 1297 -91 786 396 
Q 275 884 275 1747 
Q 275 2609 786 3096 
Q 1297 3584 2203 3584 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-Bold-45"/>
     <use xlink:href="#DejaVuSans-Bold-6e" transform="translate(68.310547 0)"/>
     <use xlink:href="#DejaVuSans-Bold-75" transform="translate(139.501953 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6d" transform="translate(210.693359 0)"/>
     <use xlink:href="#DejaVuSans-Bold-65" transform="translate(314.892578 0)"/>
     <use xlink:href="#DejaVuSans-Bold-72" transform="translate(382.714844 0)"/>
     <use xlink:href="#DejaVuSans-Bold-61" transform="translate(432.03125 0)"/>
     <use xlink:href="#DejaVuSans-Bold-64" transform="translate(499.511719 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6f" transform="translate(571.09375 0)"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(639.794922 0)"/>
    </g>
   </g>
   <g id="text_238">
    <!-- Asociaciones -->
    <g transform="translate(1067.720987 27.880851) scale(0.11 -0.11)">
     <defs>
      <path id="DejaVuSans-Bold-41" d="M 3419 850 
L 1538 850 
L 1241 0 
L 31 0 
L 1759 4666 
L 3194 4666 
L 4922 0 
L 3713 0 
L 3419 850 
z
M 1838 1716 
L 3116 1716 
L 2478 3572 
L 1838 1716 
z
" transform="scale(0.015625)"/>
      <path id="DejaVuSans-Bold-63" d="M 3366 3391 
L 3366 2478 
Q 3138 2634 2908 2709 
Q 2678 2784 2431 2784 
Q 1963 2784 1702 2511 
Q 1441 2238 1441 1747 
Q 1441 1256 1702 982 
Q 1963 709 2431 709 
Q 2694 709 2930 787 
Q 3166 866 3366 1019 
L 3366 103 
Q 3103 6 2833 -42 
Q 2563 -91 2291 -91 
Q 1344 -91 809 395 
Q 275 881 275 1747 
Q 275 2613 809 3098 
Q 1344 3584 2291 3584 
Q 2566 3584 2833 3536 
Q 3100 3488 3366 3391 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-Bold-41"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(77.392578 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6f" transform="translate(136.914062 0)"/>
     <use xlink:href="#DejaVuSans-Bold-63" transform="translate(205.615234 0)"/>
     <use xlink:href="#DejaVuSans-Bold-69" transform="translate(264.892578 0)"/>
     <use xlink:href="#DejaVuSans-Bold-61" transform="translate(299.169922 0)"/>
     <use xlink:href="#DejaVuSans-Bold-63" transform="translate(366.650391 0)"/>
     <use xlink:href="#DejaVuSans-Bold-69" transform="translate(425.927734 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6f" transform="translate(460.205078 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6e" transform="translate(528.90625 0)"/>
     <use xlink:href="#DejaVuSans-Bold-65" transform="translate(600.097656 0)"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(667.919922 0)"/>
    </g>
   </g>
   <g id="text_239">
    <!-- Restricciones -->
    <g transform="translate(1319.797585 27.880851) scale(0.11 -0.11)">
     <defs>
      <path id="DejaVuSans-Bold-52" d="M 2297 2597 
Q 2675 2597 2839 2737 
Q 3003 2878 3003 3200 
Q 3003 3519 2839 3656 
Q 2675 3794 2297 3794 
L 1791 3794 
L 1791 2597 
L 2297 2597 
z
M 1791 1766 
L 1791 0 
L 588 0 
L 588 4666 
L 2425 4666 
Q 3347 4666 3776 4356 
Q 4206 4047 4206 3378 
Q 4206 2916 3982 2619 
Q 3759 2322 3309 2181 
Q 3556 2125 3751 1926 
Q 3947 1728 4147 1325 
L 4800 0 
L 3519 0 
L 2950 1159 
Q 2778 1509 2601 1637 
Q 2425 1766 2131 1766 
L 1791 1766 
z
" transform="scale(0.015625)"/>
     </defs>
     <use xlink:href="#DejaVuSans-Bold-52"/>
     <use xlink:href="#DejaVuSans-Bold-65" transform="translate(77.001953 0)"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(144.824219 0)"/>
     <use xlink:href="#DejaVuSans-Bold-74" transform="translate(204.345703 0)"/>
     <use xlink:href="#DejaVuSans-Bold-72" transform="translate(252.148438 0)"/>
     <use xlink:href="#DejaVuSans-Bold-69" transform="translate(301.464844 0)"/>
     <use xlink:href="#DejaVuSans-Bold-63" transform="translate(335.742188 0)"/>
     <use xlink:href="#DejaVuSans-Bold-63" transform="translate(395.019531 0)"/>
     <use xlink:href="#DejaVuSans-Bold-69" transform="translate(454.296875 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6f" transform="translate(488.574219 0)"/>
     <use xlink:href="#DejaVuSans-Bold-6e" transform="translate(557.275391 0)"/>
     <use xlink:href="#DejaVuSans-Bold-65" transform="translate(628.466797 0)"/>
     <use xlink:href="#DejaVuSans-Bold-73" transform="translate(696.289062 0)"/>
    </g>
   </g>
  </g>
 </g>
 <defs>
  <clipPath id="pd3fcb77434">
   <rect x="8.64" y="8.64" width="1395" height="1053.36"/>
  </clipPath>
 </defs>
</svg>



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
