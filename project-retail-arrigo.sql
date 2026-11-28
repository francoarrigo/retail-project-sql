CREATE TABLE clientes (
cliente_id SERIAL primary key,
email VARCHAR (150) UNIQUE NOT NULL
);

CREATE TABLE productos (
producto_id SERIAL primary key,
nombre VARCHAR (100) NOT NULL,
categoria VARCHAR (50),
precio decimal (10,2) NOT NULL CHECK(precio> 0),
stock INT NOT NULL CHECK (stock>= 0)
);

CREATE TABLE ventas (
ventas_id SERIAL PRIMARY KEY,
cliente_id INT REFERENCES clientes (cliente_id),
producto_id INT REFERENCES productos (producto_id)
);

BEGIN; 
INSERT INTO clientes (email) VALUES
('martinperez@gmail.com'),
('pedrogonzalez@gmail.com'),
('juangomez@gmail.com'),
('joselando@gmail.com'),
('gastontubo@gmail.com');

INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('mouse', 'tecnologia', 100.50, 2),
('teclado', 'tecnologia', 100.60, 10),
('computadora', 'tecnologia', 101.700, 20),
('television', 'electrodomestico', 200.10, 45),
('lavarropa','electrodomestico', 300.20, 12);

INSERT INTO ventas (cliente_id, producto_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);
COMMIT;

INSERT INTO productos (nombre,categoria,precio,stock) VALUES
('item de prueba', 'prueba', 100.20, 7);

UPDATE productos
SET precio = precio * 0.20
WHERE categoria = 'tecnologia';

DELETE FROM productos
WHERE nombre ='item de prueba';
