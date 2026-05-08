DROP TABLE IF EXISTS inscritos;
DROP TABLE IF EXISTS socios;
DROP TABLE IF EXISTS deportes;

CREATE TABLE socios (
    documento VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50)
);

CREATE TABLE deportes (
    codigodeporte INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(30) NOT NULL
);

CREATE TABLE inscritos (
    documento VARCHAR(10),
    codigodeporte INT,
    año YEAR,
    cuota CHAR(1),  -- 's' = pagó | 'n' = no pagó
    PRIMARY KEY (documento, codigodeporte, año),
    FOREIGN KEY (documento) REFERENCES socios(documento),
    FOREIGN KEY (codigodeporte) REFERENCES deportes(codigodeporte)
);


INSERT INTO socios VALUES
('100', 'Ana',     'Garcia'),
('200', 'Carlos',  'Lopez'),
('300', 'Maria',   'Torres'),
('400', 'Pedro',   'Ramirez'),
('500', 'Lucia',   'Mendez');  

INSERT INTO deportes VALUES
(1, 'Notacion'),
(2, 'Futbol'),
(3, 'Basquet'),
(4, 'micrifutbol');

INSERT INTO inscritos (documento, codigodeporte, año, cuota) VALUES
('100', 1, 2020, 's'),  
('100', 2, 2020, 'n'),  
('200', 1, 2020, 'n'),
('200', 3, 2020, 's'),  
('300', 2, 2020, 'n'),  
('400', 4, 2020, 's'),  
('100', 1, 2021, 'n'), 
('200', 2, 2021, 'n'),  
('300', 3, 2021, 's'),  
('400', 1, 2021, 'n');  


-- 1: Cree una tabla llamada deudores que tiene el año, nombre socio, y deporte: 

DROP TABLE IF EXISTS deudores;

CREATE TABLE deudores AS
SELECT 
    i.año,
    CONCAT(s.nombre, ' ', s.apellido) AS 'nombre_socio',
    d.nombre AS 'deporte'
FROM inscritos i
JOIN socios s ON i.documento = s.documento
JOIN deportes d ON i.codigodeporte = d.codigodeporte
WHERE i.cuota = 'n';



-- 2: Luego haga una consulta de manera que permita saber que socios y que deporte NO han pagado la cuota en el año 2020:

SELECT 
    año AS 'Año',
    nombre_socio AS 'Socio deudor',
    deporte AS 'Deporte'
FROM deudores
WHERE año = 2020;


-- 3: Verifique que los datos son los correctos

SELECT 
    i.año,
    CONCAT(s.nombre, ' ', s.apellido) AS 'Socio',
    d.nombre AS 'Deporte',
    i.cuota AS 'Pagó (s/n)'
FROM inscritos i
JOIN socios s ON i.documento = s.documento
JOIN deportes d ON i.codigodeporte = d.codigodeporte
WHERE i.año = 2020
ORDER BY i.cuota;


-- 4: Luego liste los deudores del año 2021:

SELECT 
    año AS 'Año',
    nombre_socio AS 'Socio deudor',
    deporte AS 'Deporte'
FROM deudores
WHERE año = 2021;