-- =========================================================
-- SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- OPERACIONES UPDATE Y DELETE
-- =========================================================

USE biblioteca_academica;


-- =========================================================
-- 1. UPDATE - ACTUALIZAR TELÉFONO DE UN USUARIO
-- =========================================================

UPDATE usuarios
SET telefono = '555994461'
WHERE correo = 'juan.pjesusz@escuela.edu';

-- Comprobar actualización
SELECT *
FROM usuarios
WHERE correo = 'juan.perez@escuela.edu';


-- =========================================================
-- 2. UPDATE - ACTUALIZAR EXISTENCIAS DE UN LIBRO
-- =========================================================

UPDATE libros
SET existencias = 6
WHERE isbn = '9780132350884';

-- Comprobar actualización
SELECT *
FROM libros
WHERE isbn = '9780132350884';


-- =========================================================
-- 3. UPDATE - CAMBIAR ESTADO DE UNA MULTA
-- =========================================================

UPDATE multas
SET estado = 'Pagada'
WHERE id_multa = 1;

-- Comprobar actualización
SELECT *
FROM multas;


-- =========================================================
-- 4. DELETE - ELIMINAR UN AUTOR SIN LIBROS RELACIONADOS
-- =========================================================

DELETE FROM autores
WHERE nombre = 'Mario'
AND apellido = 'Vargas Llosa';

-- Comprobar eliminación
SELECT *
FROM autores;