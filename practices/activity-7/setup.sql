USE Alumnos;

CREATE TABLE IF NOT EXISTS Asignaturas (
    Cod_Asignatura INT AUTO_INCREMENT PRIMARY KEY,
    Asignatura VARCHAR(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS Asignaturas_Alumno (
    id INT AUTO_INCREMENT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL,
    Cod_Asignatura INT NOT NULL,
    FOREIGN KEY (Cod_Asignatura) REFERENCES Asignaturas(Cod_Asignatura)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO Asignaturas (Cod_Asignatura, Asignatura) VALUES
    (1, 'Desarrollo de Aplicaciones Web'),
    (2, 'Bases de Datos'),
    (3, 'Redes de Computadoras'),
    (4, 'Inteligencia Artificial'),
    (5, 'Sistemas Operativos');

INSERT IGNORE INTO Asignaturas_Alumno (DNI, Cod_Asignatura) VALUES
    ('12345678A', 1),
    ('12345678A', 2),
    ('12345678A', 4),
    ('23456789B', 1),
    ('23456789B', 3),
    ('23456789B', 5),
    ('34567890C', 2),
    ('34567890C', 4),
    ('45678901D', 1),
    ('45678901D', 5),
    ('56789012E', 3),
    ('56789012E', 4);
