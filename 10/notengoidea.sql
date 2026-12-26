CREATE DATABASE IF NOT EXISTS ddl_dml_testing;
USE ddl_dml_testing;


CREATE TABLE categorias (
	id INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE productos (
	id VARCHAR(36) PRIMARY KEY DEFAULT (UUID()),
	categoria_id INT NOT NULL,
	nombre VARCHAR(50) NOT NULL,
	precio DECIMAL(10, 2) NOT NULL CHECK (precio > 0),
	activo TINYINT(1) DEFAULT 1,
	CONSTRAINT fk_prod_cat FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

CREATE TABLE ventas (
	id INT AUTO_INCREMENT PRIMARY KEY,
	producto_id VARCHAR(36) NOT NULL,
	cantidad INT NOT NULL CHECK (cantidad > 0),
	fecha DATE NOT NULL,
	CONSTRAINT fk_venta_prod FOREIGN KEY (producto_id) REFERENCES productos(id)
);


ALTER TABLE ventas
ALTER COLUMN fecha SET DEFAULT (CURDATE());

-- 

INSERT INTO ddl_dml_testing.categorias
(nombre)
VALUES
('Abarrotes'), ('Limpieza');

INSERT INTO ddl_dml_testing.productos
(categoria_id, nombre, precio)
VALUES
(1, 'Arroz x kg', 4), (1, 'Lentejas x kg', 3),
(1, 'Jabon', 4), (2, 'Shampoo', 4);

/*
UPDATE productos p 
SET p.categoria_id = 2 
WHERE p.id = 'e697f8fb-00db-11f2-b9ba-76ca73754309';
*/
 
INSERT INTO ddl_dml_testing.ventas
(producto_id, cantidad)
VALUES
('22d9b539-ffe5-11f1-b9ba-76ca73754309', 3), ('e697ef63-00db-11f2-b9ba-76ca73754309', 1), ('e697f8fb-00db-11f2-b9ba-76ca73754309', 1);
INSERT INTO ddl_dml_testing.ventas
(producto_id, cantidad, fecha)
VALUES
('22d9b539-ffe5-11f1-b9ba-76ca73754309', 2, '2026-11-11');


SELECT c.*
FROM categorias c;

SELECT p.*
FROM productos p;

SELECT v.*
FROM ventas v;

INSERT INTO ddl_dml_testing.categorias
(nombre)
VALUES
('Electronica'), ('Regalos');

INSERT INTO ddl_dml_testing.productos
(categoria_id, nombre, precio)
VALUES
(3, 'Mouse', 4)
;

SELECT 
	c.nombre as categoria,
	COALESCE(SUM(v.cantidad * p.precio), 0) as total_ingresos,
	COUNT(DISTINCT v.producto_id) as cant_productos_vendidos
FROM categorias c
	LEFT JOIN productos p ON c.id = p.categoria_id
	LEFT JOIN ventas v ON p.id = v.producto_id
GROUP BY c.id, c.nombre
;





