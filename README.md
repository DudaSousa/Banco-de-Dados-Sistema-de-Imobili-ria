# Banco de Dados - Sistema de Imobiliária

## Objetivo
Desenvolver um banco de dados relacional para gerenciamento de uma imobiliária, permitindo o controle de imóveis, inquilinos, proprietários, contratos e histórico de pagamentos.

## Modelagem
O sistema foi estruturado com base em um modelo Entidade-Relacionamento (DER), garantindo organização, integridade e consistência dos dados.

### Entidades principais:
- **Imóveis**: unidade central do sistema (disponível, alugada ou em manutenção)
- **Inquilinos**: responsáveis pela locação dos imóveis
- **Proprietários**: donos dos imóveis
- **Contratos**: formalizam a relação entre as partes
- **Pagamentos**: controle financeiro das locações

## Relacionamentos
- Um imóvel pode estar associado a diferentes contratos ao longo do tempo
- Um inquilino pode possuir múltiplos contratos
- Um proprietário pode possuir vários imóveis
- Contratos conectam inquilinos, proprietários e imóveis

## Estrutura do Banco
O banco é composto pelas seguintes tabelas:

- `imoveis`: informações sobre os imóveis (tipo, valor, status, área)
- `inquilinos`: dados pessoais e financeiros
- `proprietarios`: informações de contato
- `contratos`: dados de vínculo entre as partes
- `pagamentos`: controle de status de pagamento e vencimentos

## Organização dos Arquivos
- `create.sql`: criação das tabelas e restrições
- `insert.sql`: inserção de dados de teste
- `query.sql`: consultas analíticas e operacionais
- `update.sql`: atualizações de dados
- `delete.sql`: remoção de registros e limpeza do banco

## Funcionalidades implementadas
- Identificação de inquilinos inadimplentes
- Cálculo de duração de contratos
- Controle de status de pagamentos
- Restrições de integridade (CHECK, chaves primárias e estrangeiras)

## Como executar
1. Criar um banco de dados (PostgreSQL ou compatível)
2. Executar `create.sql`
3. Executar `insert.sql`
4. Utilizar `query.sql` para consultas
5. Utilizar `update.sql` para simulações de alterações

## Tecnologias
- SQL
- Modelagem Relacional

## Observações
O projeto foi desenvolvido em contexto acadêmico, com foco em modelagem de dados e operações típicas de sistemas imobiliários.