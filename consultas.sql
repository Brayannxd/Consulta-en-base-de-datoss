
-- 1
SELECT codigo_oficina, ciudad, pais, telefono
FROM oficina;

-- 2
SELECT codigo_oficina, nombre, apellido1, puesto
FROM empleado
ORDER BY codigo_oficina;

-- 3
SELECT region, AVG(limite_credito) AS promedio_limite_credito
FROM cliente
GROUP BY region;

-- 4
SELECT c.nombre_cliente,
       CONCAT(e.nombre, ' ', e.apellido1) AS representante
FROM cliente c
JOIN empleado e ON c.codigo_empleado_rep_ventas = e.codigo_empleado;

-- 5
SELECT codigo_producto, nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock >= 1;

-- 6
SELECT codigo_producto, nombre, precio_venta
FROM producto
WHERE precio_venta < (SELECT AVG(precio_venta) FROM producto);

-- 7
SELECT p.codigo_pedido, p.estado, c.nombre_cliente
FROM pedido p
JOIN cliente c ON p.codigo_cliente = c.codigo_cliente
WHERE p.estado <> 'Entregado';

-- 8
SELECT gama, COUNT(*) AS total_productos
FROM producto
GROUP BY gama;

-- 9
SELECT c.nombre_cliente, SUM(pa.total) AS ingresos_totales
FROM pago pa
JOIN cliente c ON pa.codigo_cliente = c.codigo_cliente
GROUP BY c.nombre_cliente;

-- 10
SELECT codigo_pedido, fecha_pedido
FROM pedido
WHERE fecha_pedido BETWEEN '2009-01-01' AND '2009-12-31';

-- 11
SELECT dp.codigo_pedido, dp.codigo_producto, dp.cantidad, (dp.cantidad * dp.precio_unidad) AS total_linea
FROM detalle_pedido dp;

-- 12
SELECT dp.codigo_producto, SUM(dp.cantidad) AS total_vendido
FROM detalle_pedido dp
GROUP BY dp.codigo_producto
ORDER BY total_vendido DESC;

-- 13
SELECT dp.codigo_pedido, SUM(dp.cantidad * dp.precio_unidad) AS total_pedido
FROM detalle_pedido dp
GROUP BY dp.codigo_pedido
HAVING total_pedido > (SELECT AVG(sub.total_pedido)
                       FROM (SELECT SUM(cantidad * precio_unidad) AS total_pedido
                             FROM detalle_pedido
                             GROUP BY codigo_pedido) sub);

-- 14
SELECT *
FROM cliente
WHERE codigo_empleado_rep_ventas IS NULL;

-- 15
SELECT codigo_oficina, COUNT(*) AS total_empleados
FROM empleado
GROUP BY codigo_oficina;

-- 16
SELECT *
FROM pago
WHERE forma_pago = 'Tarjeta de Crédito';

-- 17
SELECT DATE_FORMAT(fecha_pago, '%Y-%m') AS mes, SUM(total) AS ingresos
FROM pago
GROUP BY mes;

-- 18
SELECT c.nombre_cliente, COUNT(p.codigo_pedido) AS total_pedidos
FROM pedido p
JOIN cliente c ON p.codigo_cliente = c.codigo_cliente
GROUP BY c.nombre_cliente
HAVING total_pedidos > 1;

-- 19
SELECT DISTINCT dp.codigo_pedido
FROM detalle_pedido dp
JOIN producto pr ON dp.codigo_producto = pr.codigo_producto
WHERE pr.cantidad_en_stock = 0;

-- 20
SELECT pais, AVG(limite_credito) AS promedio,
       MAX(limite_credito) AS maximo,
       MIN(limite_credito) AS minimo
FROM cliente
GROUP BY pais;

-- 21
SELECT fecha_pago, total, forma_pago
FROM pago
WHERE codigo_cliente = 5;

-- 22
SELECT *
FROM empleado
WHERE codigo_jefe IS NULL;

-- 23
SELECT p.codigo_producto, p.nombre
FROM producto p
WHERE p.precio_venta > (
    SELECT AVG(p2.precio_venta)
    FROM producto p2
    WHERE p2.gama = p.gama
);

-- 24
SELECT estado, AVG(DATEDIFF(fecha_entrega, fecha_pedido)) AS promedio_dias
FROM pedido
WHERE fecha_entrega IS NOT NULL
GROUP BY estado;

-- 25
SELECT pais, COUNT(DISTINCT c.codigo_cliente) AS clientes_con_multiples_pedidos
FROM cliente c
JOIN pedido p ON c.codigo_cliente = p.codigo_cliente
GROUP BY pais
HAVING COUNT(p.codigo_pedido) > 1;
