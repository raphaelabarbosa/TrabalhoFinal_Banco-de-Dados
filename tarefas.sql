--USE `db_vacina`;

-- Lotes vencidos
CREATE OR REPLACE VIEW vw_LotesVencidos AS
SELECT
    l.id AS LoteID,
    l.numero AS NumeroLote,
    l.validade AS DataValidade,
    v.nome AS NomeVacina,
    pj.nomeFantasia AS Fabricante
FROM
    Lote l
JOIN
    Vacina v ON l.vacina_id = v.id
JOIN
    PessoaJuridica pj ON v.fabricante_id = pj.id
WHERE
    l.validade < CURDATE();


-- Pacientes com vacina vencida
DELIMITER $$

CREATE PROCEDURE sp_PacientesComVacinaVencida()
BEGIN
    SELECT
        pf.nome AS NomePaciente,
        v.nome AS NomeVacina,
        l.numero AS NumeroLote,
        l.validade AS DataValidadeLote,
        vac.dataVacinacao AS DataDaVacinacao
    FROM
        Vacinacao vac
    JOIN
        PessoaFisica pf ON vac.paciente_id = pf.id
    JOIN
        Lote l ON vac.lote_id = l.id
    JOIN
        Vacina v ON l.vacina_id = v.id
    WHERE
        DATE(vac.dataVacinacao) > l.validade;
END$$

DELIMITER ;


-- Calculo da dose
DELIMITER $$

CREATE TRIGGER trg_CalculaDoseVacinacao
BEFORE INSERT ON Vacinacao
FOR EACH ROW
BEGIN
    DECLARE proximaDose INT;
    SELECT IFNULL(MAX(dose), 0) + 1 INTO proximaDose
    FROM Vacinacao
    WHERE paciente_id = NEW.paciente_id;
    SET NEW.dose = proximaDose;
END$$

DELIMITER ;