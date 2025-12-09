-- Exibe produtos com menos de 30 unidades e o contato da loja para reposição
SELECT 
    f.nome_filial,
    p.nome_produto, 
    e.quantidade AS qtd_critica,
    f.contato_responsavel
FROM Estoque e
JOIN Produtos p ON e.id_produto = p.id_produto
JOIN Filiais f ON e.id_filial = f.id_filial
WHERE e.quantidade < 30
ORDER BY f.nome_filial;