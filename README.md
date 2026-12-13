# SQL-LAB — Referência Prática de PostgreSQL

Laboratório e guia de referência prático em **PostgreSQL**, estruturado em ambiente containerizado com **Docker Compose** e automação via **Makefile**. O projeto reúne padrões de versionamento de schema (DDL), carga de dados idempotente (DML/Seeds) e implementações SQL que vão de consultas fundamentais a otimização de performance e modelagem avançada.

---

## Arquitetura do Projeto

```text
SQL-LAB/
├── docker-compose.yml          # Ambiente isolado PostgreSQL 16 (Alpine)
├── Makefile                    # Automação de ciclo de vida, migrations e seeds
├── migrations/                 # Evolução incremental e idempotente do schema (DDL)
│   ├── V001__create_schema_and_customers.sql
│   ├── V002__create_categories_and_products.sql
│   ├── V003__create_orders_and_items.sql
│   └── V004__create_reviews_and_constraints.sql
├── seeds/                      # Massa de dados curada e volume para testes de carga
│   ├── S001__seed_base_data.sql
│   └── S002__seed_50k_orders_perf.sql
└── queries/                    # Implementações organizadas por domínio técnico
    ├── 01-tabelas-e-consultas/
    ├── 02-joins/
    ├── 03-agregacao/
    ├── 04-subconsultas-ctes-e-conjuntos/
    ├── 05-funcoes-de-janela/
    ├── 06-alterando-dados/
    ├── 07-indices-e-desempenho/
    ├── 08-bancos-de-dados-em-apps-reais/
    └── 09-projetando-tabelas/
```

---

## Modelo de Dados (`shop`)

O schema relacional simula o domínio de um e-commerce, projetado para cobrir cenários reais de integridade referencial, hierarquias e dados semiestruturados:

* **`customers`**: Cadastro de clientes, níveis de fidelidade (`CHECK` constraints) e status de atividade.
* **`categories`**: Estrutura hierárquica auto-referenciada (`parent_id`) para consultas recursivas.
* **`products`**: Catálogo com controle de preço, custo, estoque e atributos flexíveis em `JSONB`.
* **`orders` & `order_items`**: Relacionamento `1:N` e `N:N` com regras de `ON DELETE RESTRICT` e `CASCADE`.
* **`product_reviews`**: Avaliações com chave única composta (`product_id`, `customer_id`) e tratamento de valores `NULL`.

---

## Como Executar

### Pré-requisitos
* Docker e Docker Compose
* `make` (opcional, para uso dos atalhos)

### Inicialização Rápida

```bash
# 1. Subir o container do PostgreSQL (porta 5433)
make up

# 2. Aplicar as migrations e criar a estrutura do schema 'shop'
make migrate

# 3. Popular o banco com os dados base e o volume de performance (50k+ registros)
make seed
```

### Outros Comandos Úteis

| Comando | Descrição |
| :--- | :--- |
| `make psql` | Abre o terminal interativo `psql` conectado ao banco `pg_lab` |
| `make reset` | Destrói o volume atual e recria o ambiente limpo do zero |
| `make down` | Encerra os containers mantendo os dados persistidos |

---

## Tópicos Cobertos

1. **Tabelas e Consultas:** Projeções, filtros (`WHERE`), ordenação, tratamento de `NULL` (`COALESCE`) e expressões condicionais (`CASE`).
2. **Joins:** `INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, `CROSS` e `SELF JOIN`.
3. **Agregação:** Agrupamentos (`GROUP BY`), filtros pós-agregação (`HAVING`) e métricas estatísticas.
4. **Subconsultas, CTEs e Conjuntos:** Expressões de tabela comuns (`WITH`), CTEs recursivas, `EXISTS`, `UNION`, `INTERSECT` e `EXCEPT`.
5. **Funções de Janela (Window Functions):** Particionamento (`OVER`, `PARTITION BY`), rankings (`ROW_NUMBER`, `RANK`, `DENSE_RANK`) e deslocamento (`LAG`, `LEAD`).
6. **Manipulação e Transações:** `INSERT`, `UPDATE`, `DELETE`, `UPSERT` (`ON CONFLICT`), controle transacional (`BEGIN`, `COMMIT`, `ROLLBACK`) e níveis de isolamento.
7. **Índices e Desempenho:** Análise de planos de execução (`EXPLAIN ANALYZE`), índices B-Tree, compostos, parciais, `GIN` (para `JSONB`) e atualização de estatísticas (`ANALYZE`).
8. **Bancos em Aplicações Reais:** `VIEWs`, `MATERIALIZED VIEWs`, funções armazenadas e `TRIGGERs`.
9. **Modelagem Avançada:** Normalização, escolha de tipos, constraints de domínio e evolução segura de schema.
