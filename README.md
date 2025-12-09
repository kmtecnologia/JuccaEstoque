# 📦 JucaEstok - Sistema de Gerenciamento de Estoque

> Projeto de modelagem de banco de dados SQL para controle de inventário descentralizado em múltiplas filiais.

![Status](https://img.shields.io/badge/Status-Concluído-green) ![Database](https://img.shields.io/badge/Database-MySQL-blue) ![Language](https://img.shields.io/badge/Linguagem-SQL-orange)

## 📋 Sobre o Projeto

O **JucaEstok** é um sistema de banco de dados relacional desenvolvido para resolver o problema de controle de estoque em redes de varejo. O sistema permite rastrear a quantidade exata de produtos em diferentes lojas físicas, centralizando a informação para a tomada de decisão.

O foco principal é o processamento de dados para gerar relatórios de reposição e auditoria de inventário global.

## 🎯 Funcionalidades

O banco de dados foi modelado para atender aos seguintes requisitos de negócio:

- [x] **Gestão Multi-Filial:** Cadastro de diversas lojas e contatos de gerentes.
- [x] **Rastreio de Estoque:** Associação de produtos a filiais específicas com quantidades individuais.
- [x] **Cálculo Global:** Soma automática do estoque de um produto em toda a rede.
- [x] **Alerta de Estoque Baixo:** Identificação automática de produtos com menos de 30 unidades e localização da filial afetada.
- [x] **Relatórios:** Listagens detalhadas por produto, por filial ou visão geral.

## 🗂️ Arquivos do Repositório

| Arquivo | Descrição |
| :--- | :--- |
| **`JuccaEstoque.mwb`** | Arquivo de modelagem visual (**MySQL Workbench**). Contém o Diagrama Entidade-Relacionamento (DER). |
| **`script.sql`** | Script SQL completo (DDL/DML). Cria o banco, as tabelas, insere dados de teste e executa as consultas. |
| **`README.md`** | Documentação técnica do projeto. |

## 🛠️ Modelagem de Dados

O projeto utiliza uma estrutura relacional normalizada, com um relacionamento **Muitos-para-Muitos (N:N)** entre Produtos e Filiais.

### Diagrama Simplificado (ER)

```mermaid
erDiagram
    PRODUTOS ||--o{ ESTOQUE : "está no"
    FILIAIS ||--o{ ESTOQUE : "possui"

    PRODUTOS {
        int id_produto PK
        string nome
        string descricao
    }

    FILIAIS {
        int id_filial PK
        string nome_filial
        string contato
    }

    ESTOQUE {
        int id_filial FK
        int id_produto FK
        int quantidade
    }