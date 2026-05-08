-- Eliminar tablas si existen
DROP TABLE IF EXISTS ciudades;
DROP TABLE IF EXISTS clientes;

-- Crear tabla ciudades
CREATE TABLE ciudades (
  codigo INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(20)
);

-- Crear tabla clientes
CREATE TABLE clientes (
  codigo INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(30),
  domicilio VARCHAR(30),
  codigociudad SMALLINT NOT NULL,
  FOREIGN KEY (codigociudad) REFERENCES ciudades(codigo)
);

-- Insertar ciudades
INSERT INTO ciudades (nombre) VALUES
('Bogotá'),
('Medellín'),
('Cali'),
('Barranquilla'),
('Cartagena'),
('Bucaramanga'),
('Pereira');

-- Insertar clientes
INSERT INTO clientes (nombre, domicilio, codigociudad) VALUES
('Ana Pérez', 'Calle 10 #15-30', 1),
('Bernardo Gómez', 'Carrera 7 #20-10', 3),
('Carolina Martínez', 'Avenida Bolívar #5-12', 2),
('Daniel Silva', 'Calle 50 #45-22', 4),
('Elizabeth Ramírez', 'Carrera 3 #18-05', 5),
('Fernando López', 'Avenida Santander #10-25', 1),
('Gabriela Castro', 'Calle 25 #32-18', 2),
('Hugo Moreno', 'Carrera 15 #40-08', 3),
('Inés Rojas', 'Avenida Boyacá #22-11', 4),
('Julián Zapata', 'Calle 12 #28-02', 5),
('Karen Vega', 'Carrera 8 #16-19', 1),
('Laura Ortiz', 'Avenida Jiménez #30-14', 2),
('Mateo Duque', 'Calle 42 #38-20', 3),
('Natalia Herrera', 'Carrera 20 #44-06', 4),
('Omar Vásquez', 'Avenida NQS #26-13', 5);

-- 🔹 1. Ciudades de clientes que viven en "Avenida Boyacá" (CON SUBCONSULTA)
SELECT nombre
FROM ciudades
WHERE codigo IN (
  SELECT codigociudad
  FROM clientes
  WHERE domicilio LIKE '%Avenida Boyacá%'
);

-- 🔹 2. Ciudades de clientes cuyo nombre NO empieza con A (CON SUBCONSULTA)
SELECT nombre
FROM ciudades
WHERE codigo IN (
  SELECT codigociudad
  FROM clientes
  WHERE nombre NOT LIKE 'A%'
);

-- 🔹 3. Probar subconsulta sola
SELECT codigociudad
FROM clientes
WHERE nombre LIKE 'A%';