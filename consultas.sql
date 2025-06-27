-- Q3)
SELECT pf.nome
FROM pessoaFisica pf
JOIN vacinacao v ON v.paciente_id = pf.id
JOIN lote l ON v.lote_id = l.id
JOIN vacina va ON l.vacina_id = va.id
JOIN pessoaJuridica pj ON va.laboratorio_id = pj.id
GROUP BY pf.id, pf.nome
HAVING COUNT(DISTINCT va.laboratorio_id) = (
    SELECT COUNT(DISTINCT laboratorio_id) FROM vacina
);

-- Q4)
--1)
START TRANSACTION;
UPDATE lote SET quantidade = quantidade + 10 WHERE id = 1;
COMMIT;

SELECT * FROM lote WHERE id = 1;

--2)
START TRANSACTION;
UPDATE lote SET validade = '2020-01-01' WHERE id = 1;
ROLLBACK;

SELECT validade FROM lote WHERE id = 1;

-- Q5)
INSERT INTO vacina (nome, laboratorio_id) VALUES ('Vacina Erro', 99);
-- Esperado erro

-- Q6)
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

SELECT * FROM LotesVencidos;

-- Q7)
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

CALL MostrarPacientesComVacinaVencida();

-- Q8)
DELIMITER $$

CREATE TRIGGER trg_set_dataVacinacao
BEFORE INSERT ON vacinacao
FOR EACH ROW
BEGIN
    SET NEW.dataVacinacao = CURDATE();
END$$
DELIMITER ;

INSERT INTO vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id) VALUES
('2025-10-05', 1, 7, 5, 6, 5);

select * from vacinacao;

-- Q9)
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

SELECT * FROM Lotes_ProximosOuRecentementeVencidos;

-- Q10)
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

SELECT * FROM Fabricantes_Vacinas_FullJoin;

-- Q11)
ALTER TABLE lote
ADD CONSTRAINT chk_quantidade_max CHECK (quantidade <= 100);

--Erro
INSERT INTO lote (numero, fabricacao, validade, quantidade, ml, vacina_id)
VALUES (2025999, '2025-06-01', '2026-06-01', 150, 0.5, 1);

-- Q12)
CREATE TEMPORARY TABLE temp_fabricantes AS
SELECT DISTINCT pj.*
FROM pessoaJuridica pj
JOIN vacina v ON pj.id = v.laboratorio_id;

SELECT * FROM temp_fabricantes;

-- Q13)
DELIMITER $$

CREATE PROCEDURE RelatorioDeVacinacaoComCursor()
BEGIN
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

-- Executando o procedimento para ver o resultado do cursor
CALL RelatorioDeVacinacaoComCursor();