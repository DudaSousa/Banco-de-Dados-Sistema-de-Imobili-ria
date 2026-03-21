-- Tabela imoveis
INSERT INTO imoveis (valor_aluguel, endereco, tipo, area, status)
VALUES 
(1500.00, 'Rua das Flores, 123', 'casa', 120.50, 'disponivel'),
(2500.00, 'Avenida Brasil, 456', 'apartamento', 85.30, 'alugado'),
(3000.00, 'Rua do Comercio, 789', 'comercial', 250.00, 'manutencao'),
(2000.00, 'Rua das Acácias, 101', 'casa', 140.00, 'disponivel'),
(3500.00, 'Avenida Centenário, 202', 'apartamento', 95.60, 'alugado');

-- Tabela inquilinos
INSERT INTO inquilinos (imovel_id, nome, cpf_cnpj, contato, contracheque)
VALUES 
(1, 'Pedro da Silva', '12345678901', 'pedro@gmail.com', 2500.00),
(2, 'Michael Souza', '98765432100', 'michael@yahoo.com', 3000.00),
(3, 'Ricardo Oliveira', '11122334455', 'ricardo@hotmail.com', 3500.00),
(4, 'André Mourinho', '12312312300', 'andre@outlook.com', 2800.00),
(5, 'Roberto Carlos', '99988877766', 'carlos@gmail.com', 2700.00);

-- Tabela proprietarios
INSERT INTO proprietarios (imovel_id, nome, cpf_cnpj, contato, endereco)
VALUES 
(1, 'João da Silva', '22223133444', 'joao@proprietario.com', 'Rua das Palmeiras, 321'),
(2, 'Lisia Costa', '55556666777', 'lisia@proprietario.com', 'Avenida Atlântica, 987'),
(3, 'Ronan Lima', '88889999000', 'ronan@proprietario.com', 'Rua do Sol, 432'),
(4, 'Eduarda Almeida', '77778888999', 'eduarda@proprietario.com', 'Rua dos Lírios, 567'),
(5, 'Jaqueline Santos', '66667777888', 'jaqueline@proprietario.com', 'Avenida do Porto, 123');

-- Tabela contratos
INSERT INTO contratos (inquilino_id, proprietario_id, imovel_id, data_inicio, data_fim, clausulas)
VALUES 
(1, 1, 1, '01-01-2024', '01-01-2025', 'Cláusula 1: Pagamento até o 5º dia útil'),
(2, 2, 2, '01-02-2024', '01-05-2025', 'Cláusula 2: Desconto no pagamento mensal'),
(3, 3, 3, '01-03-2024', '01-04-2025', 'Cláusula 3: Pagamento antecipado'),
(4, 4, 4, '01-04-2024', '01-06-2025', 'Cláusula 4: Propriedade não pode ser sublocada'),
(5, 5, 5, '01-05-2024', '01-07-2025', 'Cláusula 5: Permissão para pets');

-- Tabela pagamentos
INSERT INTO pagamentos (contrato_id, imovel_id, data_vencimento, data_pagamento, valor_pago, status_pagamento, motivo_pendencia, notificacao)
VALUES 
(1, 1, '10-01-2025', '09-01-2025', 1500.00, 'pago', NULL, NULL),
(2, 2, '10-02-2025', '12-02-2025', 2500.00, 'atrasado', 'Pagamento efetuado após o vencimento', 'enviada'),
(3, 3, '10-03-2025', '07-11-2025', 0.00, 'pendente', 'Aguardando pagamento', 'enviada'),
(4, 4, '10-04-2025', '10-04-2025', 2000.00, 'pago', NULL, NULL),
(5, 5, '10-05-2025', '09-05-2025', 3500.00, 'pago', NULL, NULL);