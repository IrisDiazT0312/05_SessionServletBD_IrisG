SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `alumnos`
 (
  `NL`      int(11) NOT NULL,
  `Nombre`  varchar(50) NOT NULL,
  `Paterno` varchar(50) NOT NULL,
  `Materno` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `alumnos` (`NL`, `Nombre`, `Paterno`, `Materno`) VALUES
                        (1, 'Iris', 'Torres', 'Díaz');

CREATE TABLE `usuarios` 
(
  `id`               int(11)      NOT NULL,
  `nombre`           varchar(100) NOT NULL,
  `apellido_paterno` varchar(100) NOT NULL,
  `apellido_materno` varchar(100) NOT NULL,
  `correo`           varchar(150) NOT NULL,
  `password`         varchar(255) NOT NULL,
  `codigo`           varchar(10)             DEFAULT NULL,
  `verificado`       tinyint(1)   NOT NULL   DEFAULT 0,
  `activo`           tinyint(1)   NOT NULL   DEFAULT 1,
  `creado_en`        timestamp    NOT NULL   DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `apellido_paterno`, `apellido_materno`, `correo`, `password`, `codigo`, `verificado`, `activo`, `creado_en`) VALUES
(6, 'Iris Gabriela Torres Díaz', '', '', '57231900081_i@utrng.edu.mx', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', NULL, 1, 1, '2026-07-03 16:45:47'),
(7, 'Iris Gabriela', 'Torres', 'Diaz', 'torresiris183@gmail.com', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', NULL, 1, 1, '2026-07-03 16:52:15');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`NL`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

DELIMITER $$
--
-- Evento con tiempo para validacion correo
--
CREATE DEFINER=`root`@`localhost` EVENT `limpiar_usuarios_no_verificados` ON SCHEDULE EVERY 1 MINUTE STARTS '2026-07-03 10:45:49' ON COMPLETION NOT PRESERVE ENABLE DO DELETE FROM usuarios 
  WHERE verificado = 0 
    AND creado_en < NOW() - INTERVAL 1 MINUTE$$

DELIMITER ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
