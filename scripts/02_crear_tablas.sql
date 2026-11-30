-- =====================================================================
-- 02 - Crear tablas
-- Ejecutar conectado como CURSOS (Alt+X en DBeaver)
-- =====================================================================

CREATE TABLE docentes (
  id_docente   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre       VARCHAR2(100) NOT NULL,
  especialidad VARCHAR2(50)
);

CREATE TABLE cursos (
  id_curso     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  titulo       VARCHAR2(100) NOT NULL,
  precio       NUMBER(8,2) NOT NULL,
  horas        NUMBER,
  id_docente   NUMBER REFERENCES docentes(id_docente)
);

CREATE TABLE estudiantes (
  id_estudiante NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre        VARCHAR2(100) NOT NULL,
  email         VARCHAR2(100) UNIQUE,
  ciudad        VARCHAR2(50)
);

CREATE TABLE matriculas (
  id_matricula  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  id_estudiante NUMBER NOT NULL REFERENCES estudiantes(id_estudiante),
  id_curso      NUMBER NOT NULL REFERENCES cursos(id_curso),
  fecha         DATE DEFAULT SYSDATE,
  nota          NUMBER(4,2)
);
