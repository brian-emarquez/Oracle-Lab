-- =====================================================================
-- 01 - Crear el usuario/esquema CURSOS
-- Ejecutar conectado como SYSTEM a la PDB (Service Name: FREEPDB1)
-- =====================================================================

-- Debe mostrar FREEPDB1 (no FREE)
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS contenedor FROM dual;

CREATE USER cursos IDENTIFIED BY cursos123
  QUOTA UNLIMITED ON users;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE TO cursos;
