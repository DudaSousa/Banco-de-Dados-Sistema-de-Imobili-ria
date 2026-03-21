-- atualizar status de pagamento
UPDATE pagamentos p
SET status_pagamento = 'pago', motivo_pendencia = NULL, notificacao = NULL
WHERE p.id = (
  SELECT inq.id
  FROM inquilinos inq
  JOIN imoveis i ON inq.imovel_id = i.id
  WHERE inq.nome = 'Ricardo Oliveira'
);

-- aumentar aluguel
UPDATE imoveis i
SET valor_aluguel = valor_aluguel + 500.00
WHERE i.id = (
  SELECT imovel_id
  FROM inquilinos inq
  WHERE inq.nome = 'Pedro da Silva'
);

-- muda o proprietario de um imovel
UPDATE proprietarios
SET 
    nome = 'Diana Prince', 
    cpf_cnpj = '12345678900', 
    contato = 'diana@proprietario.com', 
    endereco = 'Ilha Themyscira, 1941'
WHERE imovel_id = 3;