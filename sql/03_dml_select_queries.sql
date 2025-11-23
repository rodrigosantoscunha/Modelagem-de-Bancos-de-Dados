-- SCRIPT DML (Data Manipulation Language) - SELECT
-- Consultas complexas para a Clínica Veterinária

-- 1. Consulta com JOIN e WHERE: Listar o nome do paciente, o nome do tutor e o telefone, para todos os pacientes da espécie 'Canina'.
SELECT
    P.nome AS Nome_Paciente,
    T.nome AS Nome_Tutor,
    T.telefone AS Telefone_Tutor
FROM
    PACIENTE P
JOIN
    TUTOR T ON P.id_tutor = T.id_tutor
WHERE
    P.especie = 'Canina'
ORDER BY
    P.nome;

-- 2. Consulta com Múltiplos JOINs: Listar o nome do paciente, o veterinário que o atendeu, a data da consulta e o serviço realizado.
SELECT
    P.nome AS Paciente,
    V.nome AS Veterinario,
    C.data_hora AS Data_Consulta,
    S.nome_servico AS Servico_Realizado
FROM
    CONSULTA C
JOIN
    PACIENTE P ON C.id_paciente = P.id_paciente
JOIN
    VETERINARIO V ON C.id_veterinario = V.id_veterinario
JOIN
    CONSULTA_SERVICO CS ON C.id_consulta = CS.id_consulta
JOIN
    SERVICO S ON CS.id_servico = S.id_servico
ORDER BY
    C.data_hora DESC;

-- 3. Consulta com Agregação e GROUP BY: Calcular o valor total faturado por cada serviço.
SELECT
    S.nome_servico AS Servico,
    SUM(CS.preco_cobrado * CS.quantidade) AS Total_Faturado
FROM
    SERVICO S
JOIN
    CONSULTA_SERVICO CS ON S.id_servico = CS.id_servico
GROUP BY
    S.nome_servico
ORDER BY
    Total_Faturado DESC;

-- 4. Consulta com WHERE e LIMIT: Encontrar os 2 pacientes mais pesados.
SELECT
    nome,
    especie,
    peso
FROM
    PACIENTE
ORDER BY
    peso DESC
LIMIT 2;

-- 5. Consulta com JOIN e Condição de Data: Listar todas as consultas realizadas pelo Dr. Pedro Alvares em novembro de 2025.
SELECT
    P.nome AS Paciente,
    C.data_hora AS Data_Consulta,
    C.diagnostico
FROM
    CONSULTA C
JOIN
    VETERINARIO V ON C.id_veterinario = V.id_veterinario
JOIN
    PACIENTE P ON C.id_paciente = P.id_paciente
WHERE
    V.nome = 'Dr. Pedro Alvares'
    AND C.data_hora BETWEEN '2025-11-01 00:00:00' AND '2025-11-30 23:59:59'
ORDER BY
    C.data_hora;
