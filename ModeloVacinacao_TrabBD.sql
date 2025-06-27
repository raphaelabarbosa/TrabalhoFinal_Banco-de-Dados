-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Tempo de geração: 27/06/2025 às 06:31
-- Versão do servidor: 8.0.40
-- Versão do PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `ModeloVacinacao_TrabBD`
--

DELIMITER $$
--
-- Procedimentos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `MostrarPacientesComVacinaVencida` ()   BEGIN
    SELECT
        pf.nome AS NomePaciente,
        v.dataVacinacao,
        vac.nome AS NomeVacina,
        l.numero AS Lote,
        l.validade AS DataValidadeLote
    FROM
        vacinacao v
    JOIN
        pessoaFisica pf ON v.paciente_id = pf.id
    JOIN
        lote l ON v.lote_id = l.id
    JOIN
        vacina vac ON l.vacina_id = vac.id
    WHERE
        v.dataVacinacao > l.validade;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `RelatorioDeVacinacaoComCursor` ()   BEGIN
    -- Variáveis para armazenar os dados do cursor
    DECLARE done INT DEFAULT FALSE;
    DECLARE data_vacinacao DATE;
    DECLARE nome_paciente VARCHAR(100);
    DECLARE numero_lote INT;
    DECLARE nome_fabricante VARCHAR(100);
    DECLARE resultado_final TEXT DEFAULT '';

    -- Declaração do Cursor
    DECLARE cur_vacinacao CURSOR FOR
        SELECT
            v.dataVacinacao,
            pf.nome,
            l.numero,
            pj.nomeFantasia
        FROM
            vacinacao v
        JOIN pessoaFisica pf ON v.paciente_id = pf.id
        JOIN lote l ON v.lote_id = l.id
        JOIN vacina vac ON l.vacina_id = vac.id
        JOIN pessoaJuridica pj ON vac.laboratorio_id = pj.id
        ORDER BY v.dataVacinacao;

    -- Handler para quando o cursor não encontrar mais linhas
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Abrindo o cursor
    OPEN cur_vacinacao;

    read_loop: LOOP
        -- Obtendo a próxima linha
        FETCH cur_vacinacao INTO data_vacinacao, nome_paciente, numero_lote, nome_fabricante;

        -- Se não houver mais linhas, sai do loop
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Concatenando o resultado em uma única string
        SET resultado_final = CONCAT(
            resultado_final,
            'Data: ', data_vacinacao,
            ', Paciente: ', nome_paciente,
            ', Lote: ', numero_lote,
            ', Fabricante: ', nome_fabricante,
            '\n'
        );
    END LOOP;

    -- Fechando o cursor
    CLOSE cur_vacinacao;

    -- Exibindo o resultado final
    SELECT resultado_final AS Relatorio;

END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cidade`
--

CREATE TABLE `cidade` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `estado_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cidade`
--

INSERT INTO `cidade` (`id`, `nome`, `estado_id`) VALUES
(1, 'Rio de Janeiro', 1),
(2, 'Jackson', 2),
(3, 'Lisboa', 3),
(4, 'São Paulo', 4),
(5, 'La paz', 5),
(6, 'Munique', 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `doenca`
--

CREATE TABLE `doenca` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `doenca`
--

INSERT INTO `doenca` (`id`, `nome`) VALUES
(1, 'Gripe (Influenza)'),
(2, 'Tétano'),
(3, 'Sarampo'),
(4, 'Hepatite B'),
(5, 'Poliomielite');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estado`
--

CREATE TABLE `estado` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `pais_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `estado`
--

INSERT INTO `estado` (`id`, `nome`, `pais_id`) VALUES
(1, 'Rio de Janeiro', 1),
(2, 'Mississippi', 3),
(3, 'Lisboa', 5),
(4, 'São Paulo', 1),
(5, 'Baixa Califórnia do Sul', 2),
(6, 'Baviera', 4);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `fabricantes_vacinas_fulljoin`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `fabricantes_vacinas_fulljoin` (
`fabricante_id` int
,`fabricante_nome` varchar(100)
,`vacina_id` int
,`vacina_nome` varchar(100)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `lote`
--

CREATE TABLE `lote` (
  `id` int NOT NULL,
  `numero` int NOT NULL,
  `fabricacao` date NOT NULL,
  `validade` date NOT NULL,
  `quantidade` int NOT NULL,
  `ml` float NOT NULL,
  `vacina_id` int NOT NULL
) ;

--
-- Despejando dados para a tabela `lote`
--

INSERT INTO `lote` (`id`, `numero`, `fabricacao`, `validade`, `quantidade`, `ml`, `vacina_id`) VALUES
(1, 2025001, '2024-01-15', '2025-01-15', 50, 0.5, 1),
(2, 2025002, '2025-02-20', '2027-02-20', 50, 0.5, 2),
(3, 2025003, '2025-03-10', '2026-09-10', 50, 0.5, 3),
(4, 2025004, '2025-04-05', '2027-04-05', 50, 1, 4),
(5, 2025005, '2024-05-30', '2025-11-30', 50, 0.5, 5),
(6, 2025006, '2025-06-01', '2026-06-01', 50, 0.5, 6);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `lotesvencidos`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `lotesvencidos` (
`id` int
,`numero` int
,`fabricacao` date
,`validade` date
,`quantidade` int
,`vacina_id` int
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `lotes_proximosourecentementevencidos`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `lotes_proximosourecentementevencidos` (
`id` int
,`numero` int
,`fabricacao` date
,`validade` date
,`quantidade` int
,`status` varchar(20)
);

-- --------------------------------------------------------

--
-- Estrutura para tabela `nacionalidade`
--

CREATE TABLE `nacionalidade` (
  `id` int NOT NULL,
  `pessoaFisica_id` int NOT NULL,
  `pais_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `nacionalidade`
--

INSERT INTO `nacionalidade` (`id`, `pessoaFisica_id`, `pais_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 5),
(4, 4, 2),
(5, 5, 3),
(6, 6, 4),
(7, 7, 1),
(8, 8, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pais`
--

CREATE TABLE `pais` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `pais`
--

INSERT INTO `pais` (`id`, `nome`) VALUES
(1, 'Brasil'),
(2, 'México'),
(3, 'Estados Unidos'),
(4, 'Alemanha'),
(5, 'Portugal');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pessoaFisica`
--

CREATE TABLE `pessoaFisica` (
  `id` int NOT NULL,
  `CPF` char(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `nomeSocial` varchar(100) DEFAULT NULL,
  `dataNacimento` date NOT NULL,
  `sexo` char(1) NOT NULL,
  `naturalidade_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `pessoaFisica`
--

INSERT INTO `pessoaFisica` (`id`, `CPF`, `nome`, `nomeSocial`, `dataNacimento`, `sexo`, `naturalidade_id`) VALUES
(1, '11122233344', 'Carlos Silva', NULL, '1980-05-15', 'M', 1),
(2, '22233344455', 'Maria Oliveira', NULL, '1992-11-20', 'F', 4),
(3, '33344455566', 'Antônio Sousa', NULL, '1975-01-30', 'M', 3),
(4, '44455566677', 'Pablo Cruz', NULL, '2000-07-22', 'M', 5),
(5, '55566677788', 'Chloe Rose', NULL, '1988-03-10', 'M', 2),
(6, '66677788899', 'Malu Hans', NULL, '1993-02-28', 'F', 6),
(7, '99911122233', 'Frederico Boller', NULL, '2003-12-11', 'M', 1),
(8, '99922233344', 'Taina Souza', NULL, '1990-06-20', 'F', 4),
(9, '99933344455', 'Renato Gonçalves', NULL, '1965-09-27', 'M', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pessoaJuridica`
--

CREATE TABLE `pessoaJuridica` (
  `id` int NOT NULL,
  `CNPJ` char(14) NOT NULL,
  `razaoSocial` varchar(100) NOT NULL,
  `nomeFantasia` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `pessoaJuridica`
--

INSERT INTO `pessoaJuridica` (`id`, `CNPJ`, `razaoSocial`, `nomeFantasia`) VALUES
(1, '11111111000111', 'Pfizer Inc.', 'Pfizer'),
(2, '22222222000222', 'Fundação Oswaldo Cruz', 'Fiocruz'),
(3, '33333333000333', 'Sinovac Biotech Ltd.', 'Sinovac'),
(4, '44444444000444', 'Instituto Butantan', 'Butantan'),
(5, '55555555000555', 'Johnson & Johnson', 'Janssen'),
(6, '66666666000666', 'Clínica da Família Ltda', 'Clínica da Família'),
(7, '77777777000777', 'Casa de Saúde Santa Therezinha Ltda.', 'Hospital Pan-Americano (Amil)'),
(8, '88888888000888', 'SMS Rio Centro de Referência Imunobiológicos Especiais Ap 21', 'Super Centro Carioca de Vacinação (SCCV)'),
(9, '99999999000999', 'Lapa Assistência Médica Ltda', 'Hospital Albert Sabin'),
(10, '91111111000999', 'Hosp Paulista S/C Ltda', 'Hosp Paulista');

-- --------------------------------------------------------

--
-- Estrutura para tabela `protecao`
--

CREATE TABLE `protecao` (
  `id` int NOT NULL,
  `vacina_id` int NOT NULL,
  `doenca_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `protecao`
--

INSERT INTO `protecao` (`id`, `vacina_id`, `doenca_id`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 4, 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipoUnidHospitalar`
--

CREATE TABLE `tipoUnidHospitalar` (
  `id` int NOT NULL,
  `tipo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `tipoUnidHospitalar`
--

INSERT INTO `tipoUnidHospitalar` (`id`, `tipo`) VALUES
(1, 'Posto de Saúde'),
(2, 'Hospital'),
(3, 'Clínica Privada'),
(4, 'Super Centro de Vacinação'),
(5, 'Clínica da família');

-- --------------------------------------------------------

--
-- Estrutura para tabela `unidHospitalar`
--

CREATE TABLE `unidHospitalar` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `pessoaJuridica_id` int NOT NULL,
  `tipo_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `unidHospitalar`
--

INSERT INTO `unidHospitalar` (`id`, `nome`, `pessoaJuridica_id`, `tipo_id`) VALUES
(1, 'Clínica da Família', 6, 5),
(2, 'Hospital Pan-Americano', 7, 2),
(3, 'Super Centro Carioca de Vacinação', 8, 4),
(4, 'Hospital Albert Sabin', 9, 2),
(5, 'Hosp Paulista', 10, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `vacina`
--

CREATE TABLE `vacina` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `laboratorio_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `vacina`
--

INSERT INTO `vacina` (`id`, `nome`, `laboratorio_id`) VALUES
(1, 'Influvac Tetra', 2),
(2, 'DT (Dupla Adulto)', 4),
(3, 'Tríplice Viral', 2),
(4, 'Engerix-B', 1),
(5, 'Imovax Polio', 5),
(6, 'CoronaVac', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `vacinacao`
--

CREATE TABLE `vacinacao` (
  `id` int NOT NULL,
  `dataVacinacao` date DEFAULT NULL,
  `dose` int NOT NULL,
  `paciente_id` int NOT NULL,
  `vacinador_id` int NOT NULL,
  `lote_id` int NOT NULL,
  `unidHospitalar_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `vacinacao`
--

INSERT INTO `vacinacao` (`id`, `dataVacinacao`, `dose`, `paciente_id`, `vacinador_id`, `lote_id`, `unidHospitalar_id`) VALUES
(1, '2025-03-12', 1, 1, 3, 1, 3),
(2, '2025-12-07', 1, 1, 3, 2, 3),
(3, '2025-05-28', 1, 1, 3, 3, 3),
(4, '2025-07-17', 1, 1, 3, 4, 3),
(5, '2025-11-25', 1, 1, 3, 5, 3),
(6, '2025-08-24', 1, 1, 3, 6, 3),
(7, '2025-04-20', 1, 2, 4, 2, 4),
(8, '2025-05-05', 1, 5, 1, 4, 2),
(9, '2025-06-18', 1, 6, 2, 5, 4),
(10, '2025-07-01', 1, 7, 5, 6, 5),
(11, '2025-06-27', 1, 7, 5, 6, 5);

--
-- Acionadores `vacinacao`
--
DELIMITER $$
CREATE TRIGGER `trg_set_dataVacinacao` BEFORE INSERT ON `vacinacao` FOR EACH ROW BEGIN
    SET NEW.dataVacinacao = CURDATE();
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vacinador`
--

CREATE TABLE `vacinador` (
  `id` int NOT NULL,
  `identificacao` char(10) NOT NULL,
  `pessoaFisica_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `vacinador`
--

INSERT INTO `vacinador` (`id`, `identificacao`, `pessoaFisica_id`) VALUES
(1, '1111111111', 1),
(2, '2222222222', 2),
(3, '3333333333', 4),
(4, '4444444444', 8),
(5, '5555555555', 9);

-- --------------------------------------------------------

--
-- Estrutura para view `fabricantes_vacinas_fulljoin`
--
DROP TABLE IF EXISTS `fabricantes_vacinas_fulljoin`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `fabricantes_vacinas_fulljoin`  AS SELECT `pj`.`id` AS `fabricante_id`, `pj`.`nomeFantasia` AS `fabricante_nome`, `v`.`id` AS `vacina_id`, `v`.`nome` AS `vacina_nome` FROM (`pessoajuridica` `pj` left join `vacina` `v` on((`pj`.`id` = `v`.`laboratorio_id`)))union select `pj`.`id` AS `fabricante_id`,`pj`.`nomeFantasia` AS `fabricante_nome`,`v`.`id` AS `vacina_id`,`v`.`nome` AS `vacina_nome` from (`vacina` `v` left join `pessoajuridica` `pj` on((`pj`.`id` = `v`.`laboratorio_id`))) where (`pj`.`id` is null) order by `fabricante_id`,`vacina_id`  ;

-- --------------------------------------------------------

--
-- Estrutura para view `lotesvencidos`
--
DROP TABLE IF EXISTS `lotesvencidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `lotesvencidos`  AS SELECT `lote`.`id` AS `id`, `lote`.`numero` AS `numero`, `lote`.`fabricacao` AS `fabricacao`, `lote`.`validade` AS `validade`, `lote`.`quantidade` AS `quantidade`, `lote`.`vacina_id` AS `vacina_id` FROM `lote` WHERE (`lote`.`validade` < curdate()) ;

-- --------------------------------------------------------

--
-- Estrutura para view `lotes_proximosourecentementevencidos`
--
DROP TABLE IF EXISTS `lotes_proximosourecentementevencidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `lotes_proximosourecentementevencidos`  AS SELECT `lote`.`id` AS `id`, `lote`.`numero` AS `numero`, `lote`.`fabricacao` AS `fabricacao`, `lote`.`validade` AS `validade`, `lote`.`quantidade` AS `quantidade`, 'Vencerá em breve' AS `status` FROM `lote` WHERE (`lote`.`validade` between curdate() and (curdate() + interval 30 day))union select `lote`.`id` AS `id`,`lote`.`numero` AS `numero`,`lote`.`fabricacao` AS `fabricacao`,`lote`.`validade` AS `validade`,`lote`.`quantidade` AS `quantidade`,'Vencido recentemente' AS `status` from `lote` where (`lote`.`validade` between (curdate() - interval 30 day) and curdate())  ;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cidade`
--
ALTER TABLE `cidade`
  ADD PRIMARY KEY (`id`),
  ADD KEY `estado_id` (`estado_id`);

--
-- Índices de tabela `doenca`
--
ALTER TABLE `doenca`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `estado`
--
ALTER TABLE `estado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pais_id` (`pais_id`);

--
-- Índices de tabela `lote`
--
ALTER TABLE `lote`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vacina_id` (`vacina_id`);

--
-- Índices de tabela `nacionalidade`
--
ALTER TABLE `nacionalidade`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pessoaFisica_id` (`pessoaFisica_id`),
  ADD KEY `pais_id` (`pais_id`);

--
-- Índices de tabela `pais`
--
ALTER TABLE `pais`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pessoaFisica`
--
ALTER TABLE `pessoaFisica`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `CPF` (`CPF`),
  ADD KEY `naturalidade_id` (`naturalidade_id`);

--
-- Índices de tabela `pessoaJuridica`
--
ALTER TABLE `pessoaJuridica`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `CNPJ` (`CNPJ`);

--
-- Índices de tabela `protecao`
--
ALTER TABLE `protecao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vacina_id` (`vacina_id`),
  ADD KEY `doenca_id` (`doenca_id`);

--
-- Índices de tabela `tipoUnidHospitalar`
--
ALTER TABLE `tipoUnidHospitalar`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `unidHospitalar`
--
ALTER TABLE `unidHospitalar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pessoaJuridica_id` (`pessoaJuridica_id`),
  ADD KEY `tipo_id` (`tipo_id`);

--
-- Índices de tabela `vacina`
--
ALTER TABLE `vacina`
  ADD PRIMARY KEY (`id`),
  ADD KEY `laboratorio_id` (`laboratorio_id`);

--
-- Índices de tabela `vacinacao`
--
ALTER TABLE `vacinacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paciente_id` (`paciente_id`),
  ADD KEY `vacinador_id` (`vacinador_id`),
  ADD KEY `lote_id` (`lote_id`),
  ADD KEY `unidHospitalar_id` (`unidHospitalar_id`);

--
-- Índices de tabela `vacinador`
--
ALTER TABLE `vacinador`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `identificacao` (`identificacao`),
  ADD KEY `pessoaFisica_id` (`pessoaFisica_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `cidade`
--
ALTER TABLE `cidade`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `doenca`
--
ALTER TABLE `doenca`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `estado`
--
ALTER TABLE `estado`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `lote`
--
ALTER TABLE `lote`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `nacionalidade`
--
ALTER TABLE `nacionalidade`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `pais`
--
ALTER TABLE `pais`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `pessoaFisica`
--
ALTER TABLE `pessoaFisica`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `pessoaJuridica`
--
ALTER TABLE `pessoaJuridica`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `protecao`
--
ALTER TABLE `protecao`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `tipoUnidHospitalar`
--
ALTER TABLE `tipoUnidHospitalar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `unidHospitalar`
--
ALTER TABLE `unidHospitalar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `vacina`
--
ALTER TABLE `vacina`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `vacinacao`
--
ALTER TABLE `vacinacao`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `vacinador`
--
ALTER TABLE `vacinador`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cidade`
--
ALTER TABLE `cidade`
  ADD CONSTRAINT `cidade_ibfk_1` FOREIGN KEY (`estado_id`) REFERENCES `estado` (`id`);

--
-- Restrições para tabelas `estado`
--
ALTER TABLE `estado`
  ADD CONSTRAINT `estado_ibfk_1` FOREIGN KEY (`pais_id`) REFERENCES `pais` (`id`);

--
-- Restrições para tabelas `lote`
--
ALTER TABLE `lote`
  ADD CONSTRAINT `lote_ibfk_1` FOREIGN KEY (`vacina_id`) REFERENCES `vacina` (`id`);

--
-- Restrições para tabelas `nacionalidade`
--
ALTER TABLE `nacionalidade`
  ADD CONSTRAINT `nacionalidade_ibfk_1` FOREIGN KEY (`pessoaFisica_id`) REFERENCES `pessoaFisica` (`id`),
  ADD CONSTRAINT `nacionalidade_ibfk_2` FOREIGN KEY (`pais_id`) REFERENCES `pais` (`id`);

--
-- Restrições para tabelas `pessoaFisica`
--
ALTER TABLE `pessoaFisica`
  ADD CONSTRAINT `pessoafisica_ibfk_1` FOREIGN KEY (`naturalidade_id`) REFERENCES `cidade` (`id`);

--
-- Restrições para tabelas `protecao`
--
ALTER TABLE `protecao`
  ADD CONSTRAINT `protecao_ibfk_1` FOREIGN KEY (`vacina_id`) REFERENCES `vacina` (`id`),
  ADD CONSTRAINT `protecao_ibfk_2` FOREIGN KEY (`doenca_id`) REFERENCES `doenca` (`id`);

--
-- Restrições para tabelas `unidHospitalar`
--
ALTER TABLE `unidHospitalar`
  ADD CONSTRAINT `unidhospitalar_ibfk_1` FOREIGN KEY (`pessoaJuridica_id`) REFERENCES `PessoaJuridica` (`id`),
  ADD CONSTRAINT `unidhospitalar_ibfk_2` FOREIGN KEY (`tipo_id`) REFERENCES `tipoUnidHospitalar` (`id`);

--
-- Restrições para tabelas `vacina`
--
ALTER TABLE `vacina`
  ADD CONSTRAINT `vacina_ibfk_1` FOREIGN KEY (`laboratorio_id`) REFERENCES `pessoaJuridica` (`id`);

--
-- Restrições para tabelas `vacinacao`
--
ALTER TABLE `vacinacao`
  ADD CONSTRAINT `vacinacao_ibfk_1` FOREIGN KEY (`paciente_id`) REFERENCES `pessoaFisica` (`id`),
  ADD CONSTRAINT `vacinacao_ibfk_2` FOREIGN KEY (`vacinador_id`) REFERENCES `vacinador` (`id`),
  ADD CONSTRAINT `vacinacao_ibfk_3` FOREIGN KEY (`lote_id`) REFERENCES `lote` (`id`),
  ADD CONSTRAINT `vacinacao_ibfk_4` FOREIGN KEY (`unidHospitalar_id`) REFERENCES `unidHospitalar` (`id`);

--
-- Restrições para tabelas `vacinador`
--
ALTER TABLE `vacinador`
  ADD CONSTRAINT `vacinador_ibfk_1` FOREIGN KEY (`pessoaFisica_id`) REFERENCES `pessoaFisica` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
