USE railway;

DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS restaurantes;
DROP TABLE IF EXISTS Repartidor;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Platos;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS restaurante;


CREATE TABLE restaurante (
    id_restaurante INT AUTO_INCREMENT PRIMARY KEY,
    nombre_res VARCHAR(100) NOT NULL,
    ubicacion_res VARCHAR(100) NOT NULL,
    calificacion INT
);


CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY
);


CREATE TABLE Platos (
    id_plato INT AUTO_INCREMENT PRIMARY KEY,
    nombre_pla VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    categoria ENUM('Entrada','Plato Fuerte','Postre','Bebida') NOT NULL,
    disponible BOOLEAN DEFAULT TRUE
);


CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_client VARCHAR(100) NOT NULL,
    telefono_client VARCHAR(100),
    correo VARCHAR(100),
    direccion VARCHAR (100)
);