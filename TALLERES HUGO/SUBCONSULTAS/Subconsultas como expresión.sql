DROP TABLE IF EXISTS difuntos;

CREATE TABLE difuntos (
    id_difunto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    fecha_fallecimiento DATE NOT NULL
);

INSERT INTO difuntos (nombre, fecha_nacimiento, fecha_fallecimiento) VALUES
('Juan Perez', '1950-05-10', '2020-02-15'),
('Maria Lopez', '1945-07-20', '2019-06-22'),
('Carlos Sanchez', '1960-03-15', '2021-12-05'),
('Ana Fernandez', '1930-01-05', '2018-01-05'),
('Jose Ramirez', '1922-09-18', '2020-11-10'),
('Luisa Gomez', '1975-12-25', '2020-08-18');

-- 1: Años que el difundi vivio: 
SELECT nombre,
TIMESTAMPDIFF(YEAR, fecha_nacimiento, fecha_fallecimiento) AS años_vividos
FROM difuntos;

-- 2: Cuánto lleva de tiempo fallecido: 
SELECT nombre,
TIMESTAMPDIFF(YEAR, fecha_fallecimiento, CURDATE()) AS tiempo
FROM difuntos;

-- 3: Difunto que murio mas recientemente: 
SELECT nombre
FROM difuntos
WHERE fecha_fallecimiento = (
    SELECT MAX(fecha_fallecimiento) FROM difuntos
);

-- 4: Lista de difuntos que fallecieron después del promedio de la fecha de fallecimiento: 
SELECT nombre, fecha_fallecimiento
FROM difuntos
WHERE fecha_fallecimiento > (
    SELECT AVG(fecha_fallecimiento) FROM difuntos
);

-- 5: Difunto con la fecha de fallecimiento mas reciente: 
SELECT nombre, fecha_fallecimiento
FROM difuntos
WHERE fecha_fallecimiento = (
    SELECT MAX(fecha_fallecimiento)
    FROM difuntos
    WHERE fecha_fallecimiento < (
        SELECT MAX(fecha_fallecimiento) FROM difuntos
    )
);

-- 6: Cantidad de difuntos que vivieron más de 80 años:
SELECT COUNT(*) AS mayores_80
FROM difuntos
WHERE TIMESTAMPDIFF(YEAR, fecha_nacimiento, fecha_fallecimiento) > 80;

-- 7: Difuntos con edad mayor al promedio:
SELECT nombre
FROM difuntos
WHERE TIMESTAMPDIFF(YEAR, fecha_nacimiento, fecha_fallecimiento) > (
    SELECT AVG(TIMESTAMPDIFF(YEAR, fecha_nacimiento, fecha_fallecimiento))
    FROM difuntos
);

-- 8: Difuntos que murieron el mismo día de su cumpleaños:
SELECT nombre
FROM difuntos
WHERE DAY(fecha_nacimiento) = DAY(fecha_fallecimiento)
AND MONTH(fecha_nacimiento) = MONTH(fecha_fallecimiento);

