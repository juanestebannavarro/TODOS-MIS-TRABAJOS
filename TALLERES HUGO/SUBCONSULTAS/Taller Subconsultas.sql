CREATE DATABASE tienda;
USE tienda;

CREATE TABLE productos (
  id_producto INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  categoria VARCHAR(50),
  precio DECIMAL(10,2)
);

CREATE TABLE pedidos (
  id_pedido INT PRIMARY KEY AUTO_INCREMENT,
  fecha DATE,
  id_cliente INT,
  id_producto INT,
  FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO productos (nombre, categoria, precio) VALUES
('Smartphone X', 'Telefonía', 59999),
('Tablet Y', 'Computación', 34999),
('Auriculares Z', 'Audio', 9999),
('Laptop Pro', 'Computación', 89999),
('Smartwatch', 'Tecnología', 19999),
('Monitor HD', 'Computación', 29999),
('Teclado Mecánico', 'Computación', 14999),
('Mouse Gamer', 'Computación', 12999),
('Parlante Bluetooth', 'Audio', 17999),
('Cargador Rápido', 'Telefonía', 8999)
;

INSERT INTO pedidos (fecha, id_cliente, id_producto) VALUES
('2023-11-20', 1, 1),
('2023-11-21', 2, 2),
('2023-11-22', 1, 3),
('2023-11-23', 3, 4),
('2023-11-24', 2, 5),
('2023-11-25', 1, 6),
('2023-11-26', 3, 7),
('2023-11-27', 2, 8),
('2023-11-28', 1, 9),
('2023-11-29', 3, 10),
('2023-11-30', 1, 1),
('2023-12-01', 2, 2),
('2023-12-02', 3, 3),
('2023-12-03', 1, 4),
('2023-12-04', 2, 5),
('2023-12-05', 3, 6),
('2023-12-06', 1, 7),
('2023-12-07', 2, 8),
('2023-12-08', 3, 9),
('2023-12-09', 1, 10)
;

SELECT * FROM productos;
SELECT * FROM pedidos;

SELECT *
FROM productos
WHERE precio > (SELECT MAX(precio)/7 FROM productos);

-- 1: Productos con precio mayor al máximo dividido entre 3:
SELECT nombre, precio
FROM productos
WHERE precio > (
  SELECT MAX(precio) / 3 
  FROM productos
);

-- 2: Productos pedidos por el cliente 1:
SELECT p.nombre, p.precio
FROM productos p
JOIN pedidos pe ON p.id_producto = pe.id_producto
WHERE pe.id_cliente = 1;

-- 3: Precio promedio por categoría:
SELECT categoria, AVG(precio) AS promedio
FROM productos
GROUP BY categoria;

-- 4: Precio mínimo en la categoría "Computación":
SELECT MIN(precio) AS precio_minimo
FROM productos
WHERE categoria = 'Computación';

-- 5: Pedidos realizados en la fecha más reciente:
SELECT id_pedido, fecha, id_cliente, id_producto
FROM pedidos
WHERE fecha = (
  SELECT MAX(fecha)
  FROM pedidos
);


-- 6: Productos que no han sido pedidos:
SELECT nombre
FROM productos
WHERE id_producto NOT IN (
  SELECT id_producto
  FROM pedidos
);


-- 7: Total gastado por cada cliente:
SELECT pe.id_cliente, SUM(pr.precio) AS total
FROM pedidos pe
INNER JOIN productos pr ON pe.id_producto = pr.id_producto
GROUP BY pe.id_cliente;


-- 8: Nombre del producto más caro:
SELECT nombre
FROM productos
ORDER BY precio DESC
LIMIT 1;


-- 9: Precio de productos pedidos más de una vez:
SELECT DISTINCT p.precio
FROM productos p
JOIN pedidos pe ON p.id_producto = pe.id_producto
GROUP BY p.id_producto
HAVING COUNT(pe.id_producto) > 1;


-- 10: Cliente con mayor número de pedidos:
SELECT id_cliente
FROM pedidos
GROUP BY id_cliente
ORDER BY COUNT(*) DESC
LIMIT 1;


-- 11: Productos con precio mayor al promedio general:
SELECT nombre, precio
FROM productos
WHERE precio > (
  SELECT AVG(precio)
  FROM productos
);


-- 12: Productos pedidos en la fecha más antigua
SELECT p.*
FROM productos p
JOIN pedidos pe ON p.id_producto = pe.id_producto
WHERE pe.fecha = (
  SELECT MIN(fecha)
  FROM pedidos
);


-- 13: Productos pedidos por más de 3 clientes diferentes
SELECT nombre, precio
FROM productos
WHERE id_producto IN (
  SELECT id_producto
  FROM pedidos
  GROUP BY id_producto
  HAVING COUNT(DISTINCT id_cliente) > 3
);


-- 14: Productos de categoría "Audio" pedidos al menos una vez
SELECT nombre
FROM productos
WHERE categoria = 'Audio'
AND id_producto IN (
  SELECT id_producto FROM pedidos
);


-- 15: Productos que han sido pedidos al menos una vez
SELECT DISTINCT p.*
FROM productos p
JOIN pedidos pe ON p.id_producto = pe.id_producto;


-- 16: Cliente que ha gastado más dinero
SELECT pe.id_cliente, SUM(pr.precio) AS total_gastado
FROM pedidos pe
JOIN productos pr ON pe.id_producto = pr.id_producto
GROUP BY pe.id_cliente
ORDER BY total_gastado DESC
LIMIT 1;


-- 17: Pedidos con productos por encima del precio promedio
SELECT *
FROM pedidos
WHERE id_producto IN (
  SELECT id_producto
  FROM productos
  WHERE precio > (
    SELECT AVG(precio) FROM productos
  )
);


-- 18: Productos pedidos por cliente 2 pero no por cliente 1
SELECT nombre
FROM productos
WHERE id_producto IN (
  SELECT id_producto FROM pedidos WHERE id_cliente = 2
)
AND id_producto NOT IN (
  SELECT id_producto FROM pedidos WHERE id_cliente = 1
);


-- 19: Productos no pedidos en los últimos 30 días
SELECT *
FROM productos
WHERE id_producto NOT IN (
  SELECT id_producto
  FROM pedidos
  WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
);


-- 20: Promedio de precios en Telefonía en el mes más reciente
SELECT AVG(precio) AS promedio_tel
FROM productos
WHERE categoria = 'Telefonía'
AND id_producto IN (
  SELECT id_producto
  FROM pedidos
  WHERE fecha >= (
    SELECT DATE_FORMAT(MAX(fecha), '%Y-%m-01')
    FROM pedidos
  )
);


  