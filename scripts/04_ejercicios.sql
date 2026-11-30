-- =====================================================================
-- 04 - Ejercicios de práctica (Ctrl+Enter para ejecutar uno por uno)
-- =====================================================================

-- ===== Nivel 1: Consultas básicas =====
-- 1. Todos los cursos
SELECT * FROM cursos;

-- 2. Cursos que cuestan más de 150
SELECT * FROM cursos WHERE precio > 150;

-- 3. Estudiantes de Arequipa
SELECT * FROM estudiantes WHERE ciudad = 'Arequipa';

-- 4. Cursos del más caro al más barato
SELECT titulo, precio FROM cursos ORDER BY precio DESC;

-- ===== Nivel 2: JOIN =====
-- 5. Cada curso con su docente
SELECT c.titulo, d.nombre AS docente
FROM cursos c
JOIN docentes d ON d.id_docente = c.id_docente;

-- 6. Cursos que lleva Ana Mamani
SELECT c.titulo
FROM matriculas m
JOIN estudiantes e ON e.id_estudiante = m.id_estudiante
JOIN cursos c      ON c.id_curso      = m.id_curso
WHERE e.nombre = 'Ana Mamani';

-- 7. Estudiantes sin matrícula
SELECT e.nombre
FROM estudiantes e
LEFT JOIN matriculas m ON m.id_estudiante = e.id_estudiante
WHERE m.id_matricula IS NULL;

-- ===== Nivel 3: Agrupar y contar =====
-- 8. Alumnos por curso
SELECT c.titulo, COUNT(m.id_matricula) AS alumnos
FROM cursos c
LEFT JOIN matriculas m ON m.id_curso = c.id_curso
GROUP BY c.titulo;

-- 9. Nota promedio por curso (AVG ignora NULL)
SELECT c.titulo, ROUND(AVG(m.nota), 2) AS promedio
FROM cursos c
JOIN matriculas m ON m.id_curso = c.id_curso
GROUP BY c.titulo;

-- 10. Ingresos por curso
SELECT c.titulo, COUNT(m.id_matricula) * c.precio AS ingresos
FROM cursos c
LEFT JOIN matriculas m ON m.id_curso = c.id_curso
GROUP BY c.titulo, c.precio
ORDER BY ingresos DESC;
