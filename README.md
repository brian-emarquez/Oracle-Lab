# ORACLE_LAB

Laboratorio para practicar SQL con **Oracle Database 23ai Free** en Docker, usando **DBeaver** como cliente.

Base de datos de ejemplo: **plataforma de cursos virtuales**.

## Modelo de datos

```
DOCENTES (1) ──< CURSOS (1) ──< MATRICULAS >── (1) ESTUDIANTES
```

| Tabla        | Descripción                              |
|--------------|------------------------------------------|
| `docentes`   | Profesores y su especialidad             |
| `cursos`     | Cursos con precio, horas y docente       |
| `estudiantes`| Alumnos registrados                      |
| `matriculas` | Inscripción de un estudiante en un curso, con fecha y nota |

## Requisitos

- Docker con la imagen de Oracle Database Free
- DBeaver (u Oracle SQL Developer)

## Conexión

| Campo        | Valor        |
|--------------|--------------|
| Host         | `localhost`  |
| Puerto       | `1521`       |
| Service Name | `FREEPDB1`   |

> Usar **Service Name**, no SID. El usuario debe crearse en la PDB (`FREEPDB1`), no en la CDB (`FREE`).

## Cómo usarlo

| Orden | Script | Conectado como |
|-------|--------|----------------|
| 1 | `scripts/01_crear_usuario.sql`  | `SYSTEM` |
| 2 | `scripts/02_crear_tablas.sql`   | `cursos` / `cursos123` |
| 3 | `scripts/03_insertar_datos.sql` | `cursos` |
| 4 | `scripts/04_ejercicios.sql`     | `cursos` |
| — | `scripts/99_reset.sql` (empezar de cero) | `cursos` |

En DBeaver: **Alt+X** ejecuta el script completo; **Ctrl+Enter** ejecuta solo la sentencia bajo el cursor.

> Las credenciales de este repo son solo para un entorno local de práctica.
