-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-02-2026 a las 03:08:50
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
-- Base de datos: `sistema_ganadero`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `animales`
--

CREATE TABLE `animales` (
  `id` int(11) NOT NULL,
  `siniiga` varchar(50) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `raza` varchar(50) DEFAULT NULL,
  `sexo` enum('Macho','Hembra') DEFAULT NULL,
  `peso_actual` decimal(10,2) DEFAULT NULL,
  `propietario_id` int(11) DEFAULT NULL,
  `doc_certificado` varchar(255) DEFAULT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `en_venta` tinyint(1) DEFAULT 0,
  `precio_venta` decimal(10,2) DEFAULT 0.00,
  `estado_salud` enum('Sano','Enfermo','Cuarentena') DEFAULT 'Sano',
  `certificado_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `animales`
--

INSERT INTO `animales` (`id`, `siniiga`, `nombre`, `raza`, `sexo`, `peso_actual`, `propietario_id`, `doc_certificado`, `foto_url`, `en_venta`, `precio_venta`, `estado_salud`, `certificado_url`) VALUES
(1, '8532453453', 'Gasd', 'Angus', 'Hembra', 23.00, 2, 'uploads/animales_docs/697b27545dc7c.png', 'uploads/animales_fotos/697b27545d2b8.png', 0, 0.00, 'Sano', NULL),
(3, '8532453457', 'victor', 'Angus', 'Macho', 457.00, 1, 'uploads/animales_docs/697b8473c15d3.png', 'uploads/animales_fotos/697b8473c0e72.png', 1, 500.00, 'Sano', NULL),
(4, '54654546', 'ñl', 'Angus', 'Hembra', 5475.00, 1, 'uploads/animales_docs/697b8a7d2233f.pdf', 'uploads/animales_fotos/697b8a7d21a42.png', 0, 0.00, 'Sano', NULL),
(5, '4587326', 'ww', 'Angus', 'Hembra', 100.00, 1, NULL, 'uploads/1769712522_697bab8a1af9c.png', 0, 0.00, 'Sano', ''),
(6, '24685', 'WILLI', 'Angus', 'Hembra', 100.00, 1, 'uploads/animales_docs/1769737215_697c0bffe3686.pdf', 'uploads/animales_fotos/1769737215_697c0bffe2f84.png', 0, 0.00, 'Cuarentena', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_medico`
--

CREATE TABLE `historial_medico` (
  `id` int(11) NOT NULL,
  `animal_id` int(11) DEFAULT NULL,
  `tipo_evento` enum('Vacuna','Enfermedad','Revision','Curacion') NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `historial_medico`
--

INSERT INTO `historial_medico` (`id`, `animal_id`, `tipo_evento`, `descripcion`, `fecha`) VALUES
(1, 3, 'Enfermedad', 'vomita ', '2026-01-29 10:41:00'),
(2, 4, 'Curacion', 'nada', '2026-01-29 10:41:21'),
(3, 4, 'Vacuna', '2', '2026-01-29 12:49:12'),
(4, 4, 'Vacuna', 'g', '2026-01-29 12:49:19'),
(5, 4, 'Enfermedad', 'l', '2026-01-29 12:52:15'),
(6, 3, 'Enfermedad', 'ñ', '2026-01-29 19:04:58'),
(7, 6, 'Vacuna', '2\r\n', '2026-01-29 19:40:27'),
(8, 6, 'Revision', 'SIN NOVEDAD', '2026-01-29 19:40:39'),
(9, 6, 'Enfermedad', 'GRIPE', '2026-01-29 19:40:51'),
(10, 6, 'Enfermedad', 'GRIPE', '2026-01-29 19:45:04'),
(11, 6, 'Enfermedad', 'GRIPE MATA PERROS', '2026-01-29 19:45:26'),
(12, 6, 'Vacuna', 'h', '2026-01-29 22:39:02'),
(13, 6, 'Vacuna', 'h', '2026-01-29 22:39:10'),
(14, 6, 'Vacuna', 'j', '2026-01-29 22:39:18'),
(15, 6, 'Vacuna', 'l', '2026-02-04 14:32:25'),
(16, 6, 'Enfermedad', 'kkkk', '2026-02-25 12:18:28'),
(17, 6, 'Enfermedad', 'k', '2026-02-25 12:19:01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `id` int(11) NOT NULL,
  `emisor_id` int(11) DEFAULT NULL,
  `receptor_id` int(11) DEFAULT NULL,
  `mensaje` text DEFAULT NULL,
  `leido` tinyint(1) DEFAULT 0,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `mensajes`
--

INSERT INTO `mensajes` (`id`, `emisor_id`, `receptor_id`, `mensaje`, `leido`, `fecha`) VALUES
(1, 1, 2, 'hola', 1, '2026-01-29 09:23:31'),
(2, 1, 2, 'gi', 1, '2026-01-29 09:23:34'),
(3, 1, 2, 'gggg', 1, '2026-01-29 17:19:50'),
(4, 1, 2, 'hghghgh', 1, '2026-01-29 17:19:54'),
(5, 1, 2, 'edededededed', 1, '2026-01-29 18:54:09'),
(6, 1, 2, 'dededede', 1, '2026-01-29 18:54:11'),
(7, 1, 2, 'deeded', 1, '2026-01-29 18:54:12'),
(8, 1, 2, 'dwded', 1, '2026-01-29 18:54:13'),
(9, 1, 2, 'KKKK', 1, '2026-01-30 01:15:25'),
(10, 1, 2, 'KKK', 1, '2026-01-30 01:15:26'),
(11, 1, 2, 'hola', 1, '2026-01-30 04:39:50'),
(12, 1, 2, 'hola', 1, '2026-01-30 04:39:54'),
(13, 2, 1, 'hi mu', 0, '2026-01-30 04:41:50'),
(14, 2, 1, 'he quiero una mu con papel ', 0, '2026-01-30 04:43:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `remo`
--

CREATE TABLE `remo` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `animal_id` int(11) DEFAULT NULL,
  `origen` varchar(100) DEFAULT NULL,
  `destino` varchar(100) DEFAULT NULL,
  `fecha_salida` datetime DEFAULT current_timestamp(),
  `doc_guia_transito` varchar(255) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `remo`
--

INSERT INTO `remo` (`id`, `usuario_id`, `animal_id`, `origen`, `destino`, `fecha_salida`, `doc_guia_transito`, `estado`) VALUES
(1, 1, 3, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 10:08:26', 'uploads/remo_docs/697b85fa065eb.pdf', 'Pendiente'),
(2, 1, 3, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 10:08:41', 'uploads/remo_docs/697b860947864.pdf', 'Pendiente'),
(3, 1, 3, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 10:25:48', 'uploads/remo_docs/697b8a0c747c5.png', 'Pendiente'),
(4, 1, 3, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 10:26:03', 'uploads/remo_docs/697b8a1ba2c7e.pdf', 'Pendiente'),
(5, 1, 3, 'rancho la paz', 'rastro municipal', '2026-01-29 10:26:47', 'uploads/remo_docs/697b8a47bb725.png', 'Pendiente'),
(6, 1, 6, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 19:41:15', 'uploads/remo_docs/1769737275_697c0c3b9e5c4.png', 'Pendiente'),
(7, 1, 6, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 19:48:54', 'uploads/remo_docs/1769737734_697c0e06b0751.pdf', 'Pendiente'),
(8, 1, 6, 'Durango, DGO', 'Durango,Canatlan', '2026-01-29 22:40:38', 'uploads/remo_docs/1769748038_697c36467c370.png', 'Pendiente'),
(9, 1, 6, 'Durango, DGO', 'Durango,Canatlan', '2026-02-04 14:33:08', 'uploads/remo_docs/1770237188_6983ad040b5b0.png', 'Pendiente'),
(10, 1, 6, 'Durango, DGO', 'canaclan', '2026-02-25 12:19:41', 'uploads/remo_docs/1772043581_699f3d3d8ebb1.pdf', 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `tipo` enum('ganadero','veterinario','admin') NOT NULL,
  `finca` varchar(100) DEFAULT NULL,
  `upp` varchar(50) DEFAULT NULL,
  `clave_fiel` varchar(100) DEFAULT NULL,
  `doc_identidad` varchar(255) DEFAULT NULL,
  `doc_propiedad` varchar(255) DEFAULT NULL,
  `doc_servicios` varchar(255) DEFAULT NULL,
  `firma_jefe1` varchar(255) DEFAULT NULL,
  `firma_jefe2` varchar(255) DEFAULT NULL,
  `descripcion_profesional` text DEFAULT NULL,
  `union_id` varchar(50) DEFAULT NULL,
  `reporte_creacion` text DEFAULT NULL,
  `validado` tinyint(1) DEFAULT 0,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `aprobado` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `usuario`, `password`, `nombre`, `telefono`, `fecha_nacimiento`, `tipo`, `finca`, `upp`, `clave_fiel`, `doc_identidad`, `doc_propiedad`, `doc_servicios`, `firma_jefe1`, `firma_jefe2`, `descripcion_profesional`, `union_id`, `reporte_creacion`, `validado`, `fecha_registro`, `aprobado`) VALUES
(1, 'admin', 'admin123', 'Administrador Principal', NULL, NULL, 'admin', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Cuenta maestra del sistema', NULL, NULL, 1, '2026-01-29 09:12:04', 1),
(2, 'gil', 'gil123', 'Gilberto Emilio Hernandez Ruvalcaba ', '6182105890', '2005-04-09', 'ganadero', 'durchin', '2313212', '131432432', 'uploads/usuarios_docs/697b26da51f0a.png', 'uploads/usuarios_docs/697b26da52451.pdf', 'uploads/usuarios_docs/697b26da525fa.pdf', 'uploads/firmas_admin/697b26da5304b.png', 'uploads/firmas_admin/697b26da53492.png', '', '', '', 1, '2026-01-29 09:22:34', 1),
(3, 'ale', 'ale123', 'alejandro', '618754281', '2025-01-31', 'veterinario', '', '', '', 'uploads/usuarios_docs/697b83dd5bcb5.pdf', '', '', '', '', '34ddgsfsfs', '', '', 1, '2026-01-29 15:59:25', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `valoraciones`
--

CREATE TABLE `valoraciones` (
  `id` int(11) NOT NULL,
  `veterinario_id` int(11) DEFAULT NULL,
  `ganadero_id` int(11) DEFAULT NULL,
  `estrellas` int(11) DEFAULT NULL CHECK (`estrellas` >= 1 and `estrellas` <= 5),
  `comentario` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `valoraciones`
--

INSERT INTO `valoraciones` (`id`, `veterinario_id`, `ganadero_id`, `estrellas`, `comentario`, `fecha`) VALUES
(1, 3, 1, 5, 'bueno pero llega tarde', '2026-01-29 16:00:55');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `animales`
--
ALTER TABLE `animales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `siniiga` (`siniiga`),
  ADD KEY `propietario_id` (`propietario_id`);

--
-- Indices de la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `animal_id` (`animal_id`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emisor_id` (`emisor_id`),
  ADD KEY `receptor_id` (`receptor_id`);

--
-- Indices de la tabla `remo`
--
ALTER TABLE `remo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- Indices de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `veterinario_id` (`veterinario_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `animales`
--
ALTER TABLE `animales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `remo`
--
ALTER TABLE `remo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `animales`
--
ALTER TABLE `animales`
  ADD CONSTRAINT `animales_ibfk_1` FOREIGN KEY (`propietario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  ADD CONSTRAINT `historial_medico_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animales` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`emisor_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mensajes_ibfk_2` FOREIGN KEY (`receptor_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `remo`
--
ALTER TABLE `remo`
  ADD CONSTRAINT `remo_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `valoraciones`
--
ALTER TABLE `valoraciones`
  ADD CONSTRAINT `valoraciones_ibfk_1` FOREIGN KEY (`veterinario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
