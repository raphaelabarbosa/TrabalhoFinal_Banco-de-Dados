-- Banco de dados Vacinação: Criação das tabelas
-- Questão 1
-- Locais
create table pais(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

create table estado(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pais_id INT NOT NULL,
    FOREIGN KEY (pais_id) references pais(id)
);

create table cidade(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    estado_id INT NOT NULL,
    FOREIGN KEY (estado_id) references estado(id)
);

-- Pessoa Física
create table pessoaFisica(
    id INT AUTO_INCREMENT PRIMARY KEY,
    CPF char(11) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    nomeSocial VARCHAR(100),
    dataNacimento DATE NOT NULL,
    sexo char(1) NOT NULL,
    naturalidade_id INT NOT NULL,
    FOREIGN KEY (naturalidade_id) references cidade(id)
); 

create table nacionalidade(
    id INT AUTO_INCREMENT PRIMARY KEY,
    pessoaFisica_id INT NOT NULL,
    pais_id INT NOT NULL,
    FOREIGN KEY (pessoaFisica_id) references pessoaFisica(id),
    FOREIGN KEY (pais_id) references pais(id)
);

-- Profissional da saúde
create table vacinador(
    id INT AUTO_INCREMENT PRIMARY KEY,
    identificacao char(10) UNIQUE NOT NULL,
    pessoaFisica_id INT NOT NULL,
    FOREIGN KEY (pessoaFisica_id) references pessoaFisica(id)
); 

-- Laboratórios e Unidades de Saúde
create table pessoaJuridica(
    id INT AUTO_INCREMENT PRIMARY KEY,
    CNPJ char(14) UNIQUE NOT NULL,
    razaoSocial VARCHAR(100) NOT NULL,
    nomeFantasia VARCHAR(100) NOT NULL
); 

create table tipoUnidHospitalar(
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL
);

create table unidHospitalar(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    pessoaJuridica_id INT NOT NULL,
    tipo_id INT NOT NULL,
    FOREIGN KEY (pessoaJuridica_id) REFERENCES PessoaJuridica(id),
    FOREIGN KEY (tipo_id) references tipoUnidHospitalar(id)
);

-- Vacina e vacinação
create table vacina(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    laboratorio_id INT NOT NULL,
    FOREIGN KEY (laboratorio_id) references pessoaJuridica(id)
); 

create table doenca(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

create table protecao(
    id INT AUTO_INCREMENT PRIMARY KEY,
    vacina_id INT NOT NULL,
    doenca_id INT NOT NULL,
    FOREIGN KEY (vacina_id) references vacina(id),
    FOREIGN KEY (doenca_id) references doenca(id)
);

create table lote(
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    fabricacao DATE NOT NULL,
    validade DATE NOT NULL,
    quantidade INT NOT NULL,
    ml FLOAT NOT NULL, 
    vacina_id INT NOT NULL,
    FOREIGN KEY (vacina_id) references vacina(id)
);

create table vacinacao(
    id INT AUTO_INCREMENT PRIMARY KEY,
    dataVacinacao DATE,
    dose INT NOT NULL,
    paciente_id INT NOT NULL,
    vacinador_id INT NOT NULL,
    lote_id INT NOT NULL,
    unidHospitalar_id INT NOT NULL,
    FOREIGN KEY (paciente_id) references pessoaFisica(id),
    FOREIGN KEY (vacinador_id) references vacinador(id),
    FOREIGN KEY (lote_id) references lote(id),
    FOREIGN KEY (unidHospitalar_id) references unidHospitalar(id)
);
