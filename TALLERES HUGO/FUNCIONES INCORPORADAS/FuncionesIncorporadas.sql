-- 1: Ver tamaño actual de la base de datos:

SELECT table_schema AS "Base de datos",
ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS "Tamaño (MB)"
FROM information_schema.TABLES
GROUP BY table_schema;

-- 2: Ver tamaño de cada tabla:
SELECT table_name AS "Tabla", 
ROUND(((data_length + index_length) / 1024), 2) AS "Tamaño en KB"
FROM information_schema.TABLES 
WHERE table_schema = "FuncionesIncorporadas" 
ORDER BY (data_length + index_length) DESC;


-- 3: FORZAR actualización de estadísticas: 
SET @base = 'FuncionesIncorporadas';
SET @tables = NULL;

SELECT GROUP_CONCAT(TABLE_NAME) INTO @tables
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = @base;

SET @analyze_stmt = CONCAT('ANALYZE TABLE ', @tables);

PREPARE stmt FROM @analyze_stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 4:  Ver tamaño + registros
SELECT 
    table_name AS 'Tabla',
    table_rows AS 'Registros',
    ROUND((data_length + index_length) / 1024 , 2) AS 'Tamaño (KB)',
    ROUND(data_length / 1024, 2) AS 'Datos (KB)',
    ROUND(index_length / 1024, 2) AS 'Índices (KB)'
FROM
    information_schema.TABLES
WHERE
    table_schema = @base
ORDER BY
    (data_length + index_length) DESC;
    
    CREATE DATABASE prueba_db;
USE prueba_db;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100)
);

SELECT 
    table_name AS 'Tabla',
    table_rows AS 'Registros',
    ROUND((data_length + index_length) / 1024 , 2) AS 'Tamaño (KB)'
FROM
    information_schema.TABLES
WHERE
    table_schema = 'prueba_db';
    
    INSERT INTO usuarios (nombre, email)
SELECT 
    CONCAT('Usuario', FLOOR(RAND()*1000)),
    CONCAT('correo', FLOOR(RAND()*1000), '@gmail.com')
FROM information_schema.tables
LIMIT 1000;

SELECT 
    table_name AS 'Tabla',
    table_rows AS 'Registros',
    ROUND((data_length + index_length) / 1024 , 2) AS 'Tamaño (KB)'
FROM
    information_schema.TABLES
WHERE
    table_schema = 'prueba_db';
    
    SELECT COUNT(*) FROM usuarios;
    
    SELECT * FROM usuarios LIMIT 1000;