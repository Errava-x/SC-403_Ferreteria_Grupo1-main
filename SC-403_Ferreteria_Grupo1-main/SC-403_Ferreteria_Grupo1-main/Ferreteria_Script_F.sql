CREATE DATABASE ferreteria;
USE ferreteria;

CREATE TABLE categoria(
	id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    estado boolean NOT NULL
);

CREATE TABLE producto (
  id_producto INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(300),
  precio DECIMAL(5,2) NOT NULL,
  existencias INT NOT NULL,
  id_categoria INT NOT NULL,
  FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria),
  imagen_ruta TEXT,
  estado boolean NOT NULL
);

CREATE USER 'usuario_prueba'@'localhost' IDENTIFIED BY 'Usuar1o_Clave.';
GRANT ALL PRIVILEGES ON ferreteria.* TO 'usuario_prueba'@'localhost';

INSERT INTO categoria (nombre, estado) VALUES
('Herramientas', 1);

CREATE TABLE pedido (
  id_pedido INT AUTO_INCREMENT PRIMARY KEY,
  nombre_cliente VARCHAR(100) NOT NULL,
  fecha DATETIME NOT NULL,
  estado VARCHAR(50) NOT NULL -- Ej: 'Pendiente', 'En proceso', 'Entregado'
);

INSERT INTO pedido (nombre_cliente, fecha, estado) VALUES
('Carlos Méndez', NOW(), 'Pendiente'),
('Ana López', NOW(), 'En proceso');

INSERT INTO producto (nombre, descripcion, precio, existencias, id_categoria, imagen_ruta, estado) VALUES
('Martillo de carpintero', 'Martillo con mango de madera resistente y cabeza de acero forjado ideal para trabajos de carpintería.', 8.75, 50, 1, '', 1),
('Destornillador Philips', 'Destornillador punta cruz de acero cromado con mango antideslizante, tamaño mediano.', 3.25, 80, 1, '', 1),
('Cinta métrica 5m', 'Cinta métrica retráctil de 5 metros con carcasa plástica reforzada y clip de cinturón.', 4.90, 60, 1, '', 1);

COMMIT;