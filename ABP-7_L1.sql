/*
=========================================================
  SISTEMA DE GESTIÓN DE VENTAS — "Comercio Ya"
  Base de datos: comercio_ya.db
  Propósito: Registrar clientes, productos y transacciones
             de venta en un entorno confiable y consultable.
=========================================================

Lección 1: Las bases de datos relacionales
*/

/*
----------------------------------------------------------
¿QUÉ ES UNA BASE DE DATOS RELACIONAL?
----------------------------------------------------------
Una base de datos relacional es un sistema que organiza
la información en tablas (filas y columnas), donde cada
tabla representa un concepto del negocio (clientes,
productos, ventas) y las tablas se conectan entre sí
mediante claves (IDs).

Ejemplo: la tabla Ventas no repite el nombre del cliente
ni el nombre del producto — solo guarda su ID. Cuando
necesitamos el nombre, hacemos una consulta JOIN que
"une" ambas tablas en el momento de la consulta.

Esto evita datos duplicados, reduce errores y permite
analizar la información de muchas formas distintas.

Reglas clave:
  - Cada tabla tiene una CLAVE PRIMARIA (PRIMARY KEY)
    que identifica de forma única a cada fila.
  - Las relaciones entre tablas se expresan con
    CLAVES FORÁNEAS (FOREIGN KEY), que apuntan a la
    clave primaria de otra tabla.
  - Si el ID al que apunta una FK no existe, la base
    de datos rechaza el registro (integridad referencial).

----------------------------------------------------------
VENTAJAS FRENTE AL USO DE PLANILLAS
----------------------------------------------------------

  Planilla de cálculo             Base de datos relacional
  ─────────────────────────────   ────────────────────────────
  El nombre del cliente se        El cliente se guarda UNA vez
  repite en cada fila de venta    en su tabla; las ventas solo
  → datos duplicados.             guardan su ID.

  Si cambia el nombre hay que     Cambiar un dato en un lugar
  buscarlo y editarlo en cientos  actualiza todas las consultas
  de filas manualmente.           automáticamente.

  No hay control de datos:        La BD rechaza datos inválidos
  cualquiera puede escribir un    (FKs inexistentes, tipos
  ID de producto que no existe.   erróneos, campos obligatorios).

  Las consultas complejas         SQL permite filtrar, agrupar,
  (totales por cliente, producto  sumar y cruzar millones de
  más vendido) son lentas y       filas en milisegundos con
  propensas a errores.            una sola consulta.

----------------------------------------------------------
ESTRUCTURA DEL SISTEMA "COMERCIO YA"
----------------------------------------------------------
El sistema se compone de tres tablas principales:

  Clientes   → quiénes compran
  Productos  → qué se vende
  Ventas     → el registro de cada transacción,
               vinculando un cliente con un producto.

Las tablas Clientes y Productos son independientes.
La tabla Ventas depende de ambas mediante claves foráneas.

Diagrama conceptual:

  Clientes ──┐
             ├──► Ventas
  Productos ─┘
*/

-- Verificación de que el entorno SQLite está funcionando
SELECT 'Sistema Comercio Ya - inicializado correctamente' AS estado,
       date('now') AS fecha_inicio;
