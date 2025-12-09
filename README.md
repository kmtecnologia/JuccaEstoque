# 📦 JucaEstok - Sistema de Gerenciamento de Estoque

> Modelagem de banco de dados SQL para controle de inventário multi-filial.

![Status do Projeto](https://img.shields.io/badge/Status-Concluído-green) ![SQL](https://img.shields.io/badge/Linguagem-SQL-blue) ![Database](https://img.shields.io/badge/Database-MySQL-orange)

## 📄 Sobre o Projeto

O **JucaEstok** é um projeto de banco de dados relacional desenvolvido para gerenciar o estoque de uma rede de empórios. O objetivo principal é resolver o problema de descentralização de informações, permitindo o controle unificado de produtos espalhados por diversas filiais.

O sistema foi modelado para atender a requisitos reais de negócio, como cálculo de estoque global, alertas de reposição e gestão de dados de contato das filiais.

## 🎯 Funcionalidades e Regras de Negócio

O banco de dados foi projetado para responder às seguintes perguntas de negócio:

- [x] **Controle de Estoque por Filial:** Quanto de cada produto existe em cada loja?
- [x] **Estoque Unificado:** Qual o total de produtos somando todas as unidades da rede?
- [x] **Alerta de Reposição:** Quais produtos estão com "Estoque Baixo" (menos de 30 unidades) e em qual filial isso ocorre?
- [x] **Gestão de Filiais:** Cadastro de lojas e contato dos responsáveis.
- [x] **Relatórios Gerenciais:** Listagens completas para auditoria de inventário.

## 🗂️ Estrutura do Repositório

* `JuccaEstoque.mwb`: Arquivo de modelagem visual (**MySQL Workbench**). Contém o Diagrama Entidade-Relacionamento (DER).
* `script.sql`: Script DDL/DML completo. Cria o banco, as tabelas e insere dados fictícios para teste.
* `README.md`: Documentação do projeto.

## 🛠️ Modelagem de Dados

O projeto utiliza uma modelagem **Muitos-para-Muitos (N:N)** para associar Produtos e Filiais.

### Diagrama Simplificado
> **Produtos** `(1:N)` ↔ `(N:1)` **Estoque** `(1:N)` ↔ `(N:1)` **Filiais**

* **Tabela Produtos:** Catálogo único de itens.
* **Tabela Filiais:** Cadastro das lojas físicas.
* **Tabela Estoque:** Tabela associativa que define a *quantidade* de um produto em uma filial específica.

## 🚀 Como Executar

Você pode visualizar ou rodar este projeto de duas formas:

### Opção 1: Visualizar o Modelo (Gráfico)
1. Tenha o **MySQL Workbench** instalado.
2. Baixe e abra o arquivo `JuccaEstoque.mwb`.
3. Você verá o diagrama EER completo com os relacionamentos visuais.

### Opção 2: Rodar o Banco de Dados (SQL)
1. Abra seu SGBD favorito (MySQL Workbench, DBeaver, phpMyAdmin).
2. Abra o arquivo `script.sql`.
3. Execute todo o script. Ele irá:
    * Criar as tabelas (`CREATE TABLE`).
    * Inserir dados de exemplo (`INSERT INTO`).
    * Gerar os relatórios de teste automaticamente.

## 📊 Exemplos de Consultas (Queries)

Abaixo estão algumas das principais queries desenvolvidas no projeto:

**1. Identificar produtos com Estoque Baixo (< 30 un):**
```sql
SELECT 
    p.nome_produto, 
    f.nome_filial,
    e.quantidade AS qtd_critica
FROM Estoque e
JOIN Produtos p ON e.id_produto = p.id_produto
JOIN Filiais f ON e.id_filial = f.id_filial
WHERE e.quantidade < 30;