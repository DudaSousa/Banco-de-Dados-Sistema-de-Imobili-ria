-- Imóveis
create table if not exists imoveis (
  id INTEGER generated always as identity primary key,
  valor_aluguel DECIMAL(9, 2) not null,
  endereco VARCHAR(50) not null,
  tipo VARCHAR(20) check (tipo in ('casa', 'apartamento', 'comercial')) not null,
  area DECIMAL(10, 2),
  status VARCHAR(20) check (status in ('disponivel', 'alugado', 'manutencao')) not null
);

-- Inquilinos
create table if not exists inquilinos (
  id INTEGER generated always as identity primary key,
  imovel_id INTEGER references imoveis (id),
  nome VARCHAR(50) not null,
  cpf_cnpj VARCHAR(20) unique not null, -- CPF ou CNPJ caso quem alugue seja pessoa juridica
  contato VARCHAR(50) not null,
  contracheque DECIMAL(9, 2) not null
);

-- Proprietários
create table if not exists proprietarios (
  id INTEGER generated always as identity primary key,
  imovel_id INTEGER references imoveis (id),
  nome VARCHAR(50) not null,
  cpf_cnpj VARCHAR(20) unique not null,
  contato VARCHAR(50) not null,
  endereco VARCHAR(50) not null
);

-- Contratos
create table if not exists contratos (
  id INTEGER generated always as identity primary key,
  inquilino_id INTEGER references inquilinos (id),
  proprietario_id INTEGER references proprietarios (id),
  imovel_id INTEGER references imoveis (id),
  data_inicio DATE not null,
  data_fim DATE,
  clausulas TEXT
);

-- Pagamentos
create table if not exists pagamentos (
  id INTEGER generated always as identity primary key,
  contrato_id INTEGER references contratos (id),
  imovel_id INTEGER references imoveis (id),
  data_vencimento DATE not null,
  data_pagamento DATE not null,
  valor_pago DECIMAL(9, 2) not null,
  status_pagamento VARCHAR(20) check (
    status_pagamento in ('pendente', 'pago', 'atrasado')
  ) not null,
  motivo_pendencia TEXT,
  notificacao VARCHAR(20) check (
    (
      status_pagamento in ('pendente', 'atrasado')
      and notificacao = 'enviada'
    )
    or (
      status_pagamento = 'pago'
      and notificacao is null
    )
  )
);