
CREATE DATABASE IF NOT EXISTS case_taller_1;
USE case_taller_1;

DROP TABLE IF EXISTS libros;
CREATE TABLE libros (
  id INT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,
  autor VARCHAR(50) NOT NULL,
  genero VARCHAR(30),
  año_publicacion INT,
  copias_disponibles INT,
  precio DECIMAL(6,2),
  es_bestseller BOOLEAN,
  idioma VARCHAR(20),
  dias_prestamo INT,
  ultima_revision DATE
);


INSERT INTO libros (titulo, autor, genero, año_publicacion, copias_disponibles, precio, es_bestseller, idioma, dias_prestamo, ultima_revision) VALUES
('Cien años de soledad', 'Gabriel García Márquez', 'Ficción', 1967, 5, 25.99, TRUE, 'Español', 14, '2023-12-15'),
('To Kill a Mockingbird', 'Harper Lee', 'Ficción', 1960, 3, 15.50, TRUE, 'Inglés', 14, '2024-01-20'),
('1984', 'George Orwell', 'Ficción', 1949, 0, 12.99, TRUE, 'Inglés', 14, '2023-11-05'),
('El principito', 'Antoine de Saint-Exupéry', 'Ficción', 1943, 7, 10.99, TRUE, 'Español', 14, '2024-02-28'),
('Breve historia del tiempo', 'Stephen Hawking', 'No ficción', 1988, 2, 30.00, FALSE, 'Español', 21, '2023-10-10'),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Ficción', 1605, 1, 35.99, FALSE, 'Español', 14, '2023-09-01'),
('El código Da Vinci', 'Dan Brown', 'Ficción', 2003, 4, 20.50, TRUE, 'Español', 14, '2024-03-15'),
('La metamorfosis', 'Franz Kafka', 'Ficción', 1915, 3, 11.99, FALSE, 'Español', 14, '2023-08-20'),
('El arte de la guerra', 'Sun Tzu', 'No ficción', -500, 6, 14.99, FALSE, 'Español', 21, '2024-01-05'),
('Orgullo y prejuicio', 'Jane Austen', 'Ficción', 1813, 2, 18.50, TRUE, 'Inglés', 14, '2023-12-01'),
('El nombre de la rosa', 'Umberto Eco', 'Ficción', 1980, 1, 28.99, FALSE, 'Español', 14, '2023-11-15'),
('Los juegos del hambre', 'Suzanne Collins', 'Ficción', 2008, 5, 22.99, TRUE, 'Español', 14, '2024-02-10'),
('El alquimista', 'Paulo Coelho', 'Ficción', 1988, 4, 19.99, TRUE, 'Español', 14, '2024-03-01'),
('Sapiens: De animales a dioses', 'Yuval Noah Harari', 'No ficción', 2011, 3, 32.50, TRUE, 'Español', 21, '2023-10-25'),
('Crónica de una muerte anunciada', 'Gabriel García Márquez', 'Ficción', 1981, 2, 16.99, FALSE, 'Español', 14, '2023-09-30'),
('El gran Gatsby', 'F. Scott Fitzgerald', 'Ficción', 1925, 0, 13.50, TRUE, 'Inglés', 14, '2023-07-15'),
('Mujercitas', 'Louisa May Alcott', 'Ficción', 1868, 3, 17.99, FALSE, 'Español', 14, '2024-01-10'),
('El señor de los anillos', 'J.R.R. Tolkien', 'Ficción', 1954, 1, 45.00, TRUE, 'Español', 21, '2023-12-20'),
('Breve historia de casi todo', 'Bill Bryson', 'No ficción', 2003, 2, 29.99, FALSE, 'Español', 21, '2024-02-05'),
('Rayuela', 'Julio Cortázar', 'Ficción', 1963, 1, 23.50, FALSE, 'Español', 14, '2023-11-30');

-- 1: Clasificar por antigüedad
SELECT titulo, año_publicacion,
    CASE
        WHEN año_publicacion < 1870 THEN 'Muy antiguo'
        WHEN año_publicacion < 1950 THEN 'Antiguo'
        WHEN año_publicacion <= 2000 THEN 'Moderno'
        ELSE 'Contemporáneo'
    END AS 'Clasificación'
FROM libros;

-- 2: Disponibilidad
SELECT titulo, copias_disponibles,
    CASE
        WHEN copias_disponibles = 0 THEN 'No disponible'
        WHEN copias_disponibles = 3 THEN 'disponibilidad limitada'
        WHEN copias_disponibles = 2 THEN 'disponibilidad limitada'
        WHEN copias_disponibles = 1 THEN 'Última copia'
        ELSE 'Ampliamente disponible'
    END AS 'Disponibilidad'
FROM libros;

-- 3: Categorizar por precio
SELECT titulo, precio,
    CASE
        WHEN precio < 15   THEN 'económico'
        WHEN precio <= 20  THEN 'precio medio'
        WHEN precio <= 30  THEN 'precio alto'
        WHEN precio <= 45  THEN 'premium'
    END AS 'Categoría precio'
FROM libros;

-- 4: Popularidad
SELECT titulo, es_bestseller, copias_disponibles,
    CASE
        WHEN es_bestseller = TRUE  AND copias_disponibles = 0 THEN 'Agotado popular'
        WHEN es_bestseller = TRUE  AND copias_disponibles > 0 THEN 'Muy popular'
        WHEN es_bestseller = FALSE AND copias_disponibles > 0 THEN 'Regular'
        ELSE 'Poco popular'
    END AS 'Popularidad'
FROM libros;

-- 5: Idioma
SELECT titulo, idioma,
    CASE
        WHEN idioma = 'Español' THEN 'Idioma principal'
        WHEN idioma = 'Inglés'  THEN 'Idioma secundario'
        ELSE 'Otro idioma'
    END AS 'Clasificación idioma'
FROM libros;

-- 6: Género y antigüedad
SELECT titulo, genero, año_publicacion,
    CASE
        WHEN genero = 'Ficción'    AND año_publicacion < 1950  THEN 'Ficción clásica'
        WHEN genero = 'Ficción'    AND año_publicacion >= 1950 THEN 'Ficción moderna'
        WHEN genero = 'No ficción' AND año_publicacion < 1950  THEN 'No ficción clásica'
        WHEN genero = 'No ficción' AND año_publicacion >= 1950 THEN 'No ficción moderna'
        ELSE 'Otra categoría'
    END AS 'Categoría'
FROM libros;

-- 7: Período de préstamo
SELECT titulo, dias_prestamo,
    CASE
        WHEN dias_prestamo <= 7  THEN 'Corto'
        WHEN dias_prestamo <= 14 THEN 'Estándar'
        WHEN dias_prestamo <= 21 THEN 'Extendido'
        ELSE 'Especial'
    END AS 'Período préstamo'
FROM libros;

-- 8: Década de publicación
SELECT titulo, año_publicacion,
    CASE
        WHEN año_publicacion < 1900 THEN 'Antes del siglo XX'
        WHEN año_publicacion < 1950 THEN 'Primera mitad siglo XX'
        WHEN año_publicacion < 1970 THEN 'Década 50-60'
        WHEN año_publicacion < 1980 THEN 'Década 70'
        WHEN año_publicacion < 1990 THEN 'Década 80'
        WHEN año_publicacion < 2000 THEN 'Década 90'
        WHEN año_publicacion < 2010 THEN 'Década 2000'
        ELSE 'Década 2010 en adelante'
    END AS 'Década'
FROM libros;

-- 9: Necesidad de revisión
SELECT titulo, ultima_revision,
    DATEDIFF(CURRENT_DATE, ultima_revision) AS 'Días sin revisión',
    CASE
        WHEN DATEDIFF(CURRENT_DATE, ultima_revision) < 180  THEN 'Al día'
        WHEN DATEDIFF(CURRENT_DATE, ultima_revision) <= 365 THEN 'Revisión próxima'
        ELSE 'Revisión urgente'
    END AS 'Estado revisión'
FROM libros;

-- 10: Longitud del título
SELECT titulo, CHAR_LENGTH(titulo) AS 'Caracteres',
    CASE
        WHEN CHAR_LENGTH(titulo) < 10 THEN 'Título corto'
        WHEN CHAR_LENGTH(titulo) <= 20 THEN 'Título medio'
        ELSE 'Título largo'
    END AS 'Longitud título'
FROM libros;
