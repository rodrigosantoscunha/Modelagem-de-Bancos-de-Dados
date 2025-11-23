-- SCRIPT DDL (Data Definition Language)
-- Criação das tabelas para o Projeto Lógico da Clínica Veterinária (3FN)

-- 1. Tabela TUTOR (Cliente)
CREATE TABLE TUTOR (
    id_tutor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE,
    logradouro VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    uf CHAR(2)
);

-- 2. Tabela VETERINARIO
CREATE TABLE VETERINARIO (
    id_veterinario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    crmv VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    especialidade VARCHAR(50)
);

-- 3. Tabela PACIENTE (Animal)
CREATE TABLE PACIENTE (
    id_paciente INT PRIMARY KEY AUTO_INCREMENT,
    id_tutor INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    data_nascimento DATE,
    peso DECIMAL(5,2),
    
    FOREIGN KEY (id_tutor) REFERENCES TUTOR(id_tutor)
        ON DELETE CASCADE -- Se o tutor for deletado, seus pacientes também são.
        ON UPDATE CASCADE
);

-- 4. Tabela SERVICO
CREATE TABLE SERVICO (
    id_servico INT PRIMARY KEY AUTO_INCREMENT,
    nome_servico VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT,
    preco_padrao DECIMAL(10,2) NOT NULL
);

-- 5. Tabela CONSULTA
CREATE TABLE CONSULTA (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    id_paciente INT NOT NULL,
    id_veterinario INT NOT NULL,
    data_hora DATETIME NOT NULL,
    diagnostico TEXT,
    tratamento TEXT,
    valor_total DECIMAL(10,2), -- Valor calculado, mantido para registro
    
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
        ON DELETE RESTRICT -- Não permite deletar paciente com consultas
        ON UPDATE CASCADE,
    FOREIGN KEY (id_veterinario) REFERENCES VETERINARIO(id_veterinario)
        ON DELETE RESTRICT -- Não permite deletar veterinário com consultas
        ON UPDATE CASCADE
);

-- 6. Tabela CONSULTA_SERVICO (Tabela Associativa N:M)
CREATE TABLE CONSULTA_SERVICO (
    id_consulta INT NOT NULL,
    id_servico INT NOT NULL,
    preco_cobrado DECIMAL(10,2) NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    
    PRIMARY KEY (id_consulta, id_servico),
    
    FOREIGN KEY (id_consulta) REFERENCES CONSULTA(id_consulta)
        ON DELETE CASCADE -- Se a consulta for deletada, seus serviços associados também são.
        ON UPDATE CASCADE,
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
        ON DELETE RESTRICT -- Não permite deletar serviço que já foi usado em consulta.
        ON UPDATE CASCADE
);
