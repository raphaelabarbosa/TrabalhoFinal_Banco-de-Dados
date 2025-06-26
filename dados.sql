-- Inserir dados

--USE `db_vacina`;

INSERT INTO Pais (nome) VALUES ('Brasil'), ('Estados Unidos'), ('Alemanha'), ('China'), ('Índia');
INSERT INTO Estado (nome, pais_id) VALUES ('São Paulo', 1), ('Rio de Janeiro', 1), ('California', 2), ('Baviera', 3), ('Pequim', 4);
INSERT INTO Cidade (nome, estado_id) VALUES ('São Paulo', 1), ('Rio de Janeiro', 2), ('Los Angeles', 3), ('Munique', 4), ('Pequim', 5);

INSERT INTO PessoaJuridica (CNPJ, razaoSocial, nomeFantasia) VALUES
('11111111000111', 'Pfizer Inc.', 'Pfizer'),
('22222222000222', 'Fundação Oswaldo Cruz', 'Fiocruz'),
('33333333000333', 'Sinovac Biotech Ltd.', 'Sinovac'),
('44444444000444', 'Instituto Butantan', 'Butantan'),
('55555555000555', 'Johnson & Johnson', 'Janssen');

INSERT INTO PessoaFisica (CPF, nome, dataNascimento, sexo, naturalidade_id) VALUES
('11122233344', 'Carlos Silva', '1980-05-15', 'M', 1),
('22233344455', 'Maria Oliveira', '1992-11-20', 'F', 2),
('33344455566', 'João Pereira', '1975-01-30', 'M', 3),
('44455566677', 'Ana Souza', '2001-07-22', 'F', 4),
('55566677788', 'Pedro Costa', '1988-03-10', 'M', 5);

INSERT INTO Vacina (nome, fabricante_id) VALUES
('Comirnaty', 1), ('Vaxzevria', 2), ('CoronaVac', 3), ('CoronaVac', 4), ('Ad26.COV2.S', 5);

INSERT INTO Lote (numero, fabricacao, validade, quantidade, ml ,vacina_id) VALUES
('PF001', '2023-01-10', '2024-01-10', 100, 9,1.8,1),
('AZ002', '2023-02-15', '2025-02-15', 80, 5.0,2),
('CV003', '2024-12-20', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 90, 5.0,3),
('BT004', '2023-10-01', DATE_SUB(CURDATE(), INTERVAL 30 DAY), 70, 5.0,4), 
('JS005', '2023-05-25', '2025-05-25', 50, 5.0,5);

INSERT INTO Vacinador (identificacao, pessoaFisica_id) VALUES ('ENF001', 1), ('TEC002', 2), ('ENF003', 3), ('MED004', 4), ('TEC005', 5);
INSERT INTO TipoUnidHospitalar (tipo) VALUES ('Posto de Saúde'), ('Hospital Geral'), ('Clínica Privada'), ('Drive-Thru'), ('Centro de Convenções');
INSERT INTO UnidHospitalar (nome, tipo_id, pessoaJuridica_id) VALUES ('UBS Sé', 1, 2), ('Hospital das Clínicas', 2, 4), ('Clínica Imune', 3, 1), ('Posto Maracanã', 1, 2), ('Centro de Eventos SP', 5, 4);


-- 1ª dose da Maria Oliveira
INSERT INTO Vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id)
VALUES ('2023-03-01', 1, 2, 2, 2, 2);

-- 2ª dose da Maria Oliveira
INSERT INTO Vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id)
VALUES ('2023-09-15', 1, 2, 2, 3, 2);

-- Dose de reforço (3ª dose) da Maria Oliveira
INSERT INTO Vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id)
VALUES ('2024-03-15', 1, 2, 1, 5, 1);

INSERT INTO Vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id)
VALUES ('2023-02-01', 1, 1, 1, 1, 1); -- Carlos

INSERT INTO Vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id)
VALUES ('2023-04-01', 1, 3, 3, 3, 3); -- João