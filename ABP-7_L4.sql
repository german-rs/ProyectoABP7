/*
Lección 4: Consultas agrupadas
*/

-- Usar funciones como SUM(), AVG(), COUNT() sobre la tabla de ventas.
SELECT COUNT(*) AS numero_facturas,
    SUM(total_venta) AS total_vendido,
    AVG(total_venta) AS ticket_promedio_avg,
    SUM(total_venta) / COUNT(*) AS ticket_promedio_manual
FROM Ventas;

-- NOTA: Se incluyen ambas formas de calcular el promedio:
--   AVG()             → función nativa de SQL (forma recomendada)
--   SUM() / COUNT()   → cálculo manual equivalente


-- Agrupar ventas por cliente y por producto.
SELECT c.nombres, p.nombre_producto,
    COUNT(*) AS numero_compras,
    SUM(v.total_venta) AS total_ventas,
    AVG(v.total_venta) AS promedio_por_compra
FROM Ventas AS v
    LEFT JOIN Clientes AS c ON c.cliente_id = v.cliente_id
    LEFT JOIN Productos AS p ON p.producto_id = v.producto_id
GROUP BY c.nombres, p.nombre_producto;


-- Calcular el total de ventas por cliente.
SELECT c.nombres,
    COUNT(*) AS numero_compras,
    SUM(v.total_venta) AS total_ventas,
    AVG(v.total_venta) AS promedio_por_compra
FROM Ventas AS v
    LEFT JOIN Clientes AS c ON c.cliente_id = v.cliente_id
GROUP BY c.nombres
ORDER BY total_ventas DESC;
