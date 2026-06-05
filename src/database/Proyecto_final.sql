create database bd_tambo;
use bd_tambo;
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    rol VARCHAR(20),
    estado TINYINT DEFAULT 1
);
CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    categoria VARCHAR(50),
    stock INT NOT NULL,
    estado TINYINT DEFAULT 1
);
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    dni CHAR(8) UNIQUE,
    telefono VARCHAR(15),
    estado TINYINT DEFAULT 1
);
CREATE TABLE proveedor (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ruc CHAR(11),
    telefono VARCHAR(15),
    estado TINYINT DEFAULT 1
);
CREATE TABLE venta (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2),
    id_cliente INT,
    estado TINYINT DEFAULT 1,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);
CREATE TABLE detalle_venta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    cantidad INT NOT NULL,
    subtotal DECIMAL(10,2),
    id_venta INT,
    id_producto INT,
    FOREIGN KEY (id_venta) REFERENCES venta(id_venta),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);
select*from usuario;
INSERT INTO usuario (username, password, rol)
VALUES ('admin', '1234', 'ADMIN'),
('cajero1', '1234', 'EMPLEADO', 1),
('cajero2', '1234', 'EMPLEADO', 0);
INSERT INTO producto (nombre, precio, categoria, stock, estado) VALUES
('Coca Cola 500ml', 3.50, 'Bebidas', 20, 1),
('Inka Kola 1L', 4.50, 'Bebidas', 0, 1),
('Pan Francés', 0.30, 'Panadería', 50, 1),
('Leche Gloria', 4.20, 'Lácteos', 0, 0),
('Galletas Oreo', 2.80, 'Golosinas', 15, 1);
INSERT INTO cliente (nombre, dni, telefono, estado) VALUES
('Juan Pérez', '12345678', '987654321', 1),
('María López', '87654321', '912345678', 1),
('Gabriela Velasquez', '53327820', '912345678', 1),
('Gilberto Pomodoro', '66609832', '000000000', 0);
INSERT INTO proveedor (nombre, ruc, telefono, estado) VALUES
('Distribuidora Laive', '20123456789', '014567890', 1),
('Alicorp SAC', '20456789012', '014123456', 1),
('Romero', '50258659212', '014123456', 1),
('Proveedor Inactivo', '20000000000', '000000000', 0);
INSERT INTO venta (fecha, total, id_cliente, estado) VALUES
(NOW(), 15.60, 1, 1),
(NOW(), 8.40, 2, 1),
(NOW(), 6.40, 3, 1),
(NOW(), 0.00, 1, 0);
INSERT INTO detalle_venta (cantidad, subtotal, id_venta, id_producto) VALUES
(2, 7.00, 1, 1),
(1, 4.50, 1, 2),
(2, 6.00, 1, 3),
(2, 4.10, 2, 5);
