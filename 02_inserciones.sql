-- =========================================================
-- SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- SCRIPT DE INSERCIÓN DE DATOS
-- =========================================================

USE biblioteca_academica;


-- =========================================================
-- 1. INSERTAR CATEGORÍAS
-- =========================================================

INSERT INTO biblioteca_academica.categorias
(nombre, descripcion)
VALUES
('Informática', 'Libros relacionados con programación, sistemas y tecnología'),
('Matemáticas', 'Libros relacionados con cálculo, álgebra y matemáticas'),
('Ciencias', 'Libros relacionados con física, astronomía y ciencias'),
('Literatura', 'Novelas y obras literarias'),
('Historia', 'Libros relacionados con acontecimientos históricos'),
('Administración', 'Libros relacionados con negocios y administración');


-- =========================================================
-- 2. INSERTAR AUTORES
-- =========================================================

INSERT INTO autores (nombre, apellido, nacionalidad) VALUES
('Robert', 'Martin', 'Estadounidense'),
('Gabriel', 'García Márquez', 'Colombiana'),
('George', 'Orwell', 'Británica'),
('Isaac', 'Asimov', 'Estadounidense'),
('Julio', 'Cortázar', 'Argentina'),
('Stephen', 'Hawking', 'Británica'),
('Yuval', 'Harari', 'Israelí'),
('Mario', 'Vargas Llosa', 'Peruana');


-- =========================================================
-- 3. INSERTAR USUARIOS
-- =========================================================

INSERT INTO usuarios
(nombre, apellido, correo, telefono, tipo_usuario, fecha_registro)
VALUES
('Juan', 'Pérez', 'juan.perez@escuela.edu', '5551000001', 'Estudiante', '2026-01-15'),
('María', 'López', 'maria.lopez@escuela.edu', '5551000002', 'Estudiante', '2026-02-10'),
('Carlos', 'García', 'carlos.garcia@escuela.edu', '5551000003', 'Profesor', '2026-02-18'),
('Ana', 'Martínez', 'ana.martinez@escuela.edu', '5551000004', 'Estudiante', '2026-03-05'),
('Luis', 'Hernández', 'luis.hernandez@escuela.edu', '5551000005', 'Profesor', '2026-03-20'),
('Sofía', 'Ramírez', 'sofia.ramirez@escuela.edu', '5551000006', 'Estudiante', '2026-04-02'),
('Diego', 'Torres', 'diego.torres@escuela.edu', '5551000007', 'Estudiante', '2026-04-15'),
('Laura', 'Sánchez', 'laura.sanchez@escuela.edu', '5551000008', 'Profesor', '2026-05-01');


-- =========================================================
-- 4. INSERTAR LIBROS
-- =========================================================

INSERT INTO biblioteca_academica.libros
(titulo, isbn, anio_publicacion, editorial, existencias, id_categoria)
VALUES
(
'Código Limpio',
'9780132350884',
2008,
'Prentice Hall',
5,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Informática')
),
(
'Arquitectura Limpia',
'9780134494166',
2017,
'Prentice Hall',
4,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Informática')
),
(
'Introducción a los Algoritmos',
'9780262046305',
2022,
'MIT Press',
3,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Informática')
),
(
'Cálculo Diferencial',
'9786075265154',
2018,
'Cengage Learning',
6,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Matemáticas')
),
(
'Álgebra Lineal',
'9786071507600',
2013,
'McGraw-Hill',
4,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Matemáticas')
),
(
'Breve Historia del Tiempo',
'9788498923690',
1988,
'Crítica',
5,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Ciencias')
),
(
'Fundación',
'9788497599245',
1951,
'Debolsillo',
3,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Ciencias')
),
(
'Cien Años de Soledad',
'9780307474728',
1967,
'Sudamericana',
7,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Literatura')
),
(
'1984',
'9780451524935',
1949,
'Signet Classics',
5,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Literatura')
),
(
'Rayuela',
'9788437604572',
1963,
'Cátedra',
4,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Literatura')
),
(
'Sapiens',
'9780062316097',
2011,
'Harper',
6,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Historia')
),
(
'Historia del Mundo',
'9788491043807',
2016,
'Alianza',
2,
(SELECT id_categoria FROM biblioteca_academica.categorias WHERE nombre = 'Historia')
);
-- =========================================================
-- 5. RELACIONAR LIBROS CON AUTORES
-- =========================================================

INSERT INTO libro_autor (id_libro, id_autor) VALUES

-- Robert Martin
(1, 1),
(2, 1),

-- Stephen Hawking
(6, 6),

-- Isaac Asimov
(7, 4),

-- Gabriel García Márquez
(8, 2),

-- George Orwell
(9, 3),

-- Julio Cortázar
(10, 5),

-- Yuval Harari
(11, 7);


-- =========================================================
-- 6. INSERTAR PRÉSTAMOS
-- =========================================================

INSERT INTO prestamos
(id_usuario, fecha_prestamo, fecha_limite, estado)
VALUES
(1, '2026-07-15', '2026-07-29', 'Vencido'),
(2, '2026-07-20', '2026-08-03', 'Vencido'),
(3, '2026-08-01', '2026-08-15', 'Prestado'),
(1, '2026-06-10', '2026-06-24', 'Devuelto'),
(4, '2026-08-03', '2026-08-17', 'Prestado'),
(5, '2026-07-10', '2026-07-24', 'Devuelto'),
(6, '2026-08-05', '2026-08-19', 'Prestado'),
(1, '2026-08-06', '2026-08-20', 'Prestado'),
(7, '2026-07-01', '2026-07-15', 'Devuelto'),
(2, '2026-08-07', '2026-08-21', 'Prestado');
-- =========================================================
-- 7. INSERTAR DETALLE DE LOS PRÉSTAMOS
-- =========================================================

INSERT INTO biblioteca_academica.detalle_prestamo
(id_prestamo, id_libro, cantidad)
VALUES
(1, 1, 1),
(1, 4, 1),
(2, 8, 1),
(3, 5, 1),
(3, 6, 1),
(4, 9, 1),
(5, 6, 1),
(6, 11, 1),
(7, 2, 1),
(8, 7, 1),
(8, 3, 1),
(9, 10, 1),
(10, 12, 1);


-- =========================================================
-- 8. INSERTAR DEVOLUCIONES
-- =========================================================

INSERT INTO devoluciones
(id_prestamo, id_libro, fecha_devolucion, estado_libro)
VALUES
(4, 9, '2026-06-22', 'Bueno'),
(6, 11, '2026-07-22', 'Bueno'),
(9, 10, '2026-07-14', 'Bueno');


-- =========================================================
-- 9. INSERTAR MULTAS
-- =========================================================

INSERT INTO multas
(id_prestamo, monto, motivo, estado)
VALUES
(1, 50.00, 'Retraso en la devolución de libros', 'Pendiente'),
(2, 30.00, 'Retraso en la devolución de libro', 'Pendiente');


-- =========================================================
-- COMPROBACIÓN DE DATOS
-- =========================================================

SELECT * FROM categorias;

SELECT * FROM autores;

SELECT * FROM usuarios;

SELECT * FROM libros;

SELECT * FROM libro_autor;

SELECT * FROM prestamos;

SELECT * FROM detalle_prestamo;

SELECT * FROM devoluciones;

SELECT * FROM multas;