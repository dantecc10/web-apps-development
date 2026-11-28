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

INSERT INTO Datos_Alumnos (Nombre, Apellidos, DNI) VALUES
    ('María', 'Pérez Rodríguez', '12345678A'),
    ('Juan', 'García López', '23456789B'),
    ('Ana', 'Martínez Sánchez', '34567890C'),
    ('Carlos', 'Hernández Gómez', '45678901D'),
    ('Laura', 'Díaz Fernández', '56789012E');
