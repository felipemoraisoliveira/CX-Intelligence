
SELECT Count(*) AS total_atendimentos

FROM atendimentos;




-- 02. Volume de atendimentos por canal 

SELECT canal, 

 Count(*) AS total_atendimentos

FROM atendimentos 

GROUP BY canal
ORDER BY total_atendimentos DESC ;

-- O gestor da Velnory Pay quer entender por que os 
-- Clientes estão entrando em contato com a empresa.


SELECT motivo, 

COUNT(*) AS total_atendimentos 

FROM atendimentos 

GROUP BY motivo
ORDER By total_atendimentos DESC;


-- o gestor da Velnory Pay precisa descobrir qual canal 
-- de atendimento demanda mais tempo dos analistas. 

SELECT canal, 
AVG(tempo_atendimento)
as TMA_medio 

FROM atendimentos 
GROUP bY canal
Order By TMA_medio DESC; 

-- gestor da Velnory Pay precisa descobrir quantos atendimentos 
-- foram realizados dentro do prazo estabelecido pela empresa.

-- A classificação do cumprimento de SLA. 
-- A quantidade de atendimentos por classificação.
-- O alias total_atendimentos. 
-- A ordenação do maior para o menor. 



-- 05. Classificação do cumprimento de SLA

SELECT
    COUNT(*) AS total_atendimentos,
    CASE
        WHEN status = 'resolvido'
        AND tempo_resolucao <= prazo_sla
        THEN 'Dentro do SLA'
        ELSE 'Fora do SLA'
    END AS classificacao_sla
FROM atendimentos
GROUP BY classificacao_sla
ORDER BY total_atendimentos DESC;

-- 06. Tempo médio de atendimento 
-- por motivo

SELECT
    motivo,
    COUNT(*) AS total_atendimentos,
    ROUND(AVG(tempo_atendimento), 2) AS TMA_medio
FROM atendimentos
GROUP BY motivo
ORDER BY TMA_medio DESC;


-- 07. NPS por canal de atendimento

SELECT
    canal,
    COUNT(nota_nps) AS total_avaliacoes,
    ROUND(
        100.0 * (
            SUM(CASE WHEN nota_nps >= 9 THEN 1 ELSE 0 END)
            -
            SUM(CASE WHEN nota_nps BETWEEN 0 AND 6 THEN 1 ELSE 0 END)
        ) / NULLIF(COUNT(nota_nps), 0),
        2
    ) AS NPS
FROM atendimentos
GROUP BY canal
ORDER BY NPS DESC;


-- 08. CSAT por motivo de atendimento

SELECT
    motivo,
    COUNT(nota_csat) AS total_avaliacoes,
    ROUND(
        100.0 * SUM(
            CASE WHEN nota_csat >= 4
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(nota_csat), 0),
        2
    ) AS CSAT
FROM atendimentos
GROUP BY motivo
ORDER BY CSAT DESC;


-- 09. FCR por motivo de atendimento

SELECT
    motivo,
    COUNT(*) AS total_atendimentos,
    ROUND(
        100.0 * SUM(resolvido_primeiro_contato)
        / COUNT(*),
        2
    ) AS FCR
FROM atendimentos
GROUP BY motivo
ORDER BY FCR DESC;


-- 10. Taxa de recontato por motivo

SELECT
    motivo,
    COUNT(*) AS total_atendimentos,
    SUM(recontato) AS total_recontatos,
    ROUND(
        100.0 * SUM(recontato) / COUNT(*),
        2
    ) AS taxa_recontato
FROM atendimentos
GROUP BY motivo
ORDER BY taxa_recontato DESC;


-- 
