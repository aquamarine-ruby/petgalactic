-- Cenário 1: A trajetória da equipe da clínica
-- Em novembro de 2026, a administração reúne as fichas dos cinco profissionais
-- que compõem a equipe. Larissa Gomes ingressou em novembro de 2022 como
-- veterinária. Em fevereiro de 2023, Ana Beatriz Lima passou a integrar a
-- rotina de consultas. No mês seguinte, Pedro Henrique Souza assumiu os
-- atendimentos de banho e tosa. Fernanda Oliveira chegou em agosto de 2023
-- para atuar com comportamento animal, e Diego Carvalho integrou a equipe
-- em janeiro de 2024 como auxiliar veterinário. Na revisão dos cadastros,
-- a administração registra os cargos, as datas de admissão e os percentuais
-- de comissão acordados individualmente com cada profissional.

INSERT INTO Funcionarios (cpf, nome, cargo, comissao, data_admissao)
VALUES
    ('20000000001', 'Ana Beatriz Lima', 'Veterinária', 8.50, '2023-02-01'),
    ('20000000002', 'Pedro Henrique Souza', 'Tosador', 6.00, '2023-03-15'),
    ('20000000003', 'Larissa Gomes', 'Veterinária', 9.00, '2022-11-10'),
    ('20000000004', 'Diego Carvalho', 'Auxiliar veterinário', 4.50, '2024-01-08'),
    ('20000000005', 'Fernanda Oliveira', 'Especialista em comportamento', 7.00, '2023-08-21');


-- Cenário 2: Organização das áreas de atendimento
-- Durante a revisão dos cadastros, a administração atualiza o catálogo de
-- especialidades da clínica. Ana Beatriz participa dos atendimentos de
-- clínica geral e odontologia veterinária, enquanto Diego auxilia na rotina
-- clínica. Larissa acompanha os animais com alterações na pele e na pelagem.
-- Pedro realiza os cuidados de higiene e estética, e Fernanda acompanha
-- os tutores que procuram orientação sobre o comportamento de seus pets.
-- As cinco áreas passam a constar no catálogo atualizado da clínica.

INSERT INTO Especialidades (id_especialidade, nome_especialidade, categoria, descricao)
VALUES (1, 'Clínica geral', 'Medicina veterinária', 'Avaliação geral e acompanhamento da saúde dos animais.');

INSERT INTO Especialidades (id_especialidade, nome_especialidade, categoria, descricao)
VALUES (2, 'Dermatologia veterinária', 'Medicina veterinária', 'Avaliação e cuidados relacionados à pele e pelagem.');

INSERT INTO Especialidades (id_especialidade, nome_especialidade, categoria, descricao)
VALUES (3, 'Banho e tosa', 'Estética animal', 'Higienização, escovação e cuidados estéticos.');

INSERT INTO Especialidades (id_especialidade, nome_especialidade, categoria, descricao)
VALUES (4, 'Comportamento animal', 'Comportamento', 'Orientação sobre comportamento e adaptação dos animais.');

INSERT INTO Especialidades (id_especialidade, nome_especialidade, categoria, descricao)
VALUES (5, 'Odontologia veterinária', 'Medicina veterinária', 'Avaliação e prevenção de problemas odontológicos.');


-- Cenário 3: Histórico de formação dos profissionais
-- A gerência consulta os certificados entregues pelos funcionários. Larissa
-- concluiu sua qualificação em dermatologia em outubro de 2022. Ana Beatriz
-- obteve sua qualificação em clínica geral em dezembro daquele ano e, já
-- integrando a equipe, concluiu a formação em odontologia em maio de 2023.
-- Pedro apresentou seu certificado de banho e tosa, obtido em março de 2023.
-- Fernanda concluiu sua formação em comportamento animal em julho de 2023.
-- Em dezembro do mesmo ano, Diego obteve sua qualificação relacionada à
-- clínica geral. A administração registra as datas e os números dos seis
-- certificados nas respectivas fichas profissionais.

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000001', 1, '2022-12-15', 'CERT-CLG-001');

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000001', 5, '2023-05-20', 'CERT-ODO-001');

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000002', 3, '2023-03-01', 'CERT-BT-002');

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000003', 2, '2022-10-05', 'CERT-DER-003');

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000004', 1, '2023-12-12', 'CERT-CLG-004');

INSERT INTO Funcionario_Especialidades (cpf_funcionario, id_especialidade, data_obtencao, numero_certificado)
VALUES ('20000000005', 4, '2023-07-30', 'CERT-COM-005');


-- Cenário 4: Preparação do catálogo de serviços de dezembro
-- Na última semana de novembro de 2026, a recepção prepara a agenda para
-- o mês seguinte. A consulta veterinária fica disponível por R$ 120,00,
-- e o banho e tosa por R$ 85,00. A avaliação dermatológica é oferecida
-- por R$ 180,00, a orientação comportamental por R$ 150,00 e a avaliação
-- odontológica por R$ 160,00. A equipe revisa as descrições dos serviços
-- e disponibiliza os horários de atendimento aos tutores que entrarem
-- em contato nos próximos dias.

INSERT INTO servico (nome, idServico, preco, descricao)
VALUES ('Consulta veterinária', 1, 120.00, 'Consulta clínica para avaliação geral do animal.');

INSERT INTO servico (nome, idServico, preco, descricao)
VALUES ('Banho e tosa', 2, 85.00, 'Banho, secagem, escovação e tosa conforme necessidade.');

INSERT INTO servico (nome, idServico, preco, descricao)
VALUES ('Avaliação dermatológica', 3, 180.00, 'Consulta direcionada à avaliação da pele e da pelagem.');

INSERT INTO servico (nome, idServico, preco, descricao)
VALUES ('Orientação comportamental', 4, 150.00, 'Atendimento para orientação sobre comportamento animal.');

INSERT INTO servico (nome, idServico, preco, descricao)
VALUES ('Avaliação odontológica', 5, 160.00, 'Avaliação preventiva da saúde bucal do animal.');


-- Cenário 5: Mariana Costa e Mel
-- Em 26 de novembro de 2026, Mariana Costa, moradora do bairro Tirol,
-- visita a clínica para organizar uma consulta de rotina de Mel, sua
-- cadela de estimação. Mariana apresenta seus documentos, informa que
-- reside na Rua das Acácias e deixa dois contatos: seu celular pessoal
-- e o telefone residencial. Durante a conversa com a recepcionista,
-- ela apresenta a ficha de Mel, nascida em 12 de abril de 2021, e relata
-- que deseja acompanhar a saúde da cadela antes das festas de dezembro.
-- A recepção apresenta os horários disponíveis com Ana Beatriz Lima.
-- Mariana escolhe o dia 1º de dezembro, às 9h, concorda com o valor de
-- R$ 120,00 e confirma sua presença antes de sair da clínica.
-- No povoamento do histórico de dezembro, a situação do agendamento
-- é registrada conforme o desfecho narrado no atendimento posterior.

INSERT INTO Cliente (idCliente, nome, CPF, logradouro, numero, bairro, cidade, uf, cep)
VALUES (1, 'Mariana Costa', '10000000001', 'Rua das Acácias', '120', 'Tirol', 'Natal', 'RN', '59020000');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (1, '84990001001');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (1, '8432001001');

INSERT INTO Pet (idPet, nome, dataNascimento, idCliente)
VALUES (1, 'Mel', '2021-04-12', 1);

INSERT INTO Agendamento (data_hora, situacao, idServico, idPet, cpf)
VALUES ('2026-12-01 09:00:00', 'Concluído', 1, 1, '20000000001');


-- Cenário 6: Rafael Almeida e Thor
-- Em 27 de novembro de 2026, Rafael Almeida, que mora em Ponta Negra,
-- entra em contato com a clínica para conhecer os horários de banho e tosa.
-- Ele conta que pretende receber familiares em casa no início de dezembro
-- e deseja incluir os cuidados de Thor nos preparativos da semana. Rafael
-- fornece seus dados pessoais, o endereço na Avenida Praia de Ponta Negra
-- e seu celular. Em seguida, informa que Thor nasceu em 3 de setembro de
-- 2019. A recepcionista apresenta o serviço de R$ 85,00 e os horários de
-- Pedro Henrique Souza. Rafael escolhe o dia 1º de dezembro, às 10h30,
-- e confirma o atendimento durante a conversa.
-- No povoamento do histórico de dezembro, a situação do agendamento
-- é registrada conforme o desfecho narrado no atendimento posterior.

INSERT INTO Cliente (idCliente, nome, CPF, logradouro, numero, bairro, cidade, uf, cep)
VALUES (2, 'Rafael Almeida', '10000000002', 'Avenida Praia de Ponta Negra', '450', 'Ponta Negra', 'Natal', 'RN', '59090000');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (2, '84990001002');

INSERT INTO Pet (idPet, nome, dataNascimento, idCliente)
VALUES (2, 'Thor', '2019-09-03', 2);

INSERT INTO Agendamento (data_hora, situacao, idServico, idPet, cpf)
VALUES ('2026-12-01 10:30:00', 'Concluído', 2, 2, '20000000002');


-- Cenário 7: Camila Ferreira e Luna
-- Em 28 de novembro de 2026, Camila Ferreira, moradora de Petrópolis,
-- procura a clínica após observar que Luna vem apresentando coceira
-- frequente nos últimos dias. Ela conversa com a recepção, apresenta seus
-- documentos, informa seu endereço na Rua Mossoró e cadastra seu celular.
-- Camila também apresenta os dados de Luna, nascida em 25 de janeiro de
-- 2022, e relata as alterações percebidas durante os cuidados diários.
-- A recepcionista oferece uma avaliação dermatológica com Larissa Gomes,
-- no valor de R$ 180,00, para 2 de dezembro, às 14h. Camila reserva o
-- horário, mas informa que ainda precisa conferir seus compromissos de
-- trabalho antes de confirmar a presença. O atendimento permanece agendado.
-- No povoamento do histórico de dezembro, a situação do agendamento
-- é registrada conforme o desfecho narrado no atendimento posterior.

INSERT INTO Cliente (idCliente, nome, CPF, logradouro, numero, bairro, cidade, uf, cep)
VALUES (3, 'Camila Ferreira', '10000000003', 'Rua Mossoró', '78', 'Petrópolis', 'Natal', 'RN', '59020010');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (3, '84990001003');

INSERT INTO Pet (idPet, nome, dataNascimento, idCliente)
VALUES (3, 'Luna', '2022-01-25', 3);

INSERT INTO Agendamento (data_hora, situacao, idServico, idPet, cpf)
VALUES ('2026-12-02 14:00:00', 'Concluído', 3, 3, '20000000003');


-- Cenário 8: Bruno Martins e Bob
-- Em 29 de novembro de 2026, Bruno Martins, morador de Lagoa Nova,
-- procura a clínica para conversar sobre a adaptação de Bob à nova rotina
-- familiar. Nos últimos dias, os horários de saída e retorno das pessoas
-- da casa mudaram, e Bruno observou que Bob ficou mais inquieto. Durante
-- o cadastro, informa seu endereço na Rua dos Jasmins e deixa tanto o
-- celular quanto o telefone residencial. Ele apresenta os dados de Bob,
-- nascido em 18 de junho de 2020. A recepção oferece uma orientação
-- comportamental de R$ 150,00 com Fernanda Oliveira para 3 de dezembro,
-- às 11h. Bruno reserva o horário e combina de confirmar a presença
-- após consultar a disponibilidade de sua família.
-- No povoamento do histórico de dezembro, a situação do agendamento
-- é registrada conforme o desfecho narrado no atendimento posterior.

INSERT INTO Cliente (idCliente, nome, CPF, logradouro, numero, bairro, cidade, uf, cep)
VALUES (4, 'Bruno Martins', '10000000004', 'Rua dos Jasmins', '35', 'Lagoa Nova', 'Natal', 'RN', '59056000');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (4, '84990001004');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (4, '8432001004');

INSERT INTO Pet (idPet, nome, dataNascimento, idCliente)
VALUES (4, 'Bob', '2020-06-18', 4);

INSERT INTO Agendamento (data_hora, situacao, idServico, idPet, cpf)
VALUES ('2026-12-03 11:00:00', 'Concluído', 4, 4, '20000000005');


-- Cenário 9: Juliana Ribeiro e Nina
-- Em 30 de novembro de 2026, Juliana Ribeiro, moradora da Cidade Alta,
-- visita a clínica para incluir uma avaliação odontológica na rotina de
-- cuidados de Nina, sua gata. Na recepção, Juliana apresenta seus documentos,
-- informa o endereço na Avenida Rio Branco e registra seu telefone celular.
-- Ela conta que Nina nasceu em 10 de fevereiro de 2023 e que deseja realizar
-- uma avaliação preventiva da saúde bucal da gata. A recepcionista apresenta
-- o atendimento com Ana Beatriz Lima, no valor de R$ 160,00. Juliana consulta
-- sua agenda pessoal e escolhe o dia 4 de dezembro, às 15h30. Antes de
-- encerrar o cadastro, confirma o horário com a recepção.
-- No povoamento do histórico de dezembro, a situação do agendamento
-- é registrada conforme o desfecho narrado no atendimento posterior.

INSERT INTO Cliente (idCliente, nome, CPF, logradouro, numero, bairro, cidade, uf, cep)
VALUES (5, 'Juliana Ribeiro', '10000000005', 'Avenida Rio Branco', '900', 'Cidade Alta', 'Natal', 'RN', '59025000');

INSERT INTO ClienteTelefone (idCliente, telefone)
VALUES (5, '84990001005');

INSERT INTO Pet (idPet, nome, dataNascimento, idCliente)
VALUES (5, 'Nina', '2023-02-10', 5);

INSERT INTO Agendamento (data_hora, situacao, idServico, idPet, cpf)
VALUES ('2026-12-04 15:30:00', 'Concluído', 5, 5, '20000000001');


-- Cenário 10: O retorno de Mariana e a consulta de Mel
-- Na manhã de 1º de dezembro de 2026, Mariana chega à clínica com Mel
-- para a consulta marcada na semana anterior. A recepção localiza o
-- cadastro da tutora e encaminha a cadela ao consultório de Ana Beatriz.
-- Às 9h05, a veterinária inicia a avaliação, conversa com Mariana sobre
-- a alimentação e a rotina de Mel e registra as orientações de cuidados.
-- A consulta termina às 9h40. Mariana retorna à recepção, paga os
-- R$ 120,00 por Pix às 9h45 e recebe o comprovante antes de ir embora.

INSERT INTO Atendimento (idAtendimento, data_hora_inicio, data_hora_fim, situacao, observacoes, idServico, idPet, cpf)
VALUES (1, '2026-12-01 09:05:00', '2026-12-01 09:40:00', 'Concluído', 'Avaliação geral e orientações sobre alimentação e cuidados de rotina.', 1, 1, '20000000001');

INSERT INTO Pagamento (idPagamento, forma_pagamento, valor_pago, data_pagamento, situacao, idAtendimento)
VALUES (1, 'Pix', 120.00, '2026-12-01 09:45:00', 'Pago', 1);


-- Cenário 11: Os preparativos de Rafael e o banho e tosa de Thor
-- Ainda no dia 1º de dezembro, Rafael leva Thor à clínica às 10h30.
-- Na recepção, relembra que receberá familiares em casa nos próximos
-- dias e conversa com Pedro Henrique sobre os cuidados com a pelagem.
-- Pedro inicia o serviço às 10h35 e realiza banho, secagem, escovação
-- e tosa. Às 11h45, Thor é entregue ao tutor com o serviço concluído.
-- Rafael confere o valor combinado de R$ 85,00, utiliza seu cartão de
-- débito às 11h50 e leva Thor para casa após receber o comprovante.

INSERT INTO Atendimento (idAtendimento, data_hora_inicio, data_hora_fim, situacao, observacoes, idServico, idPet, cpf)
VALUES (2, '2026-12-01 10:35:00', '2026-12-01 11:45:00', 'Concluído', 'Banho, secagem, escovação e tosa realizados.', 2, 2, '20000000002');

INSERT INTO Pagamento (idPagamento, forma_pagamento, valor_pago, data_pagamento, situacao, idAtendimento)
VALUES (2, 'Cartão de débito', 85.00, '2026-12-01 11:50:00', 'Pago', 2);


-- Cenário 12: Camila confirma o horário e leva Luna à dermatologista
-- Na manhã de 2 de dezembro, Camila confere seus compromissos de trabalho
-- e confirma por telefone o horário reservado para Luna. À tarde, chega
-- à clínica e relata a Larissa Gomes os episódios de coceira observados
-- durante a semana. A avaliação começa às 14h05. Larissa examina a pele
-- e a pelagem de Luna, registra as observações e conversa com Camila
-- sobre o acompanhamento do animal. A consulta termina às 14h45. Na
-- recepção, Camila paga R$ 180,00 no cartão de crédito às 14h50.

INSERT INTO Atendimento (idAtendimento, data_hora_inicio, data_hora_fim, situacao, observacoes, idServico, idPet, cpf)
VALUES (3, '2026-12-02 14:05:00', '2026-12-02 14:45:00', 'Concluído', 'Avaliação da pele e da pelagem; histórico de coceira registrado e orientações de acompanhamento.', 3, 3, '20000000003');

INSERT INTO Pagamento (idPagamento, forma_pagamento, valor_pago, data_pagamento, situacao, idAtendimento)
VALUES (3, 'Cartão de crédito', 180.00, '2026-12-02 14:50:00', 'Pago', 3);


-- Cenário 13: Bruno e a adaptação de Bob à rotina familiar
-- Na manhã de 3 de dezembro, Bruno confirma com a recepção que poderá
-- comparecer ao atendimento. Ele chega à clínica com Bob e apresenta
-- a Fernanda Oliveira os novos horários da família. Às 11h05, começa
-- a orientação comportamental. Fernanda conversa com Bruno, observa
-- o comportamento de Bob e organiza sugestões para a rotina da casa.
-- O encontro termina às 11h50. Bruno passa pela recepção às 11h55,
-- entrega R$ 150,00 em dinheiro e recebe seu comprovante de pagamento.

INSERT INTO Atendimento (idAtendimento, data_hora_inicio, data_hora_fim, situacao, observacoes, idServico, idPet, cpf)
VALUES (4, '2026-12-03 11:05:00', '2026-12-03 11:50:00', 'Concluído', 'Observação comportamental e orientações sobre adaptação à rotina familiar.', 4, 4, '20000000005');

INSERT INTO Pagamento (idPagamento, forma_pagamento, valor_pago, data_pagamento, situacao, idAtendimento)
VALUES (4, 'Dinheiro', 150.00, '2026-12-03 11:55:00', 'Pago', 4);


-- Cenário 14: Juliana e a avaliação odontológica de Nina
-- Na tarde de 4 de dezembro, Juliana retorna à clínica com Nina em sua
-- caixa de transporte. A recepção consulta o horário confirmado e chama
-- Ana Beatriz para realizar a avaliação odontológica. Às 15h35, a
-- veterinária inicia o atendimento, avalia a saúde bucal da gata e
-- conversa com Juliana sobre os cuidados preventivos. A consulta termina
-- às 16h10. Juliana retorna à recepção, efetua o pagamento de R$ 160,00
-- por Pix às 16h15 e recebe o comprovante antes de voltar para casa.

INSERT INTO Atendimento (idAtendimento, data_hora_inicio, data_hora_fim, situacao, observacoes, idServico, idPet, cpf)
VALUES (5, '2026-12-04 15:35:00', '2026-12-04 16:10:00', 'Concluído', 'Avaliação da saúde bucal e orientações preventivas à tutora.', 5, 5, '20000000001');

INSERT INTO Pagamento (idPagamento, forma_pagamento, valor_pago, data_pagamento, situacao, idAtendimento)
VALUES (5, 'Pix', 160.00, '2026-12-04 16:15:00', 'Pago', 5);


-- Cenário 15 — Auditoria e Atualização Cadastral/Operacional
-- Em 5 de março de 2027, após os primeiros meses de funcionamento,
-- a administração inicia uma revisão dos cadastros e das informações
-- financeiras. A recepção reúne as informações fornecidas pelos tutores,
-- enquanto a gerência confere os acordos da equipe e o catálogo de serviços.

-- Mariana Costa mudou de residência no bairro Tirol. Ao entrar em contato
-- com a recepção para saber os horários de uma nova consulta de Mel,
-- informou que passou a morar na Rua dos Girassóis, número 250, com CEP
-- 59020020. A recepcionista atualiza os dados de endereço do cadastro.
UPDATE Cliente
SET logradouro = 'Rua dos Girassóis', numero = '250', cep = '59020020'
WHERE idCliente = 1;

-- Rafael Almeida mudou-se para outro imóvel na mesma avenida em Ponta
-- Negra. Durante uma conversa sobre os próximos cuidados de Thor, ele
-- informou que o número de sua nova residência é 480.
UPDATE Cliente
SET numero = '480'
WHERE idCliente = 2;

-- Bruno Martins comunicou que sua família vai se mudar para outra cidade
-- e que Bob passará a ser acompanhado por um petshop próximo da nova casa.
-- A recepção encerra o cadastro ativo de Bruno, mantendo seu histórico.
UPDATE Cliente
SET ativo = FALSE
WHERE idCliente = 4;

-- Camila Ferreira trocou de número de celular. Ao retornar o contato da
-- recepção sobre Luna, forneceu o novo número 84990002003 e solicitou
-- a substituição do contato anterior em sua ficha.
UPDATE ClienteTelefone
SET telefone = '84990002003'
WHERE idCliente = 3 AND telefone = '84990001003';

-- Ana Beatriz Lima conversou com a administração durante a revisão dos
-- acordos de remuneração. A partir de março, seu percentual de comissão
-- passa de 8,50% para 10% sobre os serviços realizados.
UPDATE Funcionarios
SET comissao = 10.00
WHERE cpf = '20000000001';

-- Pedro Henrique Souza também teve seu acordo de remuneração revisto.
-- Após a reunião com a gerência, a comissão dos próximos serviços de
-- banho e tosa passa de 6% para 7%.
UPDATE Funcionarios
SET comissao = 7.00
WHERE cpf = '20000000002';

-- A administração revisou os preços do catálogo para o próximo período.
-- A consulta veterinária, anteriormente oferecida por R$ 120,00, passa
-- a custar R$ 135,00 para novos atendimentos. Os pagamentos históricos
-- permanecem com os valores efetivamente recebidos.
UPDATE servico
SET preco = 135.00
WHERE idServico = 1;

-- Na conferência dos comprovantes de dezembro, o financeiro identificou
-- que Juliana Ribeiro recebeu R$ 10,00 de desconto na avaliação de Nina.
-- O comprovante indicava R$ 150,00, mas o sistema registrava R$ 160,00.
-- O lançamento financeiro é corrigido com o valor recebido e o desconto.
UPDATE Pagamento
SET valor_pago = 150.00, desconto_aplicado = 10.00
WHERE idPagamento = 5;


-- Cenário 16 — Expurgo de Registros Inválidos
-- Durante a mesma auditoria, a recepção e a administração revisam os
-- contatos que deixaram de ser utilizados e os certificados cadastrados.

-- Mariana informa que o telefone fixo da antiga residência foi cancelado
-- após sua mudança. Seu celular permanece como contato válido.
DELETE FROM ClienteTelefone
WHERE idCliente = 1 AND telefone = '8432001001';

-- Bruno comunica que o telefone residencial também foi desativado com
-- a mudança da família. Seu celular permanece registrado no histórico.
DELETE FROM ClienteTelefone
WHERE idCliente = 4 AND telefone = '8432001004';

-- Ao conferir o certificado CERT-CLG-004 de Diego Carvalho, a gerência
-- constata que o documento corresponde a um curso de apoio à rotina
-- veterinária, e não à especialidade Clínica geral. O vínculo cadastrado
-- incorretamente é removido, mantendo o funcionário e seu cargo.
DELETE FROM Funcionario_Especialidades
WHERE cpf_funcionario = '20000000004' AND id_especialidade = 1;
