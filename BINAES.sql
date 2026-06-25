-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 25-06-2026 a las 18:12:46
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
-- Base de datos: `binaes`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `descripcion`) VALUES
(1, 'novela', 'Obras de ficción narrativa extensa'),
(2, 'ciencia ficción', 'Literatura especulativa y futurista'),
(3, 'historia', 'Hechos y eventos históricos documentados'),
(4, 'filosofía', 'Pensamiento, lógica y reflexión humana'),
(5, 'matemáticas', 'Ciencias exactas y cálculo'),
(6, 'física', 'Estudio de la materia y energía'),
(7, 'química', 'Composición y propiedades de la materia'),
(8, 'biología', 'Estudio de los seres vivos'),
(9, 'computación', 'Tecnología, programación y sistemas'),
(10, 'arte', 'Expresión artística y visual'),
(11, 'música', 'Teoría musical y biografías'),
(12, 'poesía', 'Literatura en verso y métrica'),
(13, 'terror', 'Narrativa de suspenso y miedo'),
(14, 'romance', 'Historias de amor y relaciones'),
(15, 'aventura', 'Narrativa de acción y exploración'),
(16, 'economía', 'Finanzas, mercados y desarrollo'),
(17, 'psicología', 'Comportamiento y mente humana'),
(18, 'sociología', 'Estudio de la sociedad'),
(19, 'derecho', 'Leyes, normas y jurisprudencia'),
(20, 'medicina', 'Ciencias de la salud'),
(21, 'geografía', 'Estudio del espacio y territorio'),
(22, 'política', 'Sistemas de gobierno y poder'),
(23, 'religión', 'Fe, espiritualidad y teología'),
(24, 'deportes', 'Actividad física y competencia'),
(25, 'cocina', 'Gastronomía y recetas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('activo','inactivo','suspendido') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombre`, `apellido`, `email`, `telefono`, `direccion`, `fecha_registro`, `estado`) VALUES
(1, 'Carlos', 'Martínez', 'carlos.martinez@gmail.com', '7890-1234', 'Col. Escalón, San Salvador', '2023-01-10 14:00:00', 'activo'),
(2, 'María', 'López', 'maria.lopez@gmail.com', '7812-3456', 'Res. Las Palmas, Santa Ana', '2023-02-14 15:30:00', 'activo'),
(3, 'José', 'García', 'jose.garcia@hotmail.com', '7823-4567', 'Barrio San Jacinto, SS', '2023-03-05 16:00:00', 'activo'),
(4, 'Ana', 'Rodríguez', 'ana.rodriguez@gmail.com', '7834-5678', 'Col. Miramonte, SS', '2023-03-20 17:00:00', 'activo'),
(5, 'Luis', 'Hernández', 'luis.hernandez@yahoo.com', '7845-6789', 'Apopa, San Salvador', '2023-04-01 14:30:00', 'inactivo'),
(6, 'Sofía', 'Pérez', 'sofia.perez@gmail.com', '7856-7890', 'Soyapango, San Salvador', '2023-04-15 15:00:00', 'activo'),
(7, 'Diego', 'González', 'diego.gonzalez@gmail.com', '7867-8901', 'Santa Tecla, La Libertad', '2023-05-02 16:30:00', 'activo'),
(8, 'Valeria', 'Torres', 'valeria.torres@gmail.com', '7878-9012', 'Antiguo Cuscatlán, La Libertad', '2023-05-18 17:30:00', 'activo'),
(9, 'Roberto', 'Flores', 'roberto.flores@hotmail.com', '7889-0123', 'San Miguel, San Miguel', '2023-06-01 14:00:00', 'suspendido'),
(10, 'Fernanda', 'Ramírez', 'fernanda.ramirez@gmail.com', '7890-1235', 'Usulután, Usulután', '2023-06-20 15:00:00', 'activo'),
(11, 'Andrés', 'Cruz', 'andres.cruz@gmail.com', '7801-2346', 'Zacatecoluca, La Paz', '2023-07-05 16:00:00', 'activo'),
(12, 'Daniela', 'Morales', 'daniela.morales@gmail.com', '7812-3457', 'Chalatenango, Chalatenango', '2023-07-22 17:00:00', 'activo'),
(13, 'Miguel', 'Jiménez', 'miguel.jimenez@yahoo.com', '7823-4568', 'Cojutepeque, Cuscatlán', '2023-08-10 14:30:00', 'activo'),
(14, 'Isabella', 'Reyes', 'isabella.reyes@gmail.com', '7834-5679', 'San Vicente, San Vicente', '2023-08-25 15:30:00', 'inactivo'),
(15, 'Alejandro', 'Castro', 'alejandro.castro@gmail.com', '7845-6790', 'Ahuachapán, Ahuachapán', '2023-09-08 16:30:00', 'activo'),
(16, 'Camila', 'Ortiz', 'camila.ortiz@hotmail.com', '7856-7891', 'Metapán, Santa Ana', '2023-09-25 17:30:00', 'activo'),
(17, 'Eduardo', 'Vargas', 'eduardo.vargas@gmail.com', '7867-8902', 'La Unión, La Unión', '2023-10-12 14:00:00', 'activo'),
(18, 'Natalia', 'Soto', 'natalia.soto@gmail.com', '7878-9013', 'Sensuntepeque, Cabañas', '2023-10-28 15:00:00', 'activo'),
(19, 'Ricardo', 'Mendoza', 'ricardo.mendoza@yahoo.com', '7889-0124', 'Ilobasco, Cabañas', '2023-11-14 16:00:00', 'suspendido'),
(20, 'Laura', 'Silva', 'laura.silva@gmail.com', '7890-1236', 'San Francisco Gotera, Morazán', '2023-11-30 17:00:00', 'activo'),
(21, 'Pablo', 'Núñez', 'pablo.nunez@gmail.com', '7801-2347', 'Nejapa, San Salvador', '2023-12-10 14:30:00', 'activo'),
(22, 'Gabriela', 'Aguilar', 'gabriela.aguilar@gmail.com', '7812-3458', 'Quezaltepeque, La Libertad', '2024-01-05 15:30:00', 'activo'),
(23, 'Sebastián', 'Vásquez', 'sebastian.vasquez@gmail.com', '7823-4569', 'Ciudad Delgado, San Salvador', '2024-01-20 16:30:00', 'activo'),
(24, 'Lucía', 'Ramos', 'lucia.ramos@hotmail.com', '7834-5680', 'Tonacatepeque, San Salvador', '2024-02-08 17:30:00', 'activo'),
(25, 'Fernando', 'Guzmán', 'fernando.guzman@gmail.com', '7845-6791', 'Ilopango, San Salvador', '2024-02-25 14:00:00', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros`
--

CREATE TABLE `libros` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `autor` varchar(150) NOT NULL,
  `isbn` varchar(20) NOT NULL,
  `editorial` varchar(150) DEFAULT NULL,
  `anio_publicacion` year(4) DEFAULT NULL,
  `cantidad_total` int(11) DEFAULT 1,
  `cantidad_disponible` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libros`
--

INSERT INTO `libros` (`id`, `categoria_id`, `titulo`, `autor`, `isbn`, `editorial`, `anio_publicacion`, `cantidad_total`, `cantidad_disponible`) VALUES
(1, 1, 'Cien años de soledad', 'Gabriel García Márquez', '978-0307474728', 'Sudamericana', '1967', 5, 3),
(2, 2, 'Dune', 'Frank Herbert', '978-0441013593', 'Chilton Books', '1965', 4, 2),
(3, 3, 'Sapiens', 'Yuval Noah Harari', '978-0062316097', 'Harper Collins', '2011', 3, 1),
(4, 4, 'El mundo de Sofía', 'Jostein Gaarder', '978-8498381498', 'Siruela', '1991', 4, 4),
(5, 5, 'El hombre que calculaba', 'Malba Tahan', '978-9681659516', 'Ediciones Melo', '1938', 3, 2),
(6, 6, 'Una breve historia del tiempo', 'Stephen Hawking', '978-0553380163', 'Bantam Books', '1988', 4, 3),
(7, 7, 'El universo en tus manos', 'Christophe Galfard', '978-8408152521', 'Planeta', '2015', 2, 2),
(8, 8, 'El gen egoísta', 'Richard Dawkins', '978-0198788607', 'Oxford University', '1976', 3, 1),
(9, 9, 'El lenguaje de programación C', 'Brian Kernighan', '978-0131103627', 'Prentice Hall', '1978', 5, 3),
(10, 10, 'El arte y la percepción visual', 'Rudolf Arnheim', '978-8420691213', 'Alianza Editorial', '1954', 2, 2),
(11, 11, 'Esto es lo que hay', 'Leonard Bernstein', '978-9681625481', 'FCE', '1954', 2, 1),
(12, 12, 'Veinte poemas de amor', 'Pablo Neruda', '978-8420412063', 'Alianza', '1924', 6, 5),
(13, 13, 'It', 'Stephen King', '978-1501156700', 'Scribner', '1986', 4, 2),
(14, 14, 'Orgullo y prejuicio', 'Jane Austen', '978-0141439518', 'Penguin Classics', '0000', 5, 4),
(15, 15, 'La isla del tesoro', 'Robert L. Stevenson', '978-8414018781', 'Anaya', '0000', 3, 3),
(16, 16, 'El capital', 'Karl Marx', '978-8446002338', 'Akal', '0000', 3, 1),
(17, 17, 'El hombre en busca de sentido', 'Viktor Frankl', '978-8425432460', 'Herder', '1946', 5, 3),
(18, 18, 'La imaginación sociológica', 'C. Wright Mills', '978-0195133730', 'Oxford', '1959', 2, 2),
(19, 19, 'Instituciones de derecho civil', 'Federico Puig Peña', '978-8430909063', 'EDERSA', '1954', 3, 2),
(20, 20, 'El médico de familia', 'Augusto Cury', '978-8408068808', 'Planeta', '2003', 4, 3),
(21, 21, 'Atlas del mundo', 'National Geographic', '978-8482986180', 'RBA', '2010', 2, 2),
(22, 22, 'El príncipe', 'Nicolás Maquiavelo', '978-8420650876', 'Alianza', '0000', 5, 4),
(23, 23, 'La Biblia', 'Varios autores', '978-0718023522', 'Sociedades Bíblicas', '0000', 3, 3),
(24, 24, 'Fútbol total', 'Johan Cruyff', '978-8415242840', 'Corner', '2012', 3, 2),
(25, 25, 'El arte de cocinar', 'Auguste Escoffier', '978-8408009306', 'Planeta', '1903', 4, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `multas`
--

CREATE TABLE `multas` (
  `id` int(11) NOT NULL,
  `prestamo_id` int(11) DEFAULT NULL,
  `monto` decimal(8,2) NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `fecha_multa` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado_pago` enum('pendiente','pagado') DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `multas`
--

INSERT INTO `multas` (`id`, `prestamo_id`, `monto`, `motivo`, `fecha_multa`, `estado_pago`) VALUES
(1, 12, 50.00, 'Retraso en devolución', '2024-01-15 06:00:00', 'pagado'),
(2, 7, 25.00, 'Retraso en devolución', '2024-01-20 06:00:00', 'pendiente'),
(3, 23, 150.00, 'Daño al material', '2024-02-03 06:00:00', 'pagado'),
(4, 5, 200.00, 'Pérdida del material', '2024-02-10 06:00:00', 'pendiente'),
(5, 31, 75.00, 'Retraso en devolución', '2024-02-18 06:00:00', ''),
(6, 14, 50.00, 'Retraso en devolución', '2024-03-05 06:00:00', 'pagado'),
(7, 9, 300.00, 'Pérdida del material', '2024-03-12 06:00:00', 'pendiente'),
(8, 42, 100.00, 'Daño al material', '2024-03-20 06:00:00', 'pagado'),
(9, 18, 25.00, 'Retraso en devolución', '2024-04-02 06:00:00', 'pagado'),
(10, 36, 50.00, 'Retraso en devolución', '2024-04-15 06:00:00', 'pendiente'),
(11, 3, 175.00, 'Daño al material', '2024-04-22 06:00:00', ''),
(12, 27, 250.00, 'Pérdida del material', '2024-05-08 06:00:00', 'pendiente'),
(13, 11, 50.00, 'Retraso en devolución', '2024-05-14 06:00:00', 'pagado'),
(14, 45, 25.00, 'Retraso en devolución', '2024-05-28 06:00:00', 'pendiente'),
(15, 19, 125.00, 'Daño al material', '2024-06-10 06:00:00', 'pagado'),
(16, 33, 75.00, 'Retraso en devolución', '2024-06-18 06:00:00', ''),
(17, 6, 200.00, 'Pérdida del material', '2024-07-03 06:00:00', 'pagado'),
(18, 22, 50.00, 'Retraso en devolución', '2024-07-15 06:00:00', 'pendiente'),
(19, 48, 100.00, 'Daño al material', '2024-07-22 06:00:00', 'pagado'),
(20, 15, 25.00, 'Retraso en devolución', '2024-08-05 06:00:00', 'pendiente'),
(21, 29, 350.00, 'Pérdida del material', '2024-08-18 06:00:00', ''),
(22, 8, 50.00, 'Retraso en devolución', '2024-09-02 06:00:00', 'pagado'),
(23, 37, 80.00, 'Daño al material', '2024-09-15 06:00:00', 'pendiente'),
(24, 41, 25.00, 'Retraso en devolución', '2024-10-01 06:00:00', 'pagado'),
(25, 16, 150.00, 'Incumplimiento de contrato', '2024-10-14 06:00:00', 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `libro_id` int(11) DEFAULT NULL,
  `fecha_prestamo` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_devolucion_esperada` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `fecha_devolucion_real` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `estado` enum('activo','devuelto','vencido') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prestamos`
--

INSERT INTO `prestamos` (`id`, `cliente_id`, `libro_id`, `fecha_prestamo`, `fecha_devolucion_esperada`, `fecha_devolucion_real`, `estado`) VALUES
(1, 3, 7, '2024-01-05 06:00:00', '2024-01-19 06:00:00', '2024-01-18 06:00:00', 'devuelto'),
(2, 8, 12, '2024-01-10 06:00:00', '2024-01-24 06:00:00', '2026-06-25 16:11:05', ''),
(3, 1, 5, '2024-01-15 06:00:00', '2024-01-29 06:00:00', '2024-01-28 06:00:00', 'devuelto'),
(4, 5, 9, '2024-01-22 06:00:00', '2024-02-05 06:00:00', '2026-06-25 16:11:05', 'activo'),
(5, 2, 14, '2024-01-25 06:00:00', '2024-02-08 06:00:00', '2024-02-10 06:00:00', 'devuelto'),
(6, 7, 3, '2024-02-01 06:00:00', '2024-02-15 06:00:00', '2026-06-25 16:11:05', ''),
(7, 4, 18, '2024-02-05 06:00:00', '2024-02-19 06:00:00', '2024-02-18 06:00:00', 'devuelto'),
(8, 9, 6, '2024-02-10 06:00:00', '2024-02-24 06:00:00', '2026-06-25 16:11:05', 'activo'),
(9, 6, 11, '2024-02-15 06:00:00', '2024-03-01 06:00:00', '2024-02-27 06:00:00', 'devuelto'),
(10, 10, 2, '2024-02-20 06:00:00', '2024-03-05 06:00:00', '2026-06-25 16:11:05', ''),
(11, 2, 16, '2024-03-01 06:00:00', '2024-03-15 06:00:00', '2024-03-14 06:00:00', 'devuelto'),
(12, 5, 8, '2024-03-05 06:00:00', '2024-03-19 06:00:00', '2026-06-25 16:11:05', 'activo'),
(13, 1, 20, '2024-03-10 06:00:00', '2024-03-24 06:00:00', '2024-03-26 06:00:00', 'devuelto'),
(14, 8, 4, '2024-03-15 06:00:00', '2024-03-29 06:00:00', '2026-06-25 16:11:05', ''),
(15, 3, 13, '2024-03-20 06:00:00', '2024-04-03 06:00:00', '2024-04-02 06:00:00', 'devuelto'),
(16, 7, 17, '2024-04-01 06:00:00', '2024-04-15 06:00:00', '2026-06-25 16:11:05', 'activo'),
(17, 4, 1, '2024-04-05 06:00:00', '2024-04-19 06:00:00', '2024-04-21 06:00:00', 'devuelto'),
(18, 9, 10, '2024-04-10 06:00:00', '2024-04-24 06:00:00', '2026-06-25 16:11:05', ''),
(19, 6, 15, '2024-04-15 06:00:00', '2024-04-29 06:00:00', '2024-04-28 06:00:00', 'devuelto'),
(20, 10, 19, '2024-04-20 06:00:00', '2024-05-04 06:00:00', '2026-06-25 16:11:05', 'activo'),
(21, 2, 22, '2024-05-01 06:00:00', '2024-05-15 06:00:00', '2026-06-25 16:11:05', ''),
(22, 5, 25, '2024-05-05 06:00:00', '2024-05-19 06:00:00', '2024-05-18 06:00:00', 'devuelto'),
(23, 1, 21, '2024-05-10 06:00:00', '2024-05-24 06:00:00', '2026-06-25 16:11:05', ''),
(24, 8, 24, '2024-05-15 06:00:00', '2024-05-29 06:00:00', '2024-05-28 06:00:00', 'devuelto'),
(25, 3, 23, '2024-05-20 06:00:00', '2024-06-03 06:00:00', '2026-06-25 16:11:05', 'activo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `libros`
--
ALTER TABLE `libros`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `isbn` (`isbn`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `multas`
--
ALTER TABLE `multas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prestamo_id` (`prestamo_id`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `libro_id` (`libro_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `libros`
--
ALTER TABLE `libros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `multas`
--
ALTER TABLE `multas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `libros`
--
ALTER TABLE `libros`
  ADD CONSTRAINT `libros_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`);

--
-- Filtros para la tabla `multas`
--
ALTER TABLE `multas`
  ADD CONSTRAINT `multas_ibfk_1` FOREIGN KEY (`prestamo_id`) REFERENCES `prestamos` (`id`);

--
-- Filtros para la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD CONSTRAINT `prestamos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `prestamos_ibfk_2` FOREIGN KEY (`libro_id`) REFERENCES `libros` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
