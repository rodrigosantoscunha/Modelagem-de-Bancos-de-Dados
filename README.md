# Experiência Prática IV: Implementação e Manipulação de Dados (Clínica Veterinária)

## Aluno: Rodrigo dos Santos Cunha
## Matrícula: 46492399
## Disciplina: Modelagem de Banco de Dados

Este repositório contém os scripts SQL desenvolvidos para a Experiência Prática IV, que visa a implementação e manipulação de dados no modelo lógico da Clínica Veterinária, criado nas etapas anteriores.

O projeto utiliza o esquema relacional normalizado em 3FN. Os scripts são compatíveis com a sintaxe SQL padrão, sendo testados em ambiente MySQL/PostgreSQL (simulado).

### Estrutura do Repositório

*   `sql/01_ddl_create_tables.sql`: Script de **Definição de Dados (DDL)** para criar todas as tabelas do esquema.
*   `sql/02_dml_insert_data.sql`: Script de **Manipulação de Dados (DML)** para popular as tabelas com dados iniciais.
*   `sql/03_dml_select_queries.sql`: Script com consultas **SELECT** complexas, utilizando JOINs, WHERE, ORDER BY e LIMIT.
*   `sql/04_dml_update_delete.sql`: Script com comandos **UPDATE** e **DELETE** com condições, demonstrando a manipulação segura dos dados.

### Instruções de Execução

1.  **Configuração do Ambiente:** Utilize um SGBD Relacional (MySQL, PostgreSQL, etc.) e uma ferramenta de administração (Workbench, PGAdmin).
2.  **Criação do Banco de Dados:** Crie um novo banco de dados vazio (ex: `clinica_veterinaria`).
3.  **Criação das Tabelas:** Execute o script `sql/01_ddl_create_tables.sql` para criar a estrutura do banco.
4.  **Inserção de Dados:** Execute o script `sql/02_dml_insert_data.sql` para popular as tabelas.
5.  **Testes:** Execute os scripts `sql/03_dml_select_queries.sql` e `sql/04_dml_update_delete.sql` para validar as consultas e a manipulação de dados.
