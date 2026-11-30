-- =====================================================================
-- 03 - Datos de prueba
-- Ejecutar conectado como CURSOS (Alt+X en DBeaver)
-- =====================================================================

INSERT INTO docentes (nombre, especialidad) VALUES ('Carlos Quispe', 'Programación');
INSERT INTO docentes (nombre, especialidad) VALUES ('María Flores', 'Base de datos');
INSERT INTO docentes (nombre, especialidad) VALUES ('Diego Torres', 'Diseño');

INSERT INTO cursos (titulo, precio, horas, id_docente) VALUES ('Python desde cero', 150, 20, 1);
INSERT INTO cursos (titulo, precio, horas, id_docente) VALUES ('Django avanzado', 250, 30, 1);
INSERT INTO cursos (titulo, precio, horas, id_docente) VALUES ('SQL con Oracle', 200, 25, 2);
INSERT INTO cursos (titulo, precio, horas, id_docente) VALUES ('Figma básico', 100, 10, 3);

INSERT INTO estudiantes (nombre, email, ciudad) VALUES ('Ana Mamani', 'ana@mail.com', 'Arequipa');
INSERT INTO estudiantes (nombre, email, ciudad) VALUES ('José Huamán', 'jose@mail.com', 'Lima');
INSERT INTO estudiantes (nombre, email, ciudad) VALUES ('Lucía Ccama', 'lucia@mail.com', 'Cusco');
INSERT INTO estudiantes (nombre, email, ciudad) VALUES ('Pedro Condori', 'pedro@mail.com', 'Arequipa');

INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (1, 1, DATE '2025-03-01', 17);
INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (1, 3, DATE '2025-04-10', 15);
INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (2, 1, DATE '2025-03-05', 12);
INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (2, 2, DATE '2025-05-20', 14);
INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (3, 4, DATE '2025-06-15', 18);
INSERT INTO matriculas (id_estudiante, id_curso, fecha, nota) VALUES (3, 3, DATE '2025-07-01', NULL);

COMMIT;

-- Verificación
SELECT table_name FROM user_tables;
