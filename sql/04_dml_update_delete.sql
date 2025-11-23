-- SCRIPT DML (Data Manipulation Language) - UPDATE e DELETE
-- Comandos de manipulação de dados com condições

-- 1. UPDATE: Aumentar o preço padrão de todos os serviços de 'Consulta' em 10%.
UPDATE SERVICO
SET preco_padrao = preco_padrao * 1.10
WHERE nome_servico LIKE 'Consulta%';

-- 2. UPDATE: Atualizar o telefone de um tutor específico (Ana Paula Silva).
UPDATE TUTOR
SET telefone = '(11) 99999-9999'
WHERE nome = 'Ana Paula Silva';

-- 3. UPDATE: Corrigir o diagnóstico de uma consulta específica (Consulta 2 - Mimi)
UPDATE CONSULTA
SET diagnostico = 'Dermatite alérgica sazonal'
WHERE id_consulta = 2;

-- 4. DELETE: Remover um serviço que ainda não foi utilizado em nenhuma consulta (Exemplo: Cirurgia de Castração - id_servico = 4)
-- NOTA: Este comando só funcionará se o serviço não tiver sido referenciado na tabela CONSULTA_SERVICO, respeitando a Integridade Referencial (ON DELETE RESTRICT).
DELETE FROM SERVICO
WHERE id_servico = 4;

-- 5. DELETE: Remover um paciente específico (Thor - id_paciente = 4)
-- NOTA: Este comando só funcionará se o paciente não tiver consultas registradas (ON DELETE RESTRICT na tabela CONSULTA).
-- Como o paciente Thor não tem consultas nos dados de INSERT, este comando deve funcionar.
DELETE FROM PACIENTE
WHERE nome = 'Thor';

-- 6. DELETE: Remover um tutor e, consequentemente, seus pacientes (ON DELETE CASCADE na tabela PACIENTE)
-- NOTA: Este comando é perigoso e demonstra o efeito do ON DELETE CASCADE.
-- O tutor Carla Oliveira (id_tutor = 3) será removido, e seu paciente Thor (que já foi removido no item 5) seria removido automaticamente.
-- Vamos remover o Tutor Bruno Costa (id_tutor = 2) e seu paciente Mel (id_paciente = 3).
-- Para que funcione, primeiro precisamos remover as entradas de CONSULTA_SERVICO e CONSULTA relacionadas ao paciente Mel.

-- Limpeza de dados para demonstração do CASCADE/RESTRICT:
-- DELETE FROM CONSULTA_SERVICO WHERE id_consulta IN (SELECT id_consulta FROM CONSULTA WHERE id_paciente = 3);
-- DELETE FROM CONSULTA WHERE id_paciente = 3;

-- DELETE FROM TUTOR WHERE id_tutor = 2;
