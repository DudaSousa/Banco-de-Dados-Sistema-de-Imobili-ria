-- apaga as tabelas e tudo ligado a elas
DROP TABLE IF EXISTS pagamentos CASCADE;
DROP TABLE IF EXISTS contratos CASCADE;
DROP TABLE IF EXISTS proprietarios CASCADE;
DROP TABLE IF EXISTS inquilinos CASCADE;
DROP TABLE IF EXISTS imoveis CASCADE;

-- apaga um inquilino
UPDATE contratos
SET inquilino_id = NULL
WHERE inquilino_id = 2;
DELETE FROM inquilinos
WHERE id = 2;

-- apaga o contrato de um inquilino
UPDATE pagamentos
SET contrato_id = NULL
WHERE contrato_id = 1;

DELETE FROM contratos
WHERE id = 1;

-- apaga a tabela inquilinos mas guarda os contratos
UPDATE contratos
SET inquilino_id = NULL
WHERE inquilino_id IS NOT NULL;

DROP TABLE inquilinos CASCADE;