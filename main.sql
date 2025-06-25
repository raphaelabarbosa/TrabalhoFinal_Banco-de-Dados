create table pais(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
);

create table estado(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (pais_id) references pais(id)
);

create table cidade(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (estado_id) references estado(id)
);

create table pessoaFisica(
    id INT AUTO_INCREMENT PRIMARY KEY,
    CPF INT UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    nomeSocial VARCHAR(100),
    dataNacimento DATE,
    sexo char(1) NOT NULL,
    FOREIGN KEY (naturalidade_id) references cidade(id)
); 

create table Nacionalidade(
    id INT AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (pessoaFisica_id) references pessoaFisica(id),
    FOREIGN KEY (pais_id) references pais(id)
);

create table vacinador(
    id INT AUTO_INCREMENT PRIMARY KEY,
    identificacao INT UNIQUE NOT NULL,
    FOREIGN KEY (pessoaFisica_id) references pessoaFisica(id)
); 

create table pessoaJuridica(
    id INT AUTO_INCREMENT PRIMARY KEY,
    CNPJ INT UNIQUE NOT NULL,
    razaoSocial VARCHAR(100) NOT NULL,
    nomeFantasia VARCHAR(100) NOT NULL,
    dataNacimento DATE,
    FOREIGN KEY (naturalidade_id) references cidade(id)
); 

create table vacina(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (laboratorio_id) references pessoaJuridica(id)
); 

create table doenca(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

create table protecao(
    id INT AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (vacina_id) references vacina(id),
    FOREIGN KEY (doenca_id) references doenca(id)
);

create table lote(
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    fabricacao DATE NOT NULL,
    validade DATE NOT NULL,
    FOREIGN KEY (vacina_id) references vacina(id)
);

create table tipoUnidHospitalar(
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL
);

create table unidHospitalar(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (tipo_id) references tipoUnidHospitalar(id)
);

create table vacinacao(
    id INT AUTO_INCREMENT PRIMARY KEY,
    dataVacinacao DATE NOT NULL,
    dose INT NOT NULL,
    FOREIGN KEY (paciente_id) references pessoaFisica(id),
    FOREIGN KEY (vacinador_id) references vacinador(id),
    FOREIGN KEY (lote_id) references lote(id),
    FOREIGN KEY (unidHospitalar_id) references unidHospitalar(id)
);
