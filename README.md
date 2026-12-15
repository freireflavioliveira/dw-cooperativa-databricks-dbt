# Mini DW — Cooperativa de Crédito (Databricks + dbt)

Mini data warehouse de uma cooperativa de crédito fictícia, construído no **Databricks Free Edition** com **dbt** e arquitetura medalhão (bronze, prata e ouro).

![Dashboard](C:\Users\Flávio Freire\Downloads\dashboard.png)

## Arquitetura

```
Notebook PySpark  →  bronze (Delta)  →  dbt: silver (staging)  →  dbt: gold (modelo estrela)  →  Dashboard
```

| Camada | Schema | Conteúdo |
|---|---|---|
| Bronze | `workspace.bronze` | 4 tabelas brutas: associados, contas, transações e chamados no estilo Jira, com sujeira proposital |
| Prata | `workspace.silver` | 4 views `stg_*` limpas e padronizadas pelo dbt |
| Ouro | `workspace.gold` | Modelo estrela: `dim_associado`, `dim_data`, `dim_canal`, `fct_transacoes` e `fct_chamados` |

## Tecnologias

- Databricks Free Edition: Unity Catalog, notebooks, SQL Warehouse Serverless e AI/BI Dashboards
- PySpark e Delta Lake para a ingestão bronze
- dbt-core com dbt-databricks para transformação, testes e documentação
- Git e GitHub

## Estrutura do repositório

```
notebooks/01_ingestao_bronze.ipynb   # gera os dados e grava o bronze
models/staging/                       # _sources.yml e modelos stg_*
models/marts/                         # dimensões, fatos e _marts.yml
macros/generate_schema_name.sql       # grava cada camada no schema certo
tests/valor_positivo.sql              # teste de qualidade customizado
dbt_project.yml
```

## Qualidade e documentação

- Testes genéricos (`unique`, `not_null`, `relationships`, `accepted_values`) e o teste customizado `valor_positivo`
- Documentação e linhagem geradas com `dbt docs generate`

![Linhagem](docs/img/linhagem.png)

## Dashboard

4 visuais sobre a camada ouro, com filtro por segmento (PF ou PJ):

1. Volume transacionado por mês
2. Ticket médio por segmento e canal
3. Chamados por status e prioridade
4. Tempo médio de resolução (SLA) por categoria

## Como rodar

1. Rode o notebook `01_ingestao_bronze` no Databricks para criar o bronze.
2. Crie o ambiente e instale o dbt:
   ```
   python -m venv .venv
   .venv\Scripts\Activate.ps1
   pip install dbt-databricks
   ```
3. Configure o `~/.dbt/profiles.yml` com host e http_path do seu SQL Warehouse. O token vem da variável `DBT_DATABRICKS_TOKEN` e nunca fica no repositório.
4. Rode:
   ```
   dbt debug
   dbt build
   dbt docs generate
   ```
