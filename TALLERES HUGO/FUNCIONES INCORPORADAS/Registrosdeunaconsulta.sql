
CREATE TABLE facturas(
  numero INT(2) ZEROFILL AUTO_INCREMENT,
  numeroitem SMALLINT UNSIGNED NOT NULL,
  descripcion VARCHAR(30),
  precioporunidad FLOAT(5) UNSIGNED,
  cantidad TINYINT UNSIGNED,
  PRIMARY KEY (numero, numeroitem) 
);

INSERT INTO facturas (numero, numeroitem, descripcion, precioporunidad, cantidad) VALUES
(100, 1, 'escuadra 20 cm.',    2500,   20),
(100, 2, 'escuadra 50 cm.',    5000,   30),
(100, 3, 'goma lapiz-tinta',   500,   100),
(102, 1, 'lapices coloresx6',  40000,  50),
(102, 2, 'lapices coloresx12', 80000,  60),
(255, 1, 'lapices coloresx24', 120000, 100),
(567, 1, 'compas plastico',    12000,  50),
(567, 2, 'compas metal',       18000,  80);


SELECT 
    numero AS 'Número de factura',
    SUM(precioporunidad * cantidad) AS 'Monto total'
FROM facturas
GROUP BY numero;


CREATE TABLE montofacturas AS
SELECT 
    numero,
    SUM(precioporunidad * cantidad) AS montototal
FROM facturas
GROUP BY numero;

SELECT * FROM montofacturas;