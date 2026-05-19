-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 19, 2026 at 05:45 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_dontono`
--

-- --------------------------------------------------------

--
-- Table structure for table `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen2` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `categoria`, `stock`, `imagen`, `imagen2`) VALUES
(1, 'Martillo', 'Martillo de acero resistente', 10.50, 'Herramientas', 12, 'hammer.png', NULL),
(2, 'Tornillo', 'Tornillo para madera', 0.25, 'Construcción', 200, 'screw.png', NULL),
(3, 'Llave Spanner', 'Llave ajustable', 15.00, 'Herramientas', 15, 'spanner.png', NULL),
(4, 'Woodburning Pen', 'Herramienta para grabado en madera', 25.00, 'Herramientas', 10, 'woodburning pen.png', NULL),
(5, 'Llave Wrench', 'Llave inglesa resistente.', 18.00, 'Herramientas', 12, 'wrench.png', NULL),
(13, 'bosch', 'kwidjpofejpoe', 89.00, 'Herramientas', 15, 'o275004v54_lv11110812lv13201715hugks093_24Dentes.webp', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sucursales`
--

CREATE TABLE `sucursales` (
  `sucursalID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `horario` varchar(100) NOT NULL,
  `imagen` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sucursales`
--

INSERT INTO `sucursales` (`sucursalID`, `nombre`, `direccion`, `telefono`, `horario`, `imagen`) VALUES
(1, 'Sucursal Central San Miguel', 'Av. Roosevelt Sur, Frente a Centro Comercial, San Miguel', '+503 2660-0000', 'Mon - Sat: 7:30 AM - 5:30 PM', 'san_miguel.jpg'),
(2, 'Sucursal San Salvador', 'Alameda Juan Pablo II, Edificio #12, San Salvador', '+503 2250-0000', 'Mon - Sat: 8:00 AM - 5:00 PM', 'san_salvador.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `usuarioID` int(11) NOT NULL,
  `nombre` varchar(25) NOT NULL,
  `correo` varchar(25) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`usuarioID`, `nombre`, `correo`, `password`, `rol`) VALUES
(1, 'natalyd dc', 'naty9130@gmail.com', '$2y$10$3SFcO6nxyfYvApK100/.5eom6JJMTw1VdFLEmIyNCE5M.INNlk2Wu', 'usuario'),
(2, 'odadu cor', 'odadu@gmail.com', '$2y$10$fXy/0awRg8/9aJE4p6swVege39tq8beXQufoEj.DjuaS3/5XB1YDi', 'usuario'),
(3, 'odadu cornejo', 'odadu12@gmail.com', '$2y$10$x6JcmkomUzfXa3UTScaHBuYNaTRpGlX2L1Spk0GNpL8UiVwtEi982', 'usuario'),
(4, 'fatima', 'fatima@gmail.com', '$2y$10$5lQsJgb0AspQJivu47q9cuqoVBS6UVsNaCvU8WbTYIFlwXuQcNUa2', 'usuario'),
(5, 'Milena', 'milena@gmail.com', '$2y$10$N6Ens.23nmGnL7Q14cqaVuWTCtPfHXN9IlkaKA2vsFUMjgM0MtReW', 'usuario'),
(6, 'fatima', 'milena1@gmail.com', '$2y$10$a3Dvfd2EQNf.Ba6VQ818Peu8BVvzhx2dUo0i.VVKg/BUm/3TZXKdm', 'usuario'),
(7, 'oscar', 'oscar@gmail.com', '$2y$10$scR0L2Q0vbRGGZ4ZtGArHua6i.B7Q0olAUg/56pYdlOV6EHysIAcO', 'usuario'),
(8, 'natadi', 'odaducorn1@gmail.com', '$2y$10$RJxHHNo4iL5gehpmj09kKehnLVNwqWLZbwRDokTFQzVNKG.3ZwGmm', 'usuario'),
(11, 'nataly', 'keru@gamil.com', '$2y$10$29ealE2DhUQpOcGpDYrjHev.2kKzTZcwL3MkQhgP6cwWio8i/f6eq', 'usuario'),
(12, 'jose', 'jose@gmail.com', '$2y$10$bUGRkCb.vIYKKM1SdU4MZeFQ0RtkJHmSr/aLj45fJUFHvwtRGjC3i', 'usuario'),
(13, 'odadu', 'odaduCorn@gmail.com', '$2y$10$lcTVdRy/RqdAbakinHFhfulRodHTSQycLa1e0EQwxYPDSYiOAC4wW', 'usuario'),
(14, 'admin Don toño', 'admin@gmail.com', '$2y$10$lcTVdRy/RqdAbakinHFhfulRodHTSQycLa1e0EQwxYPDSYiOAC4wW', 'admin'),
(15, 'arthur', 'arthur@gmail.com', '$2y$10$BZeU6mKsxjIf87mH6D7kd.1dv8ad9PZQE16bRKXsRDPTTqdtXi8lO', 'usuario'),
(16, 'ellie', 'ellie@gmail.com', '$2y$10$Cs3MKwus03bjsjwFnjXmEuwFGkJ5c6W6ukcFQtOLEYo5gXpd5ct.S', 'usuario'),
(17, 'dazai', 'dazai@gmail.com', '$2y$10$Kt.HZr4e8CFcXgIQy6T/su/Sxv0IOENqQTOska9KS9Pp9ld4r.uUi', 'usuario');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`sucursalID`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuarioID`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `sucursales`
--
ALTER TABLE `sucursales`
  MODIFY `sucursalID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuarioID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
