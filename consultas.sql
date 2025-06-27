-- Q3)
SELECT pf.nome
FROM pessoaFisica pf
JOIN vacinacao v ON v.paciente_id = pf.id
JOIN lote l ON v.lote_id = l.id
JOIN vacina va ON l.vacina_id = va.id
JOIN pessoaJuridica pj ON va.laboratorio_id = pj.id
GROUP BY pf.id, pf.nome
HAVING COUNT(DISTINCT pj.id) = (
    SELECT COUNT(*) FROM pessoaJuridica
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

SELECT * FROM LotesVencidos;

-- Q7)

CALL MostrarPacientesComVacinaVencida();

-- Q8)

INSERT INTO vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id) VALUES
('2025-10-05', 1, 7, 5, 6, 5);

select * from vacinacao;

-- Q9)

SELECT * FROM Lotes_ProximosOuRecentementeVencidos;

-- Q10)

SELECT * FROM Fabricantes_Vacinas_FullJoin;
-- Q11)

--Erro
INSERT INTO lote (numero, fabricacao, validade, quantidade, ml, vacina_id)
VALUES (2025999, '2025-06-01', '2026-06-01', 150, 0.5, 1);

-- Q12)

SELECT * FROM temp_fabricantes;

-- Q13)

CALL RelatorioDeVacinacaoComCursor();