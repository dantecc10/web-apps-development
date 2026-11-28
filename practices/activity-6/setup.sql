CREATE DATABASE IF NOT EXISTS Alumnos
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE Alumnos;

CREATE TABLE IF NOT EXISTS Datos_Alumnos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(200) NOT NULL,
    DNI VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS Fichas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(200) NOT NULL,
    Direccion VARCHAR(255),
    Telefono VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES
    ('María', 'Pérez Rodríguez', '12345678A'),
    ('Juan', 'García López', '23456789B'),
    ('Ana', 'Martínez Sánchez', '34567890C'),
    ('Carlos', 'Hernández Gómez', '45678901D'),
    ('Laura', 'Díaz Fernández', '56789012E'),
    ('Pedro', 'López Martínez', '67890123F'),
    ('Sofía', 'Ramírez Torres', '78901234G'),
    ('Miguel', 'Torres Ruiz', '89012345H'),
    ('Elena', 'Flores Castro', '90123456I'),
    ('Diego', 'Morales Vega', '01234567J');

INSERT IGNORE INTO Fichas (DNI, Nombre, Apellidos, Direccion, Telefono) VALUES
    ('12345678A', 'María', 'Pérez Rodríguez', 'Calle Mayor 1, Madrid', '912345678'),
    ('23456789B', 'Juan', 'García López', 'Av. Reforma 42, Barcelona', '934567890'),
    ('34567890C', 'Ana', 'Martínez Sánchez', 'Plaza Central 7, Valencia', '963214587'),
    ('45678901D', 'Carlos', 'Hernández Gómez', 'Calle Real 15, Sevilla', '954123698'),
    ('56789012E', 'Laura', 'Díaz Fernández', 'Paseo de la Paz 3, Bilbao', '944561237');
