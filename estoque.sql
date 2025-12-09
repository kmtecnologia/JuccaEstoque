/* ============================================================
   SISTEMA JUCAESTOK - SCRIPT COMPLETO
   ============================================================ */

-- 1. CRIAÇÃO DA ESTRUTURA (DDL)
-- ------------------------------------------------------------

-- Criação da Tabela de Filiais (Requisito H)
CREATE TABLE Filiais (
    id_filial INT PRIMARY KEY AUTO_INCREMENT,
    nome_filial VARCHAR(100) NOT NULL,
    contato_responsavel VARCHAR(100),
    telefone VARCHAR(20)
);

-- Criação da Tabela de Produtos
CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

-- Criação da Tabela de Estoque (Associa Produtos às Filiais)
CREATE TABLE Estoque (
    id_filial INT,
    id_produto INT,
    quantidade INT DEFAULT 0,
    PRIMARY KEY (id_filial, id_produto),
    FOREIGN KEY (id_filial) REFERENCES Filiais(id_filial),
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);

-- 2. INSERÇÃO DE DADOS (DML) - (Requisito A)
-- ------------------------------------------------------------

-- Cadastrando Filiais
INSERT INTO Filiais (nome_filial, contato_responsavel, telefone) VALUES
('Filial 01', 'Gerente Carlos', '(11) 9999-0001'),
('Filial 02', 'Supervisora Ana', '(11) 9999-0002'),
('Filial 03', 'Líder Roberto', '(11) 9999-0003');

-- Cadastrando Produtos
INSERT INTO Produtos (nome_produto, descricao) VALUES
('Juca Cola 2L', 'Refrigerante 2 Litros'),
('Arroz Branco 5kg', 'Tipo 1'),
('Feijão Carioca 1kg', 'Grão nobre');

-- Lançando o Estoque (Exemplo do Juca Cola e outros)
-- Juca Cola (ID 1): Filial 1 (100un), Filial 2 (40un), Filial 3 (21un)
-- Outros produtos inseridos para testar "Estoque Baixo"
INSERT INTO Estoque (id_produto, id_filial, quantidade) VALUES
(1, 1, 100), -- Juca Cola na Filial 1
(1, 2, 40),  -- Juca Cola na Filial 2
(1, 3, 21),  -- Juca Cola na Filial 3 (BAIXO)
(2, 1, 10),  -- Arroz na Filial 1 (BAIXO)
(2, 2, 50),  -- Arroz na Filial 2
(3, 3, 5);   -- Feijão na Filial 3 (BAIXO)


/* ============================================================
   RELATÓRIOS E CONSULTAS (QUERIES)
   ============================================================ */

-- b) Calcular o estoque total de cada produto (soma de todas as filiais)
SELECT '--- RELATÓRIO B: ESTOQUE TOTAL POR PRODUTO ---' AS Titulo;
SELECT 
    p.nome_produto, 
    SUM(e.quantidade) AS total_rede
FROM Produtos p
JOIN Estoque e ON p.id_produto = e.id_produto
GROUP BY p.nome_produto;

-- c) Situação "Estoque Baixo" (< 30 unidades)
SELECT '--- RELATÓRIO C: ALERTA DE ESTOQUE BAIXO ---' AS Titulo;
SELECT 
    p.nome_produto, 
    'Estoque Baixo' AS situacao, 
    f.nome_filial,
    e.quantidade
FROM Estoque e
JOIN Produtos p ON e.id_produto = p.id_produto
JOIN Filiais f ON e.id_filial = f.id_filial
WHERE e.quantidade < 30;

-- d) Lista geral: O que há no estoque de cada filial
SELECT '--- RELATÓRIO D: LISTA GERAL ---' AS Titulo;
SELECT 
    f.nome_filial, 
    p.nome_produto, 
    e.quantidade
FROM Estoque e
JOIN Filiais f ON e.id_filial = f.id_filial
JOIN Produtos p ON e.id_produto = p.id_produto
ORDER BY f.nome_filial, p.nome_produto;

-- e) Exibir quanto de determinado produto possui (Ex: Juca Cola 2L)
SELECT '--- RELATÓRIO E: BUSCA POR JUCA COLA 2L ---' AS Titulo;
SELECT 
    f.nome_filial, 
    p.nome_produto, 
    e.quantidade
FROM Estoque e
JOIN Produtos p ON e.id_produto = p.id_produto
JOIN Filiais f ON e.id_filial = f.id_filial
WHERE p.nome_produto = 'Juca Cola 2L';

-- f) Exibir todos os produtos com estoque baixo POR FILIAL
SELECT '--- RELATÓRIO F: ESTOQUE BAIXO AGRUPADO POR FILIAL ---' AS Titulo;
SELECT 
    f.nome_filial,
    p.nome_produto,
    e.quantidade,
    f.contato_responsavel -- Útil para cobrar reposição
FROM Estoque e
JOIN Filiais f ON e.id_filial = f.id_filial
JOIN Produtos p ON e.id_produto = p.id_produto
WHERE e.quantidade < 30
ORDER BY f.nome_filial;

-- g) Estoque total da rede JucaEstok (Soma de todos os itens)
SELECT '--- RELATÓRIO G: TOTAL DE ITENS NA REDE ---' AS Titulo;
SELECT SUM(quantidade) AS volume_total_itens_empresa 
FROM Estoque;