-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS dam02_crud;
USE dam02_crud;

-- Crear la tabla usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(255),
    activo BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insertar algunos datos de prueba
INSERT INTO usuarios (nombre, email, telefono, direccion, activo) VALUES
('Juan García', 'juan@example.com', '123456789', 'Calle Principal 123', true),
('María López', 'maria@example.com', '987654321', 'Avenida Secundaria 456', true),
('Carlos Rodríguez', 'carlos@example.com', '555666777', 'Plaza Central 789', true);

