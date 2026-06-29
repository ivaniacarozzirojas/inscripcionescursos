CREATE DATABASE inscripciones_cursos_db;
USE inscripciones_cursos_db;
CREATE TABLE estudiantes (
    id      INT           NOT NULL AUTO_INCREMENT,
    nombre  VARCHAR(100)  NOT NULL,
    edad    INT           NOT NULL,

    PRIMARY KEY (id)
);
CREATE TABLE cursos (
    id        INT           NOT NULL AUTO_INCREMENT,
    nombre    VARCHAR(100)  NOT NULL,
    duracion  INT           NOT NULL,

    PRIMARY KEY (id)
);
CREATE TABLE inscripciones (
    id_estudiante  INT  NOT NULL,
    id_curso       INT  NOT NULL,

    PRIMARY KEY (id_estudiante, id_curso),

    CONSTRAINT fk_inscripciones_estudiante
        FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_inscripciones_curso
        FOREIGN KEY (id_curso)
        REFERENCES cursos (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
INSERT INTO estudiantes (nombre, edad) VALUES
('Ana García',      22),
('Carlos Pérez',    25),
('María López',     20),
('Juan Martínez',   23),
('Sofía Rodríguez', 21);
INSERT INTO cursos (nombre, duracion) VALUES
('Java Spring Boot', 120),
('MySQL Avanzado',    60),
('Diseño Web',        80),
('Git y GitHub',      40);

INSERT INTO inscripciones (id_estudiante, id_curso) VALUES
(1, 1), (1, 2),
(2, 1), (2, 3),
(3, 2), (3, 4),
(4, 1), (4, 2), (4, 3),
(5, 1);
SELECT *FROM estudiantes;
SELECT * FROM cursos;
SELECT * FROM inscripciones;
SELECT
    e.id      AS estudiante_id,
    e.nombre  AS estudiante,
    e.edad,
    c.nombre  AS curso,
    c.duracion
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
LEFT JOIN cursos c        ON i.id_curso = c.id
ORDER BY e.id;
SELECT
    e.id      AS estudiante_id,
    e.nombre  AS estudiante,
    e.edad,
    c.nombre  AS curso
FROM estudiantes e
JOIN inscripciones i ON e.id    = i.id_estudiante
JOIN cursos c        ON c.id    = i.id_curso
WHERE c.nombre = 'Java Spring Boot'
ORDER BY e.nombre;
SELECT
    e.nombre  AS estudiante,
    c.id      AS curso_id,
    c.nombre  AS curso,
    c.duracion
FROM cursos c
JOIN inscripciones i ON c.id    = i.id_curso
JOIN estudiantes e   ON e.id    = i.id_estudiante
WHERE e.nombre = 'Ana García'
ORDER BY c.nombre;
SELECT
    c.nombre        AS curso,
    c.duracion,
    COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre, c.duracion
ORDER BY total_estudiantes DESC;
SELECT
    e.id      AS estudiante_id,
    e.nombre  AS estudiante,
    e.edad
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL
ORDER BY e.nombre;
INSERT INTO estudiantes (nombre, edad) VALUES ('Pedro Soto', 24);
SELECT
    e.id      AS estudiante_id,
    e.nombre  AS estudiante,
    e.edad
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL
ORDER BY e.nombre;