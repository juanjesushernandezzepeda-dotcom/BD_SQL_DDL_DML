CREATE DATABASE IF NOT EXISTS biblioteca_academica
DEFAULT CHARACTER SET utf8mb4;
USE biblioteca_academica;
USE biblioteca_academica;

SHOW TABLES;
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    tipo_usuario VARCHAR(20) NOT NULL,
    fecha_registro DATE NOT NULL
) ENGINE=InnoDB;
SHOW TABLES;
CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(200)
) ENGINE=InnoDB;
SHOW TABLES;
CREATE TABLE autores (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    nacionalidad VARCHAR(50)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    anio_publicacion INT,
    editorial VARCHAR(100),
    existencias INT NOT NULL CHECK (existencias >= 0),
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_categoria)
    REFERENCES categorias(id_categoria)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS libro_autor (
    id_libro INT NOT NULL,
    id_autor INT NOT NULL,

    PRIMARY KEY (id_libro, id_autor),

    FOREIGN KEY (id_libro)
    REFERENCES libros(id_libro),

    FOREIGN KEY (id_autor)
    REFERENCES autores(id_autor)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,

    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS detalle_prestamo (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    id_libro INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),

    FOREIGN KEY (id_prestamo)
    REFERENCES prestamos(id_prestamo),

    FOREIGN KEY (id_libro)
    REFERENCES libros(id_libro)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS devoluciones (
    id_devolucion INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_devolucion DATE NOT NULL,
    estado_libro VARCHAR(30),

    FOREIGN KEY (id_prestamo)
    REFERENCES prestamos(id_prestamo),

    FOREIGN KEY (id_libro)
    REFERENCES libros(id_libro)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS multas (
    id_multa INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL CHECK (monto >= 0),
    motivo VARCHAR(150),
    estado VARCHAR(20) NOT NULL,

    FOREIGN KEY (id_prestamo)
    REFERENCES prestamos(id_prestamo)
) ENGINE=InnoDB;
SELECT * FROM usuarios;
SELECT * FROM libros;
SELECT * FROM prestamos;
SELECT * FROM detalle_prestamo

SELECT id_prestamo, id_usuario, fecha_prestamo
FROM biblioteca_academica.prestamos;