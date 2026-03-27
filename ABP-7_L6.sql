/*
Lección 6: Creación y manipulación de tablas
*/

-- Modificar la tabla de productos para agregar una columna stock.
-- ALTER TABLE Productos ADD COLUMN stock INTEGER;
-- SELECT * FROM Productos;

-- Reemplazar valores null
/*
SELECT producto_id, nombre_producto, categoria, precio_unitario, fecha_ingreso,
    IFNULL(stock, 10) AS stock
FROM Productos;
*/

-- Grabar en la tabla el valor inicial del stock
/*
UPDATE Productos
SET stock = 0
WHERE stock IS NULL;
*/

-- Actualizar el stock luego de una venta.

-- 1. Asignar stock inicial por producto
/*
UPDATE Productos SET stock = 10 WHERE producto_id = 1;
UPDATE Productos SET stock = 20 WHERE producto_id = 2;
UPDATE Productos SET stock = 30 WHERE producto_id = 3;
*/

-- 2. Registrar la venta
/*
INSERT INTO Ventas
(venta_id, cliente_id, producto_id, fecha, cantidad, total_venta)
VALUES
(8, 3, 3, '2026-03-15', 1, 25000);
*/

-- 3. Actualizar el stock descontando la cantidad vendida
/*
UPDATE Productos
SET stock = stock - 1
WHERE producto_id = 3;
*/


-- ──────────────────────────────────────────────────────────
-- Eliminar un producto obsoleto y documentar el impacto.
-- ──────────────────────────────────────────────────────────

-- PASO 1: Verificar el impacto antes de eliminar.
-- ¿Cuántas ventas están asociadas al producto que se quiere borrar?
SELECT p.producto_id, p.nombre_producto,
       COUNT(v.venta_id) AS ventas_asociadas,
       SUM(v.total_venta) AS total_facturado
FROM Productos AS p
    LEFT JOIN Ventas AS v ON v.producto_id = p.producto_id
WHERE p.producto_id = 2
GROUP BY p.producto_id, p.nombre_producto;

-- RESULTADO ESPERADO:
-- producto_id=2 (Mouse) tiene ventas registradas.
-- Eliminar el producto afecta la integridad referencial:
-- SQLite rechazará el DELETE si PRAGMA foreign_keys = ON
-- y existen filas en Ventas con ese producto_id.

-- PASO 2: Decisión de negocio — opciones posibles:
--
--   Opción A: Eliminar las ventas asociadas primero (pérdida de historial)
--   Opción B: Marcar el producto como "inactivo" con un campo booleano (recomendado)
--   Opción C: Conservar el producto pero bloquear nuevas ventas

-- OPCIÓN A — Eliminar ventas asociadas y luego el producto
-- (usar solo si el historial no tiene valor para el negocio)
/*
DELETE FROM Ventas WHERE producto_id = 2;
DELETE FROM Productos WHERE producto_id = 2;
*/

-- OPCIÓN B — Agregar columna "activo" para dar de baja sin borrar datos
-- (recomendada: preserva historial de ventas)
/*
ALTER TABLE Productos ADD COLUMN activo INTEGER DEFAULT 1;
UPDATE Productos SET activo = 0 WHERE producto_id = 2;
*/

-- Consulta para listar solo productos activos:
/*
SELECT * FROM Productos WHERE activo = 1;
*/

-- CONCLUSIÓN:
-- La Opción B es la práctica recomendada en sistemas productivos.
-- Eliminar físicamente un producto con ventas asociadas rompe la trazabilidad.
-- El campo "activo" permite ocultarlo del catálogo sin perder el historial.
