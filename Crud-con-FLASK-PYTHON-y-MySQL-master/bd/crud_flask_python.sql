-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-10-2025 a las 19:31:41
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `crud_flask_python`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carros`
--

CREATE TABLE `carros` (
  `id` int(11) NOT NULL,
  `marca` varchar(45) NOT NULL,
  `modelo` varchar(45) NOT NULL,
  `year` varchar(45) NOT NULL,
  `color` varchar(45) NOT NULL,
  `puertas` varchar(45) NOT NULL,
  `favorito` varchar(45) NOT NULL,
  `foto` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carros`
--

INSERT INTO `carros` (`id`, `marca`, `modelo`, `year`, `color`, `puertas`, `favorito`, `foto`) VALUES
(1, 'BMW', 'BMW X7', '2022', 'Gris', '4', 'Si', 'R5Q2IZSTU6BVDWL3CA9H.png'),
(2, 'Ford', 'CAMIONETA', '2022', 'Blanco', '4', 'Si', 'ZHKTJE319UCDIB6F7A_5.png'),
(3, 'Chevrolet', 'Onix Turbo', '2013', 'Blanco', '2', 'No', 'IMWSBJD4O1UCA97N_R0P.jpg'),
(7, 'Toyota', 'Avalon', '2018', 'Gris', '2', 'No', '4IQKOW_31NFYL7BU9TPM.png'),
(8, 'Chevrolet', 'werqqwre', '2015', 'Rojo', '4', 'Si', 'Z1UR8IQMVSE3JWDLFNOT.jpg'),
(11, 'pepe', 'pepe', '2022', 'Rojo', '2', 'Si', '509WX8RH7ZP1B3QIG2CM.png'),
(22, 'mnmn', 'mnmn', '2020', 'Rojo', '2', 'Si', '9GXMFL2P1K0RS5V64J_D.png'),
(23, 'po', 'po', '2021', 'Plata', '2', 'Si', 'CWQGEZ4UDFN9O3B_MS1V.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `fecha_registro`) VALUES
(21, 'admin', 'juan@gmail.com', 'scrypt:32768:8:1$mTRAaBdcHddOWiCl$d51d900281827cefc4b915efd1788397773810b696ea4559f2293142c4603c9baa7e380d5a7a506469a9d4408bd222b43bfb4d8f98e707cb5f94f50db1eb32d6', '2025-10-15 16:25:18'),
(23, 'pepe', 'admin@gmail.com', 'scrypt:32768:8:1$7zGenzD71wxU81UY$3f91675ef7c2bf06c8016253e20843f761596b3b2240f36ee3537e57c5ed1d116a1dec9ce64e90b06facdd1b385bfcca6d273ef0975cb619dccd6b2f96c0fd5c', '2025-10-15 16:27:03'),
(24, 'pepe', 'pppp@gmail.com', 'scrypt:32768:8:1$DCyKGOh6wPDyrel7$84785260d9d1a5a876c1307dc047ce82f04eb4d978626ae31fe5ebddbc73dc88432ab7264c31273755558ce44b8d2cb999b1ec99eb630a4998e3c52e056c5547', '2025-10-15 16:29:38'),
(25, 'pepe', 'tope@gmail.com', 'scrypt:32768:8:1$021uxJno0BIMsGBc$ded61e3ac1ea72c35382e3de86448a7f99a10c21dc275bccdae232b44b4108d2b002565a3aa676d8110a899ac9688e95207b57af6d0cf2eb572f5b1e031f2d6b', '2025-10-15 16:35:12');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carros`
--
ALTER TABLE `carros`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carros`
--
ALTER TABLE `carros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
