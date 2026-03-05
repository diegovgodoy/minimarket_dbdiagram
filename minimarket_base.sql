CREATE SCHEMA IF NOT EXISTS `minimarket` DEFAULT CHARACTER SET utf8 ;
USE `minimarket` ;

CREATE TABLE `Cliente` (
  `id_cliente` int PRIMARY KEY NOT NULL,
  `nombre` varchar(50),
  `telefono` varchar(255) UNIQUE
);

CREATE TABLE `Factura` (
  `id_factura` int PRIMARY KEY NOT NULL,
  `fecha` date,
  `total` decimal(10,2),
  `id_cliente` int NOT NULL
);

CREATE TABLE `Detalle_Factura` (
  `id` int PRIMARY KEY NOT NULL,
  `cantidad` int,
  `precio_unitario` decimal(10,2),
  `id_factura` int NOT NULL,
  `id_producto` int NOT NULL
);

CREATE TABLE `Producto` (
  `id_producto` int PRIMARY KEY NOT NULL,
  `nombre` varchar(50),
  `precio` decimal(10,2)
);

ALTER TABLE `Factura` ADD FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_cliente`);

ALTER TABLE `Detalle_Factura` ADD FOREIGN KEY (`id_factura`) REFERENCES `Factura` (`id_factura`);

ALTER TABLE `Detalle_Factura` ADD FOREIGN KEY (`id_producto`) REFERENCES `Producto` (`id_producto`);
