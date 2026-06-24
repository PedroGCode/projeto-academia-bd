-- Consulta 1 Exercícios mais utilizados nas fichas
SELECT 
    e.nome_exercicio, COUNT(*) AS utilizacoes
FROM
    exercicio e
        JOIN
    ficha_exercicio fe ON e.id_exercicio = fe.id_exercicio
GROUP BY e.nome_exercicio
ORDER BY utilizacoes DESC;
-- Consulta 2 Faturamento por forma de pagamento
SELECT
    forma_pagamento,
    SUM(valor_pago) AS total_recebido
FROM pagamento
GROUP BY forma_pagamento;
-- Consulta 3 Mostrar alunos com suas matrículas
SELECT
    a.nome,
    m.id_matricula,
    m.data_inicio,
    m.data_fim,
    m.status
FROM aluno a
JOIN matricula m
    ON a.id_aluno = m.id_aluno;
-- Consulta 4 Mostrar aluno e plano contratado
SELECT
    a.nome AS aluno,
    p.nome_plano,
    p.valor_mensal
FROM aluno a
JOIN matricula m
    ON a.id_aluno = m.id_aluno
JOIN plano p
    ON m.id_plano = p.id_plano;
-- Consulta 5 Listar pagamentos realizados
SELECT
    a.nome,
    pg.valor_pago,
    pg.data_pagamento,
    pg.forma_pagamento
FROM pagamento pg
JOIN matricula m
    ON pg.id_matricula = m.id_matricula
JOIN aluno a
    ON m.id_aluno = a.id_aluno;
-- Consulta 6 Quantidade de alunos por plano
SELECT
    p.nome_plano,
    COUNT(*) AS quantidade_alunos
FROM plano p
JOIN matricula m
    ON p.id_plano = m.id_plano
GROUP BY p.nome_plano;
-- Consulta 7 Valor total arrecadado
SELECT
    SUM(valor_pago) AS total_arrecadado
FROM pagamento;
-- Consulta 8 Média dos pagamentos
SELECT
    AVG(valor_pago) AS media_pagamentos
FROM pagamento;
-- Consulta 9 Plano mais caro
SELECT
    nome_plano,
    valor_mensal,
    duracao_meses
FROM plano
ORDER BY valor_mensal DESC
LIMIT 1;
-- Consulta 10: Quantidade de exercícios por grupo muscular
SELECT
    grupo_muscular,
    COUNT(*) AS quantidade
FROM exercicio
GROUP BY grupo_muscular;
-- Consulta 11 Instrutores e suas modalidades
SELECT
    i.nome,
    mo.nome_modalidade
FROM instrutor i
JOIN instrutor_modalidade im
    ON i.id_instrutor = im.id_instrutor
JOIN modalidade mo
    ON im.id_modalidade = mo.id_modalidade;
-- Consulta 12 Alunos e modalidades matriculadas
SELECT
    a.nome,
    mo.nome_modalidade
FROM aluno a
JOIN matricula m
    ON a.id_aluno = m.id_aluno
JOIN matricula_modalidade mm
    ON m.id_matricula = mm.id_matricula
JOIN modalidade mo
    ON mm.id_modalidade = mo.id_modalidade;
-- Consulta 13 Fichas de treino criadas por instrutor
SELECT
    i.nome AS instrutor,
    a.nome AS aluno,
    ft.objetivo
FROM ficha_treino ft
JOIN instrutor i
    ON ft.id_instrutor = i.id_instrutor
JOIN aluno a
    ON ft.id_aluno = a.id_aluno;
-- Consulta 14 Exercícios de uma ficha de treino
SELECT
    ft.id_ficha,
    e.nome_exercicio,
    fe.series,
    fe.repeticoes,
    fe.carga
FROM ficha_exercicio fe
JOIN exercicio e
    ON fe.id_exercicio = e.id_exercicio
JOIN ficha_treino ft
    ON fe.id_ficha = ft.id_ficha;
-- Consulta 15 Top 5 alunos que mais gastaram
SELECT
    a.nome,
    SUM(pg.valor_pago) AS total_gasto
FROM aluno a
JOIN matricula m
    ON a.id_aluno = m.id_aluno
JOIN pagamento pg
    ON m.id_matricula = pg.id_matricula
GROUP BY a.nome
ORDER BY total_gasto DESC
LIMIT 5;
-- Consulta 16 Alunos com matrícula ativa
SELECT
    a.nome
FROM aluno a
JOIN matricula m
    ON a.id_aluno = m.id_aluno
WHERE m.status = 'ativa';
-- Consulta 17 Quantidade de alunos cadastrados
SELECT COUNT(*) AS total_alunos
FROM aluno;
-- Consulta 18 Alunos que possuem ficha de treino
SELECT
    a.nome
FROM aluno a
WHERE EXISTS (
    SELECT 1
    FROM ficha_treino ft
    WHERE ft.id_aluno = a.id_aluno
);
-- Consulta 19 Verificação geral dos registros
SELECT 'Aluno' AS tabela, COUNT(*) AS total FROM aluno
UNION ALL
SELECT 'Instrutor', COUNT(*) FROM instrutor
UNION ALL
SELECT 'Plano', COUNT(*) FROM plano
UNION ALL
SELECT 'Modalidade', COUNT(*) FROM modalidade
UNION ALL
SELECT 'Matricula', COUNT(*) FROM matricula
UNION ALL
SELECT 'Pagamento', COUNT(*) FROM pagamento
UNION ALL
SELECT 'FichaTreino', COUNT(*) FROM ficha_treino
UNION ALL
SELECT 'Exercicio', COUNT(*) FROM exercicio
UNION ALL
SELECT 'FichaExercicio', COUNT(*) FROM ficha_exercicio
UNION ALL
SELECT 'MatriculaModalidade', COUNT(*) FROM matricula_modalidade
UNION ALL
SELECT 'InstrutorModalidade', COUNT(*) FROM instrutor_modalidade;