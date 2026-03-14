CREATE DATABASE empresa_Vaz;
USE empresa_Vaz;

CREATE TABLE Departamento (
    id_departamento INT PRIMARY KEY,
    nome VARCHAR(100),
    local VARCHAR(100)
);

CREATE TABLE Funcionario (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2),
    data_nasc DATE,
    rua VARCHAR(100),
    cidade VARCHAR(50),
    estado VARCHAR(50),
    cep VARCHAR(10),
    numero INT,
    bairro VARCHAR(50),
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

CREATE TABLE Projeto (
    id_projeto INT PRIMARY KEY,
    nome VARCHAR(100),
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

CREATE TABLE Dependente (
    id_dependente INT PRIMARY KEY,
    nome VARCHAR(100),
    data_nasc DATE,
    parentesco VARCHAR(50),
    id_funcionario INT,
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Participa (
    id_funcionario INT,
    id_projeto INT,
    horas INT,
    PRIMARY KEY (id_funcionario, id_projeto),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario),
    FOREIGN KEY (id_projeto) REFERENCES Projeto(id_projeto)
);

CREATE TABLE Gerencia (
    id_funcionario INT,
    id_departamento INT,
    data_inicio DATE,
    PRIMARY KEY (id_departamento),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario),
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

INSERT INTO Departamento VALUES 
(1, 'TI', 'São Paulo'),
(2, 'RH', 'Campinas'),
(3, 'Financeiro', 'Ribeirão Preto');

INSERT INTO Funcionario VALUES
(1, 'João Silva', 3000.00, '1990-05-10', 'Rua A', 'Orlândia', 'SP', '14620-000', 10, 'Centro', 1),
(2, 'Maria Souza', 3500.00, '1988-08-20', 'Rua B', 'Ribeirão Preto', 'SP', '14000-000', 20, 'Jardim', 2),
(3, 'Carlos Lima', 2800.00, '1995-03-15', 'Rua C', 'Franca', 'SP', '14400-000', 30, 'Centro', 1);

INSERT INTO Projeto VALUES
(1, 'Sistema Web', 1),
(2, 'Recrutamento', 2),
(3, 'Controle Financeiro', 3);

INSERT INTO Dependente VALUES
(1, 'Ana Silva', '2015-06-10', 'Filha', 1),
(2, 'Pedro Souza', '2012-09-15', 'Filho', 2),
(3, 'Lucas Lima', '2018-01-20', 'Filho', 3);

INSERT INTO Participa VALUES
(1, 1, 20),
(2, 2, 15),
(3, 1, 10);

INSERT INTO Gerencia VALUES
(1, 1, '2022-01-10'),
(2, 2, '2021-05-05'),
(3, 3, '2023-03-01');