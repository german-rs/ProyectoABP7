/*
Lección 5: Consultas anidadas
*/

-- Listar los clientes que hayan hecho más de una compra.
-- Que tenga al menos 3 compras

/*
SELECT nombres
FROM Clientes
WHERE cliente_id IN (SELECT cliente_id
                        FROM Ventas
                        GROUP BY cliente_id
                            HAVING COUNT(*) >= 3
                    )
*/


-- Obtener el producto más vendido utilizando una subconsulta.
/*
SELECT nombre_producto
FROM Productos
WHERE producto_id IN (
                    SELECT v.producto_id
                        FROM Ventas AS v
                            LEFT JOIN Productos AS p ON p.producto_id = v.producto_id
                        GROUP BY v.producto_id
                        ORDER BY SUM(cantidad) DESC
                        LIMIT 1
                )
*/

-- Versión 2 - Multi modal
/*
SELECT v.producto_id, p.nombre_producto, SUM(v.cantidad) AS cant
    FROM Ventas AS v
        LEFT JOIN Productos AS p ON p.producto_id = v.producto_id
    GROUP BY v.producto_id, p.nombre_producto
        HAVING SUM(v.cantidad) = (SELECT MAX(cant) AS cant
                                    FROM (
                                            SELECT producto_id, COUNT(*) As cant
                                            FROM Ventas
                                            GROUP BY producto_id
                                            )
                                        )
*/

-- Consultar el cliente que más gastó en total.
SELECT v.cliente_id, c.nombres, SUM(v.total_venta) AS total
    FROM Ventas AS v
        LEFT JOIN Clientes AS c ON c.cliente_id = v.cliente_id
    GROUP BY v.cliente_id, c.nombres
        HAVING SUM(v.total_venta) = (SELECT MAX(total) AS total
                                    FROM (
                                            SELECT cliente_id, SUM(total_venta) As total
                                            FROM Ventas
                                            GROUP BY cliente_id
                                            )
                                        )


