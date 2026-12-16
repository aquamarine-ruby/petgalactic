-- INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)

SELECT idCliente, nome, logradouro, numero, bairro, cidade, uf, cep
FROM Cliente
WHERE nome = 'Mariana Costa' AND CPF = '10000000001';
-- Resultado encontrado:
-- idCliente | nome | logradouro | numero | bairro | cidade | uf | cep
-- 1 | Mariana Costa | Rua das Acácias | 120 | Tirol | Natal | RN | 59020000

SELECT idCliente, nome, logradouro, numero, bairro
FROM Cliente
WHERE nome = 'Rafael Almeida' AND CPF = '10000000002';
-- Resultado encontrado:
-- idCliente | nome | logradouro | numero | bairro 
-- 2 | Rafael Almeida | Avenida Praia de Ponta Negra | 450 | Ponta Negra 

SELECT idCliente, nome, ativo
FROM Cliente
WHERE nome = 'Bruno Martins' AND CPF = '10000000004';
-- Resultado encontrado:
-- idCliente | nome | ativo 
-- 4 | Bruno Martins | true

SELECT ct.idCliente, ct.telefone, c.nome
FROM ClienteTelefone ct
INNER JOIN Cliente c ON c.idCliente = ct.idCliente
WHERE c.nome = 'Camila Ferreira';
-- Resultado encontrado:
-- idCliente | numero | nome 
-- 3 | 84990001003 | Camila Ferreira 

SELECT cpf, nome, comissao
FROM Funcionarios
WHERE nome = 'Ana Beatriz Lima';
-- Resultado encontrado:
-- cpf | nome | comissao
-- 20000000001 | Ana Beatriz Lima | 8.50 

SELECT cpf, nome, comissao
FROM Funcionarios
WHERE nome = 'Pedro Henrique Souza';
-- Resultado encontrado:
-- cpf | nome | comissao
-- 20000000002 | Pedro Henrique Souza | 6.00 

SELECT idServico, nome, preco
FROM servico
WHERE nome = 'Consulta veterinária';
-- Resultado encontrado:
-- idServico | nome | preco
-- 1 | Consulta veterinária | 120 

SELECT pg.idPagamento, c.nome AS cliente, pg.valor_pago, pg.desconto_aplicado, pg.forma_pagamento
FROM Pagamento pg
INNER JOIN Atendimento a ON a.idAtendimento = pg.idAtendimento
INNER JOIN Pet p ON p.idPet = a.idPet
INNER JOIN Cliente c ON c.idCliente = p.idCliente
WHERE c.nome = 'Juliana Ribeiro' AND pg.data_pagamento = '2026-12-04 16:15:00';
-- Resultado encontrado:
-- idPagamento | cliente | valor_pago | desconto_aplicado | forma_pagamento
-- 5 | Juliana Ribeiro | 160 | 0.00 | Pix 

-- INVESTIGAÇÃO PARA EXCLUSÃO (DELETES)

SELECT ct.idCliente, ct.telefone, c.nome
FROM ClienteTelefone ct
INNER JOIN Cliente c ON c.idCliente = ct.idCliente
WHERE c.nome = 'Mariana Costa' AND ct.telefone = '8432001001';
-- Resultado encontrado:
-- idCliente | telefone | nome 
-- 1 | 8432001001 | Mariana Costa 

SELECT ct.idCliente, ct.telefone, c.nome
FROM ClienteTelefone ct
INNER JOIN Cliente c ON c.idCliente = ct.idCliente
WHERE c.nome = 'Bruno Martins' AND ct.telefone = '8432001004';
-- Resultado encontrado:
-- idCliente | telefone | nome
-- 4 | 8432001004 | Bruno Martins

SELECT fe.cpf_funcionario, fe.id_especialidade, f.nome,
       e.nome_especialidade, fe.data_obtencao, fe.numero_certificado
FROM Funcionario_Especialidades fe
INNER JOIN Funcionarios f ON f.cpf = fe.cpf_funcionario
INNER JOIN Especialidades e ON e.id_especialidade = fe.id_especialidade
WHERE f.nome = 'Diego Carvalho' AND fe.numero_certificado = 'CERT-CLG-004';
-- Resultado encontrado:
-- cpf_funcionario | id_especialidade | nome | nome_especialidade | data_obtencao | numero_certificado
-- 20000000004 | 1 | Diego Carvalho | Clinica geral | 11/12/2023 | CERT-CLG-004

SELECT REFERENCED_TABLE_NAME AS tabela_pai, TABLE_NAME AS tabela_filha,
       CONSTRAINT_NAME AS chave_estrangeira
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE REFERENCED_TABLE_SCHEMA = 'PetshopDB'
  AND REFERENCED_TABLE_NAME IN ('ClienteTelefone', 'Funcionario_Especialidades')
GROUP BY REFERENCED_TABLE_NAME, TABLE_NAME, CONSTRAINT_NAME
ORDER BY tabela_pai, tabela_filha;
-- Resultado encontrado: nenhuma linha retornada.
-- Ordem de exclusão: exclusão direta dos registros,
-- pois não existem tabelas filhas dependentes.

-- ETAPA 3 - RELATÓRIOS GERENCIAIS E ANÁLISES CRUZADAS

-- 3.1. Quais atendimentos foram realizados, para quais clientes, por quais profissionais e com qual valor efetivamente pago?
SELECT c.nome AS cliente, p.nome AS pet, s.nome AS servico,
       f.nome AS funcionario, a.data_hora_inicio AS inicio,
       pg.valor_pago AS valor_pago, pg.desconto_aplicado AS desconto
FROM Atendimento a
INNER JOIN Pet p ON p.idPet = a.idPet
INNER JOIN Cliente c ON c.idCliente = p.idCliente
INNER JOIN servico s ON s.idServico = a.idServico
INNER JOIN Funcionarios f ON f.cpf = a.cpf
INNER JOIN Pagamento pg ON pg.idAtendimento = a.idAtendimento
WHERE a.situacao = 'Concluído' AND pg.situacao = 'Pago'
ORDER BY a.data_hora_inicio DESC, pg.valor_pago DESC, pg.idPagamento;
-- Resultado encontrado:
-- cliente | pet | servico | funcionario | inicio | valor_pago | desconto
-- Juliana Ribeiro | Nina | avaliação odontológica | Ana Beatriz lima | 04/12/2026 | 150.00 | 10
-- Bruno Martins | Bob | Orientação comportamental | Fernanda Oliveira | 03/12/2026 | 150.00 | 0.00
-- Camila Ferreira | Luna | Avaliação dermatológica | Larissa Gomes | 02/12/2026 | 180.00 | 0.00
-- Rafael Almeida | Thor | Banho e tosa | Pedro Henrique Souza | 01/12/2026 | 85.00 | 0.00
-- Mariana Costa | Mel | Consulta veterinária | Ana Beatriz Lima | 01/12/2026 | 120.00 | 00

-- 3.2. Quais funcionários não possuem atendimentos registrados e quais são suas especialidades?
SELECT f.nome AS funcionario, f.cargo, e.nome_especialidade AS especialidade
FROM Funcionarios f
LEFT JOIN Funcionario_Especialidades fe ON fe.cpf_funcionario = f.cpf
LEFT JOIN Especialidades e ON e.id_especialidade = fe.id_especialidade
LEFT JOIN Atendimento a ON a.cpf = f.cpf
WHERE a.idAtendimento IS NULL
ORDER BY f.nome ASC, e.nome_especialidade ASC;
-- Resultado encontrado:
-- funcionario | cargo | especialidade 
-- Diego Carvalho | auxiliar veterinário | Null

-- 3.3. Qual o faturamento líquido, a quantidade de atendimentos pagos e o ticket médio por profissional? O ticket médio usa o faturamento dividido pelos atendimentos distintos.
SELECT f.nome AS funcionario,
       COUNT(DISTINCT a.idAtendimento) AS quantidade_atendimentos,
       ROUND(SUM(pg.valor_pago), 2) AS faturamento,
       ROUND(SUM(pg.valor_pago) / COUNT(DISTINCT a.idAtendimento), 2) AS ticket_medio
FROM Funcionarios f
INNER JOIN Atendimento a ON a.cpf = f.cpf
INNER JOIN Pagamento pg ON pg.idAtendimento = a.idAtendimento
WHERE a.situacao = 'Concluído' AND pg.situacao = 'Pago'
GROUP BY f.cpf, f.nome
ORDER BY faturamento DESC, f.nome ASC;
-- Resultado encontrado:
-- funcionario | quantidade_atendimentos | faturamento | ticket_medio
-- Ana Beatriz Lima | 2 | 270.00 | 135.00
-- Larissa Gomes | 1 | 180.00 | 180.00
-- Fernanda Oliveira | 1 | 150.00 | 150.00
-- Pedro Henroque Souza | 1 | 85.00 | 85.00
