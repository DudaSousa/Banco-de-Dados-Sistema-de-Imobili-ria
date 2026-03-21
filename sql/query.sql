-- saber quais imoveis estão disponiveis
SELECT *
FROM imoveis
WHERE status = 'disponivel';

-- saber quem está devendo aluguel
SELECT i.nome, i.contato, p.valor_pago, p.data_vencimento, p.data_pagamento
FROM inquilinos i
JOIN contratos c ON i.id = c.inquilino_id
JOIN pagamentos p ON c.imovel_id = p.imovel_id
WHERE p.status_pagamento = 'atrasado';

-- saber quem é o inquilino de um imovel
SELECT inq.nome
FROM inquilinos inq
JOIN imoveis i ON inq.imovel_id = i.id
WHERE i.endereco = 'Rua das Flores, 123';

-- quanto um proprietario recebe de aluguel
SELECT i.valor_aluguel
FROM imoveis i
JOIN proprietarios p ON i.id = p.imovel_id
WHERE p.nome = 'Ronan Lima';

-- saber o tempo de contrato de alguem
SELECT 
    (c.data_fim - c.data_inicio) AS Dias,
    (c.data_fim - c.data_inicio) / 30 AS Meses,
    EXTRACT(YEAR FROM AGE(c.data_fim, c.data_inicio)) AS Anos
FROM contratos c
JOIN inquilinos inq ON c.inquilino_id = inq.imovel_id
JOIN imoveis i ON c.imovel_id = i.id
WHERE inq.nome = 'Roberto Carlos';