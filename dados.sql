-- Modelo de Vacinação: Inserir dados na tabela
-- Questão 2
-- Tabela pais
insert into pais (nome) values 
('Brasil'),('México'),('Estados Unidos'),
('Alemanha'),('Portugal');

-- Tabela estado
insert into estado (nome,pais_id) values
('Rio de Janeiro',1),('Mississippi',3),
('Lisboa',5),('São Paulo',1),
('Baixa Califórnia do Sul',2),('Baviera',4);

-- Tabela cidade
insert into cidade (nome,estado_id) values
('Rio de Janeiro',1),('Jackson',2),
('Lisboa',3),('São Paulo',4),
('La paz',5),('Munique',6);

-- Tabela pessoa física
insert into pessoaFisica
(CPF,nome,dataNacimento,sexo,naturalidade_id) values
('11122233344', 'Carlos Silva', '1980-05-15', 'M', 1),
('22233344455', 'Maria Oliveira', '1992-11-20', 'F', 4),
('33344455566', 'Antônio Sousa', '1975-01-30', 'M', 3),
('44455566677', 'Pablo Cruz', '2000-07-22', 'M', 5),
('55566677788', 'Chloe Rose', '1988-03-10', 'M', 2),
('66677788899', 'Malu Hans', '1993-02-28', 'F', 6),
('99911122233', 'Frederico Boller', '2003-12-11', 'M', 1),
('99922233344', 'Taina Souza', '1990-06-20', 'F', 4),
('99933344455', 'Renato Gonçalves', '1965-09-27', 'M', 1);

-- Tabela nacionalidade
insert into nacionalidade (pessoaFisica_id,pais_id) values
(1,1),(2,1),(3,5),(4,2),(5,3),(6,4),(7,1),(8,1);

-- Tabela vacinador
insert into vacinador (identificacao,pessoaFisica_id) values
('1111111111',1),
('2222222222',2),
('3333333333',4),
('4444444444',8),
('5555555555',9);

-- Tabela pessoa jurídica
insert into PessoaJuridica (CNPJ, razaoSocial, nomeFantasia) values
('11111111000111', 'Pfizer Inc.', 'Pfizer'),
('22222222000222', 'Fundação Oswaldo Cruz', 'Fiocruz'),
('33333333000333', 'Sinovac Biotech Ltd.', 'Sinovac'),
('44444444000444', 'Instituto Butantan', 'Butantan'),
('55555555000555', 'Johnson & Johnson', 'Janssen'),
('66666666000666', 'Clínica da Família Ltda', 'Clínica da Família'),
('77777777000777', 'Casa de Saúde Santa Therezinha Ltda.', 'Hospital Pan-Americano (Amil)'),
('88888888000888', 'SMS Rio Centro de Referência Imunobiológicos Especiais Ap 21', 'Super Centro Carioca de Vacinação (SCCV)'),
('99999999000999', 'Lapa Assistência Médica Ltda', 'Hospital Albert Sabin'),
('91111111000999', 'Hosp Paulista S/C Ltda', 'Hosp Paulista');

-- Tabela tipo de unid. hospitalar
insert into TipoUnidHospitalar (tipo) values
('Posto de Saúde'), ('Hospital'), 
('Clínica Privada'), ('Super Centro de Vacinação'), 
('Clínica da família');

-- Tabela Unid. hospitalar
insert into unidHospitalar (nome,pessoaJuridica_id,tipo_id) values
('Clínica da Família',6,5),
('Hospital Pan-Americano',7,2),
('Super Centro Carioca de Vacinação',8,4),
('Hospital Albert Sabin',9,2),
('Hosp Paulista',10,2);

-- Tabela vacina
insert into vacina (nome, laboratorio_id) values
('Influvac Tetra', 2),('DT (Dupla Adulto)', 4),
('Tríplice Viral', 2),  ('Engerix-B', 1),      
('Imovax Polio', 5),('CoronaVac', 3); 

-- Tabela doença
insert into doenca (nome) values
('Gripe (Influenza)'),
('Tétano'),
('Sarampo'),
('Hepatite B'),
('Poliomielite');

-- Tabela proteção
insert into protecao (vacina_id, doenca_id) values
(1, 1),(2, 2),(3, 3),(4, 4),(4, 5);

-- Tabela lote
insert into lote (numero, fabricacao, validade, quantidade, ml, vacina_id) values
(2025001, '2024-01-15', '2025-01-15', 50, 0.5, 1),
(2025002, '2025-02-20', '2027-02-20', 50, 0.5, 2),
(2025003, '2025-03-10', '2026-09-10', 50, 0.5, 3),
(2025004, '2025-04-05', '2027-04-05', 50, 1.0, 4),
(2025005, '2024-05-30', '2025-11-30', 50, 0.5, 5),
(2025006, '2025-06-01', '2026-06-01', 50, 0.5, 6);

-- Tabela vacinação
INSERT INTO vacinacao (dataVacinacao, dose, paciente_id, vacinador_id, lote_id, unidHospitalar_id) VALUES
('2025-03-12', 1, 1, 3, 1, 3),
('2025-12-07', 1, 1, 3, 2, 3),
('2025-05-28', 1, 1, 3, 3, 3),
('2025-07-17', 1, 1, 3, 4, 3),
('2025-11-25', 1, 1, 3, 5, 3),
('2025-08-24', 1, 1, 3, 6, 3),
('2025-04-20', 1, 2, 4, 2, 4),
('2025-05-05', 1, 5, 1, 4, 2),
('2025-06-18', 1, 6, 2, 5, 4),
('2025-07-01', 1, 7, 5, 6, 5);
