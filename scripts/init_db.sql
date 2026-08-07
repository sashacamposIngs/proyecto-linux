CREATE DATABASE IF NOT EXISTS proyecto_linux;
USE proyecto_linux;

CREATE TABLE IF NOT EXISTS usuarios (
	id INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	correo VARCHAR(100) NOT NULL UNIQUE,
	fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS servicios (
	id INT AUTO_INCREMENT PRIMARY KEY,
	nombre_servicio VARCHAR(100) NOT NULL,
	descripcion VARCHAR(255),
	estado ENUM('activo', 'inactivo') DEFAULT 'activo'
);

CREATE TABLE IF NOT EXISTS logs_sistema (
	id INT AUTO_INCREMENT PRIMARY KEY,
	tipo_evento VARCHAR(50) NOT NULL,
	descripcion VARCHAR(255),
	fecha_evento DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO usuarios (nombre, correo) VALUES
('Sasha Campos', 'sasha@example.com'),
('Usuario Prueba', 'prueba@example.com');

INSERT INTO servicios (nombre_servicio, descripcion, estado) VALUES 
('Servidor web', 'Apache configurado con dos Virtual hosts', 'activo'),
('Base de datos', 'MySQL con tablas y datos de prueba', 'activo'),
('Respaldos automaticos', 'Script Bash ejecutado via cron', 'activo');

INSERT INTO logs_sistema (tipo_evento, descripcion) VALUES
('INFO', 'Base de datos inicializada correctamente'),
('INFO', 'Datos de prueba insertados');
