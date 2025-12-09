# 📦 JucaEstok - Gerenciador de Estoque

> Sistema básico de gerenciamento de estoque para redes de empórios com múltiplas filiais.

Este projeto consiste na modelagem de banco de dados (SQL) para o **JucaEstok**, focado em processar dados de inventário, controlar quantidades por filial e gerar relatórios de reposição (estoque baixo).

## 📋 Funcionalidades

O sistema foi modelado para atender aos seguintes requisitos de negócio:

- [x] **Controle Multi-Filial:** Armazena estoques distintos para cada unidade (Ex: Filial Centro, Norte, Sul).
- [x] **Cadastro de Filiais:** Mantém dados de contato dos responsáveis por cada loja.
- [x] **Cálculo de Estoque Global:** Soma automática do inventário de toda a rede.
- [x] **Alertas de Estoque Baixo:** Identifica produtos com menos de 30 unidades e aponta em qual filial ocorre a escassez.
- [x] **Relatórios Detalhados:** Listagens por produto, por filial ou visão geral da rede.

## 🗂️ Estrutura do Banco de Dados (Schema)

O modelo utiliza uma estrutura relacional **N:N (Muitos-para-Muitos)** para conectar Produtos e Filiais através da tabela de Estoque.

### Diagrama Simplificado
`Produtos` ↔ `Estoque` ↔ `Filiais`

### Tabelas
1. **Produtos:** Catálogo de itens (Nome, Descrição).
2. **Filiais:** Dados das lojas (Nome, Contato do Responsável, Telefone).
3. **Estoque:** Tabela associativa. Define **quanto** de **qual produto** existe em **qual filial**.

## 🛠️ Tecnologias Utilizadas

* **SQL (Standard):** Compatível com MySQL, MariaDB, PostgreSQL.
* **MySQL Workbench:** Utilizado para modelagem visual (arquivo `.mwb` incluso).

## 🚀 Como Executar

### 1. Importando o Modelo Visual
O arquivo `JuccaEstoque.mwb` pode ser aberto diretamente no **MySQL Workbench**:
1. Abra o MySQL Workbench.
2. Vá em `File` > `Open Model`.
3. Selecione o arquivo `.mwb` deste repositório para visualizar o Diagrama ER (Entidade-Relacionamento).

### 2. Rodando o Script SQL
Para criar o banco e inserir os dados de teste:
1. Copie o conteúdo do arquivo `script.sql` (ou o código gerado).
2. Cole no seu editor SQL favorito (DBeaver, Workbench, phpMyAdmin).
3. Execute o script completo.

## 📊 Exemplos de Consultas (Queries)

Aqui estão alguns dos relatórios principais que o sistema gera:

**Verificar produtos com Estoque Baixo (< 30 un):**
```sql
SELECT 
    p.nome_produto, 
    f.nome_filial,
    e.quantidade
FROM Estoque e
JOIN Produtos p ON e.id_produto = p.id_produto
JOIN Filiais f ON e.id_filial = f.id_filial
WHERE e.quantidade < 30;