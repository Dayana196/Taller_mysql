-- Consultas básicas

-- tabla `usuarios` para ver la lista completa de clientes.
SELECT * FROM usuarios;

-- nombres y correos electrónicos de todos los clientes
SELECT nombre, email
FROM usuarios
WHERE ciudad = 'Madrid';

-- lista de productos con un precio mayor a $100.000
SELECT nombre, precio
FROM productos
WHERE precio > 100000;

-- empleados que tienen un salario superior a $2.500.000
SELECT u.nombre, e.puesto, e.salario
FROM empleados e
JOIN usuarios u ON e.usuario_id = u.usuario_id
WHERE e.salario > 2500000;

-- nombres de los productos en la categoría "Electrónica"
SELECT nombre
FROM productos
WHERE categoria LIKE 'Electrónica%'
ORDER BY nombre ASC;

--  pedidos que están en estado "Pendiente"
SELECT pedido_id, cliente_id, fecha_pedido
FROM pedidos
WHERE estado = 'Pendiente';

--nombre y el precio del producto más caro en la base de datos
SELECT nombre, precio
FROM productos
WHERE precio = (SELECT MAX(precio) FROM productos);

-- total de pedidos realizados por cada cliente
SELECT cliente_id, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY cliente_id;

-- promedio de salario de todos los empleados en la empresa
SELECT AVG(salario) AS promedio_salario
FROM empleados;

-- número de productos en cada categoría
SELECT categoria, COUNT(*) AS total_productos
FROM productos
GROUP BY categoria;

-- lista de productos con un precio mayor a $75 USD
SELECT 
    nombre,
    precio,
    ROUND(precio / 4000, 2) AS precio_usd
FROM productos
WHERE precio > 75 * 4000;

--  proveedores registrados
SELECT * 
FROM proveedores;


-- Consultas multitabla joins

-- nombres de los clientes y los detalles de sus pedidos
SELECT u.nombre AS cliente, p.fecha_pedido
FROM usuarios u
JOIN pedidos p ON u.usuario_id = p.cliente_id;

-- productos pedidos junto con el precio unitario de cada pedido
SELECT pr.nombre AS producto, pr.precio AS precio_unitario, p.pedido_id
FROM pedidos p
JOIN productos pr ON p.producto_id = pr.producto_id;

-- clientes y los nombres de los empleados que gestionaron sus pedidos 
SELECT 
    uc.nombre AS cliente,
    ue.nombre AS empleado
FROM pedidos p
JOIN usuarios uc ON p.cliente_id = uc.usuario_id
JOIN empleados e ON p.empleado_id = e.empleado_id
JOIN usuarios ue ON e.usuario_id = ue.usuario_id;

-- todos los pedidos y, si existen, los productos en cada pedido, incluyendo los pedidos sin productos
SELECT 
    p.pedido_id,
    p.fecha_pedido,
    pr.nombre AS producto,
    pr.precio
FROM pedidos p
LEFT JOIN productos pr ON p.producto_id = pr.producto_id;

-- productos y, si existen, los detalles de pedidos en los que no se ha incluido el producto
SELECT 
    pr.nombre AS producto,
    p.pedido_id,
    p.fecha_pedido
FROM pedidos p
RIGHT JOIN productos pr ON p.producto_id = pr.producto_id;

-- empleados junto con los pedidos que han gestionado
SELECT 
    u.nombre AS empleado,
    p.pedido_id,
    p.fecha_pedido
FROM empleados e
LEFT JOIN pedidos p ON e.empleado_id = p.empleado_id
JOIN usuarios u ON e.usuario_id = u.usuario_id;

--  empleados que no han gestionado ningún pedido
SELECT u.nombre AS empleado
FROM empleados e
LEFT JOIN pedidos p ON e.empleado_id = p.empleado_id
JOIN usuarios u ON e.usuario_id = u.usuario_id
WHERE p.pedido_id IS NULL;

-- total gastado en cada pedido
SELECT 
    p.pedido_id,
    SUM(pr.precio * p.cantidad) AS total_gastado
FROM pedidos p
JOIN productos pr ON p.producto_id = pr.producto_id
GROUP BY p.pedido_id;

-- un `CROSS JOIN` entre clientes y productos para mostrar todas las combinaciones posibles de clientes y productos.

SELECT u.nombre AS cliente, pr.nombre AS producto
FROM usuarios u
CROSS JOIN productos pr;

-- nombres de los clientes y los productos que han comprado
SELECT 
    u.nombre AS cliente,
    pr.nombre AS producto
FROM usuarios u
LEFT JOIN pedidos p ON u.usuario_id = p.cliente_id
LEFT JOIN productos pr ON p.producto_id = pr.producto_id;

-- proveedores que suministran un determinado producto
SELECT pr.nombre AS proveedor, p.nombre AS producto
FROM proveedores pr
JOIN productos p ON pr.proveedor_id = p.proveedor_id;
