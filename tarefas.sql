-- Modelo de vacinação: Tarefas

-- Questão 6)
CREATE OR REPLACE VIEW LotesVencidos AS
SELECT
    id,
    numero,
    fabricacao,
    validade,
    quantidade,
    vacina_id
FROM
    lote
WHERE
    validade < CURDATE();

-- Questão 7)
DELIMITER $$
CREATE PROCEDURE MostrarPacientesComVacinaVencida()
BEGIN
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
DELIMITER ;

-- Questão 8)

DELIMITER $$

CREATE TRIGGER trg_set_dataVacinacao
BEFORE INSERT ON vacinacao
FOR EACH ROW
BEGIN
    SET NEW.dataVacinacao = CURDATE();
END$$
DELIMITER ;

-- Questão 9)

CREATE OR REPLACE VIEW Lotes_ProximosOuRecentementeVencidos AS
SELECT
    id,
    numero,
    fabricacao,
    validade,
    quantidade,
    'Vencerá em breve' AS status
FROM lote
WHERE validade BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
UNION
SELECT
    id,
    numero,
    fabricacao,
    validade,
    quantidade,
    'Vencido recentemente' AS status
FROM lote
WHERE validade BETWEEN DATE_SUB(CURDATE(), INTERVAL 30 DAY) AND CURDATE();

-- Questão 10)

CREATE OR REPLACE VIEW Fabricantes_Vacinas_FullJoin AS
SELECT
    pj.id AS fabricante_id,
    pj.nomeFantasia AS fabricante_nome,
    v.id AS vacina_id,
    v.nome AS vacina_nome
FROM pessoaJuridica pj
LEFT JOIN vacina v ON pj.id = v.laboratorio_id
UNION
SELECT
    pj.id AS fabricante_id,
    pj.nomeFantasia AS fabricante_nome,
    v.id AS vacina_id,
    v.nome AS vacina_nome
FROM vacina v
LEFT JOIN pessoaJuridica pj ON pj.id = v.laboratorio_id
WHERE pj.id IS NULL
ORDER BY fabricante_id, vacina_id;

-- Questão 11)

ALTER TABLE lote
ADD CONSTRAINT chk_quantidade_max CHECK (quantidade <= 100);

-- Questão 12)

CREATE TEMPORARY TABLE temp_fabricantes AS
SELECT DISTINCT pj.*
FROM pessoaJuridica pj
JOIN vacina v ON pj.id = v.laboratorio_id;

-- Questão 13)
DELIMITER $$
CREATE PROCEDURE RelatorioDeVacinacaoComCursor()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE data_vacinacao DATE;
    DECLARE nome_paciente VARCHAR(100);
    DECLARE numero_lote INT;
    DECLARE nome_fabricante VARCHAR(100);
    DECLARE resultado_final TEXT DEFAULT '';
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

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    OPEN cur_vacinacao;
    read_loop: LOOP
        FETCH cur_vacinacao INTO data_vacinacao, nome_paciente, numero_lote, nome_fabricante;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SET resultado_final = CONCAT(
            resultado_final,
            'Data: ', data_vacinacao,
            ', Paciente: ', nome_paciente,
            ', Lote: ', numero_lote,
            ', Fabricante: ', nome_fabricante,
            '\n'
        );
    END LOOP;
    CLOSE cur_vacinacao;
    SELECT resultado_final AS Relatorio;
END$$

DELIMITER ;