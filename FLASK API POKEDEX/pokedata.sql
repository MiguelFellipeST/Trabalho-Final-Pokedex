-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 09-Jul-2023 às 20:12
-- Versão do servidor: 10.4.28-MariaDB
-- versão do PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `pokedata`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `pokemon`
--

CREATE TABLE `pokemon` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `regiao` varchar(200) DEFAULT NULL,
  `jogo` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `pokemon`
--

INSERT INTO `pokemon` (`id`, `nome`, `numero`, `regiao`, `jogo`) VALUES
(1, 'Bulbasaur', 1, 'Kanto', 'Fire Red'),
(2, 'Ivysaur', 2, 'Kanto', 'Fire Red'),
(3, 'Venusaur', 3, 'Kanto', 'Fire Red'),
(4, 'Charmander', 4, 'Kanto', 'Fire Red'),
(5, 'Charmeleon', 5, 'Kanto', 'Fire Red'),
(6, 'Charizard', 6, 'Kanto', 'Fire Red'),
(7, 'Squirtle', 7, 'Kanto', 'Fire Red'),
(8, 'Wartortle', 8, 'Kanto', 'Fire Red'),
(9, 'Blastoise', 9, 'Kanto', 'Fire Red'),
(10, 'Caterpie', 10, 'Kanto', 'Fire Red'),
(11, 'Metapod', 11, 'Kanto', 'Fire Red'),
(12, 'Butterfree', 12, 'Kanto', 'Fire Red'),
(13, 'Weedle', 13, 'Kanto', 'Fire Red'),
(14, 'Kakuna', 14, 'Kanto', 'Fire Red'),
(15, 'Beedrill', 15, 'Kanto', 'Fire Red'),
(16, 'Pidgey', 16, 'Kanto', 'Fire Red'),
(17, 'Pidgeotto', 17, 'Kanto', 'Fire Red'),
(18, 'Pidgeot', 18, 'Kanto', 'Fire Red'),
(152, 'Chikorita', 152, 'Johto', 'Gold & Silver'),
(153, 'Bayleef', 153, 'Johto', 'Gold & Silver'),
(154, 'Meganium', 154, 'Johto', 'Gold & Silver'),
(155, 'Cyndaquil', 155, 'Johto', 'Gold & Silver'),
(156, 'Quilava', 156, 'Johto', 'Gold & Silver'),
(157, 'Typhlosion', 157, 'Johto', 'Gold & Silver'),
(158, 'Totodile', 158, 'Johto', 'Gold & Silver'),
(159, 'Croconaw', 159, 'Johto', 'Gold & Silver'),
(160, 'Feraligatr', 160, 'Johto', 'Gold & Silver'),
(161, 'Sentret', 161, 'Johto', 'Gold & Silver'),
(162, 'Furret', 162, 'Johto', 'Gold & Silver'),
(163, 'Hoothoot', 163, 'Johto', 'Gold & Silver'),
(164, 'Noctowl', 164, 'Johto', 'Gold & Silver'),
(165, 'Ledyba', 165, 'Johto', 'Gold & Silver'),
(166, 'Ledian', 166, 'Johto', 'Gold & Silver'),
(252, 'Treecko', 252, 'Hoenn', 'Ruby/Sapphire'),
(253, 'Grovyle', 253, 'Hoenn', 'Ruby/Sapphire'),
(254, 'Sceptile', 254, 'Hoenn', 'Ruby/Sapphire'),
(255, 'Torchic', 255, 'Hoenn', 'Ruby/Sapphire'),
(256, 'Combusken', 256, 'Hoenn', 'Ruby/Sapphire'),
(257, 'Blaziken', 257, 'Hoenn', 'Ruby/Sapphire'),
(258, 'Mudkip', 258, 'Hoenn', 'Ruby/Sapphire'),
(259, 'Marshtomp', 259, 'Hoenn', 'Ruby/Sapphire'),
(260, 'Swampert', 260, 'Hoenn', 'Ruby/Sapphire'),
(261, 'Poochyena', 261, 'Hoenn', 'Ruby/Sapphire'),
(262, 'Mightyena', 262, 'Hoenn', 'Ruby/Sapphire'),
(263, 'Zigzagoon', 263, 'Hoenn', 'Ruby/Sapphire'),
(264, 'Linoone', 264, 'Hoenn', 'Ruby/Sapphire'),
(265, 'Wurmple', 265, 'Hoenn', 'Ruby/Sapphire'),
(387, 'Turtwig', 387, 'Sinnoh', 'Diamond/Pearl'),
(388, 'Grotle', 388, 'Sinnoh', 'Diamond/Pearl'),
(389, 'Torterra', 389, 'Sinnoh', 'Diamond/Pearl'),
(390, 'Chimchar', 390, 'Sinnoh', 'Diamond/Pearl'),
(391, 'Monferno', 391, 'Sinnoh', 'Diamond/Pearl'),
(392, 'Infernape', 392, 'Sinnoh', 'Diamond/Pearl'),
(393, 'Piplup', 393, 'Sinnoh', 'Diamond/Pearl'),
(394, 'Prinplup', 394, 'Sinnoh', 'Diamond/Pearl'),
(395, 'Empoleon', 395, 'Sinnoh', 'Diamond/Pearl'),
(396, 'Starly', 396, 'Sinnoh', 'Diamond/Pearl'),
(397, 'Staravia', 397, 'Sinnoh', 'Diamond/Pearl'),
(398, 'Staraptor', 398, 'Sinnoh', 'Diamond/Pearl');

-- --------------------------------------------------------

--
-- Estrutura da tabela `pokemon_tipo`
--

CREATE TABLE `pokemon_tipo` (
  `pokemon_id` int(11) NOT NULL,
  `tipo_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `pokemon_tipo`
--

INSERT INTO `pokemon_tipo` (`pokemon_id`, `tipo_id`) VALUES
(1, 1),
(1, 4),
(2, 1),
(2, 4),
(3, 1),
(3, 4),
(4, 2),
(5, 2),
(6, 2),
(6, 3),
(7, 5),
(8, 5),
(9, 5),
(10, 6),
(11, 6),
(12, 3),
(12, 6),
(13, 4),
(13, 6),
(14, 4),
(14, 6),
(15, 4),
(15, 6),
(16, 3),
(16, 7),
(17, 3),
(17, 7),
(18, 3),
(18, 7),
(152, 1),
(153, 1),
(154, 1),
(155, 2),
(156, 2),
(157, 2),
(158, 5),
(159, 5),
(160, 5),
(161, 7),
(162, 7),
(163, 3),
(163, 7),
(164, 3),
(164, 7),
(165, 3),
(165, 6),
(166, 3),
(166, 6),
(252, 1),
(253, 1),
(254, 1),
(255, 2),
(256, 2),
(256, 8),
(257, 2),
(257, 8),
(258, 5),
(259, 5),
(259, 9),
(260, 5),
(260, 9),
(261, 10),
(262, 10),
(263, 7),
(264, 7),
(265, 6),
(387, 1),
(388, 1),
(389, 1),
(389, 9),
(391, 2),
(391, 8),
(392, 2),
(392, 8),
(393, 5),
(394, 5),
(395, 5),
(395, 11),
(396, 3),
(396, 7),
(397, 3),
(397, 7),
(398, 3),
(398, 7);

-- --------------------------------------------------------

--
-- Estrutura da tabela `tipo`
--

CREATE TABLE `tipo` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `tipo`
--

INSERT INTO `tipo` (`id`, `nome`) VALUES
(1, 'planta'),
(2, 'fogo'),
(3, 'voador'),
(4, 'venenoso'),
(5, 'agua'),
(6, 'inseto'),
(7, 'normal'),
(8, 'lutador'),
(9, 'terra'),
(10, 'sombrio'),
(11, 'aço');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `pokemon`
--
ALTER TABLE `pokemon`
  ADD PRIMARY KEY (`id`);

--
-- Índices para tabela `pokemon_tipo`
--
ALTER TABLE `pokemon_tipo`
  ADD PRIMARY KEY (`pokemon_id`,`tipo_id`),
  ADD KEY `tipo_id` (`tipo_id`);

--
-- Índices para tabela `tipo`
--
ALTER TABLE `tipo`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `pokemon`
--
ALTER TABLE `pokemon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=399;

--
-- AUTO_INCREMENT de tabela `tipo`
--
ALTER TABLE `tipo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `pokemon_tipo`
--
ALTER TABLE `pokemon_tipo`
  ADD CONSTRAINT `pokemon_tipo_ibfk_1` FOREIGN KEY (`pokemon_id`) REFERENCES `pokemon` (`id`),
  ADD CONSTRAINT `pokemon_tipo_ibfk_2` FOREIGN KEY (`tipo_id`) REFERENCES `tipo` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
