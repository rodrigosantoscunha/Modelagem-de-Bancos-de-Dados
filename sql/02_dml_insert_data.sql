-- SCRIPT DML (Data Manipulation Language) - INSERT
-- População das tabelas com dados de exemplo

-- 1. Inserção na Tabela TUTOR
INSERT INTO TUTOR (nome, cpf, telefone, email, logradouro, numero, bairro, cidade, uf) VALUES
('Ana Paula Silva', '111.111.111-11', '(11) 98765-4321', 'ana.paula@email.com', 'Rua das Flores', '100', 'Jardim', 'São Paulo', 'SP'),
('Bruno Costa', '222.222.222-22', '(21) 99887-7665', 'bruno.costa@email.com', 'Av. Principal', '50', 'Centro', 'Rio de Janeiro', 'RJ'),
('Carla Oliveira', '333.333.333-33', '(31) 97654-3210', 'carla.o@email.com', 'Rua B', '20', 'Savassi', 'Belo Horizonte', 'MG');

-- 2. Inserção na Tabela VETERINARIO
INSERT INTO VETERINARIO (nome, crmv, telefone, especialidade) VALUES
('Dr. Pedro Alvares', 'CRMV/SP 12345', '(11) 91111-2222', 'Clínica Geral'),
('Dra. Laura Mendes', 'CRMV/RJ 67890', '(21) 93333-4444', 'Dermatologia'),
('Dr. João Santos', 'CRMV/MG 10112', '(31) 95555-6666', 'Cirurgia');

-- 3. Inserção na Tabela PACIENTE (id_tutor deve ser FK válido)
INSERT INTO PACIENTE (id_tutor, nome, especie, raca, data_nascimento, peso) VALUES
(1, 'Rex', 'Canina', 'Labrador', '2020-05-15', 35.50),
(1, 'Mimi', 'Felina', 'Siamês', '2022-01-20', 4.20),
(2, 'Mel', 'Canina', 'Poodle', '2018-11-01', 8.10),
(3, 'Thor', 'Canina', 'Pastor Alemão', '2019-03-10', 45.00);

-- 4. Inserção na Tabela SERVICO
INSERT INTO SERVICO (nome_servico, descricao, preco_padrao) VALUES
('Consulta Clínica', 'Avaliação geral de saúde', 120.00),
('Vacina V8', 'Vacina polivalente canina', 80.00),
('Hemograma Completo', 'Exame de sangue laboratorial', 65.00),
('Cirurgia de Castração', 'Procedimento cirúrgico de castração', 450.00);

-- 5. Inserção na Tabela CONSULTA (id_paciente e id_veterinario devem ser FKs válidos)
INSERT INTO CONSULTA (id_paciente, id_veterinario, data_hora, diagnostico, tratamento, valor_total) VALUES
(1, 1, '2025-11-20 10:00:00', 'Febre e apatia. Suspeita de virose.', 'Prescrição de antibiótico e repouso.', 185.00), -- Rex, Dr. Pedro
(2, 2, '2025-11-21 14:30:00', 'Lesões na pele e coceira intensa.', 'Exame de raspado e tratamento tópico.', 120.00), -- Mimi, Dra. Laura
(3, 1, '2025-11-22 09:00:00', 'Check-up anual.', 'Vacinação e orientações nutricionais.', 200.00); -- Mel, Dr. Pedro

-- 6. Inserção na Tabela CONSULTA_SERVICO (Relacionamento N:M)
-- Consulta 1 (Rex): Consulta Clínica + Hemograma
INSERT INTO CONSULTA_SERVICO (id_consulta, id_servico, preco_cobrado, quantidade) VALUES
(1, 1, 120.00, 1), -- Consulta Clínica
(1, 3, 65.00, 1);  -- Hemograma Completo

-- Consulta 2 (Mimi): Consulta Clínica
INSERT INTO CONSULTA_SERVICO (id_consulta, id_servico, preco_cobrado, quantidade) VALUES
(2, 1, 120.00, 1);

-- Consulta 3 (Mel): Consulta Clínica + Vacina V8
INSERT INTO CONSULTA_SERVICO (id_consulta, id_servico, preco_cobrado, quantidade) VALUES
(3, 1, 120.00, 1),
(3, 2, 80.00, 1);
