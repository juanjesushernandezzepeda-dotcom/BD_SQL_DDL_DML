-- =========================================================
-- SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- SCRIPT DE CONSULTAS
-- =========================================================

USE biblioteca_academica;


-- =========================================================
-- 1. LISTAR TODOS LOS LIBROS
-- SELECT
-- =========================================================

SELECT *
FROM libros;


-- =========================================================
-- 2. MOSTRAR LIBROS POR CATEGORÍA
-- JOIN + ORDER BY
-- =========================================================

SELECT
    l.id_libro,
    l.titulo,
    c.nombre AS categoria,
    l.editorial,
    l.existencias
FROM libros l
INNER JOIN categorias c
    ON l.id_categoria = c.id_categoria
ORDER BY c.nombre, l.titulo;


-- =========================================================
-- 3. MOSTRAR LIBROS PRESTADOS POR USUARIO
-- CONSULTA CON MÚLTIPLES TABLAS
-- =========================================================

SELECT
    u.nombre,
    u.apellido,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
INNER JOIN detalle_prestamo dp
    ON p.id_prestamo = dp.id_prestamo
INNER JOIN libros l
    ON dp.id_libro = l.id_libro
ORDER BY u.nombre;


-- =========================================================
-- 4. MOSTRAR PRÉSTAMOS VENCIDOS
-- WHERE
-- =========================================================

SELECT
    p.id_prestamo,
    u.nombre,
    u.apellido,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM prestamos p
INNER JOIN usuarios u
    ON p.id_usuario = u.id_usuario
WHERE p.estado = 'Vencido'
ORDER BY p.fecha_limite;


-- =========================================================
-- 5. MOSTRAR AUTORES CON MÁS LIBROS REGISTRADOS
-- GROUP BY + COUNT + ORDER BY
-- =========================================================

SELECT
    a.id_autor,
    a.nombre,
    a.apellido,
    COUNT(la.id_libro) AS total_libros
FROM autores a
INNER JOIN libro_autor la
    ON a.id_autor = la.id_autor
GROUP BY
    a.id_autor,
    a.nombre,
    a.apellido
ORDER BY total_libros DESC;


-- =========================================================
-- 6. MOSTRAR NÚMERO DE PRÉSTAMOS POR CATEGORÍA
-- MÚLTIPLES TABLAS + GROUP BY
-- =========================================================

SELECT
    c.nombre AS categoria,
    COUNT(DISTINCT p.id_prestamo) AS total_prestamos
FROM categorias c
INNER JOIN libros l
    ON c.id_categoria = l.id_categoria
INNER JOIN detalle_prestamo dp
    ON l.id_libro = dp.id_libro
INNER JOIN prestamos p
    ON dp.id_prestamo = p.id_prestamo
GROUP BY
    c.id_categoria,
    c.nombre
ORDER BY total_prestamos DESC;


-- =========================================================
-- 7. MOSTRAR USUARIOS CON MÁS PRÉSTAMOS
-- GROUP BY + COUNT
-- =========================================================

SELECT
    u.id_usuario,
    u.nombre,
    u.apellido,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
GROUP BY
    u.id_usuario,
    u.nombre,
    u.apellido
ORDER BY total_prestamos DESC;


-- =========================================================
-- 8. MOSTRAR LIBROS DISPONIBLES
-- WHERE + ORDER BY
-- =========================================================

SELECT
    id_libro,
    titulo,
    editorial,
    existencias
FROM libros
WHERE existencias > 0
ORDER BY titulo ASC;


-- =========================================================
-- 9. MOSTRAR HISTORIAL DE PRÉSTAMOS
-- CONSULTA CON VARIAS TABLAS
-- =========================================================

SELECT
    p.id_prestamo,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM prestamos p
INNER JOIN usuarios u
    ON p.id_usuario = u.id_usuario
INNER JOIN detalle_prestamo dp
    ON p.id_prestamo = dp.id_prestamo
INNER JOIN libros l
    ON dp.id_libro = l.id_libro
ORDER BY p.fecha_prestamo DESC;


-- =========================================================
-- 10. CONSULTA CON AL MENOS DOS TABLAS RELACIONADAS
-- LIBROS Y AUTORES
-- =========================================================

SELECT
    l.titulo AS libro,
    CONCAT(a.nombre, ' ', a.apellido) AS autor
FROM libros l
INNER JOIN libro_autor la
    ON l.id_libro = la.id_libro
INNER JOIN autores a
    ON la.id_autor = a.id_autor
ORDER BY l.titulo;


-- =========================================================
-- CONSULTA EXTRA 1
-- WHERE: MOSTRAR SOLO USUARIOS ESTUDIANTES
-- =========================================================

SELECT
    id_usuario,
    nombre,
    apellido,
    correo
FROM usuarios
WHERE tipo_usuario = 'Estudiante';


-- =========================================================
-- CONSULTA EXTRA 2
-- ORDER BY: LIBROS POR AÑO DE PUBLICACIÓN
-- =========================================================

SELECT
    titulo,
    anio_publicacion,
    editorial
FROM libros
ORDER BY anio_publicacion DESC;


-- =========================================================
-- CONSULTA EXTRA 3
-- HAVING: USUARIOS CON 2 O MÁS PRÉSTAMOS
-- =========================================================

SELECT
    u.nombre,
    u.apellido,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
GROUP BY
    u.id_usuario,
    u.nombre,
    u.apellido
HAVING COUNT(p.id_prestamo) >= 2
ORDER BY total_prestamos DESC;


-- =========================================================
-- CONSULTA EXTRA 4
-- SUBCONSULTA:
-- LIBROS CON EXISTENCIAS SUPERIORES AL PROMEDIO
-- =========================================================

SELECT
    titulo,
    existencias
FROM libros
WHERE existencias > (
    SELECT AVG(existencias)
    FROM libros
)
ORDER BY existencias DESC;


-- =========================================================
-- CONSULTA EXTRA 5
-- USUARIOS QUE TIENEN MULTA
-- =========================================================

SELECT
    u.nombre,
    u.apellido,
    m.monto,
    m.motivo,
    m.estado
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
INNER JOIN multas m
    ON p.id_prestamo = m.id_prestamo
ORDER BY m.monto DESC;