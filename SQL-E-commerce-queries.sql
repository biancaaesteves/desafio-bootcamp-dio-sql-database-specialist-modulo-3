-- =========================================================
-- DESAFIO DIO — E-COMMERCE (SCRIPT DE CONSULTAS)

-- =========================================================

USE ecommerce;

-- =========================================================
-- Q1) Recuperação simples (SELECT): listar clientes cadastrados
-- Pergunta: Quais clientes existem no sistema?
-- =========================================================
SELECT idClient, Fname, Lname, CPF, Address
FROM clients
ORDER BY idClient;

-- =========================================================
-- Q2) WHERE (filtro): clientes por sobrenome
-- Pergunta: Quais clientes têm o sobrenome "Silva"?
-- =========================================================
SELECT idClient, Fname, Lname, CPF
FROM clients
WHERE Lname = 'Silva'
ORDER BY Fname;

-- =========================================================
-- Q3) Atributo derivado (expressão): nome completo + "tipo de pagamento"
-- Pergunta: Como exibir o nome completo do cliente e um rótulo de pagamento em dinheiro?
-- (atributo derivado: nome_completo e tipo_pagamento)
-- =========================================================
SELECT
  o.idOrder,
  CONCAT(c.Fname,' ',c.Lname) AS nome_completo,
  o.orderStatus,
  IF(o.paymentCash = TRUE, 'Dinheiro', 'Outro') AS tipo_pagamento,
  o.sendValue,
  (o.sendValue + 0) AS valor_total_derivado
FROM orders o
INNER JOIN clients c
  ON c.idClient = o.idOrderClient
ORDER BY o.idOrder;

-- =========================================================
-- Q4) ORDER BY: produtos por avaliação (maior para menor)
-- Pergunta: Quais são os produtos melhor avaliados?
-- =========================================================
SELECT idProduct, Pname, category, avaliacao
FROM product
ORDER BY avaliacao DESC, Pname ASC;

-- =========================================================
-- Q5) JOIN (visão complexa): pedidos + cliente
-- Pergunta: Quais pedidos foram feitos, por quem e com qual status?
-- =========================================================
SELECT
  o.idOrder,
  CONCAT(c.Fname,' ',c.Lname) AS cliente,
  o.orderStatus,
  o.orderDescription,
  o.sendValue
FROM orders o
INNER JOIN clients c
  ON c.idClient = o.idOrderClient
ORDER BY o.idOrder;

-- =========================================================
-- Q6) JOIN + WHERE: itens de um pedido específico
-- Pergunta: Quais produtos e quantidades existem no pedido X?
-- (troque o número do pedido no WHERE)
-- =========================================================
SELECT
  o.idOrder,
  p.Pname AS produto,
  po.poQuantity AS quantidade,
  po.poStatus AS status_item
FROM productOrder po
INNER JOIN orders o
  ON o.idOrder = po.idPOorder
INNER JOIN product p
  ON p.idProduct = po.idPOproduct
WHERE o.idOrder = 1
ORDER BY p.Pname;

-- =========================================================
-- Q7) JOIN + GROUP BY: quantos pedidos por cliente
-- Pergunta: Quantos pedidos foram feitos por cada cliente?
-- =========================================================
SELECT
  c.idClient,
  CONCAT(c.Fname,' ',c.Lname) AS cliente,
  COUNT(o.idOrder) AS qtd_pedidos
FROM clients c
LEFT JOIN orders o
  ON o.idOrderClient = c.idClient
GROUP BY c.idClient, cliente
ORDER BY qtd_pedidos DESC, cliente;

-- =========================================================
-- Q8) HAVING: clientes com 2+ pedidos
-- Pergunta: Quais clientes fizeram 2 ou mais pedidos?
-- =========================================================
SELECT
  c.idClient,
  CONCAT(c.Fname,' ',c.Lname) AS cliente,
  COUNT(o.idOrder) AS qtd_pedidos
FROM clients c
INNER JOIN orders o
  ON o.idOrderClient = c.idClient
GROUP BY c.idClient, cliente
HAVING COUNT(o.idOrder) >= 2
ORDER BY qtd_pedidos DESC, cliente;

-- =========================================================
-- Q9) JOIN + atributo derivado + ORDER BY: ranking de produtos mais vendidos (por quantidade)
-- Pergunta: Quais produtos foram mais vendidos (em quantidade)?
-- =========================================================
SELECT
  p.idProduct,
  p.Pname AS produto,
  SUM(po.poQuantity) AS total_vendido
FROM productOrder po
INNER JOIN product p
  ON p.idProduct = po.idPOproduct
GROUP BY p.idProduct, produto
ORDER BY total_vendido DESC, produto;

-- =========================================================
-- Q10) JOIN: relação fornecedores e produtos fornecidos
-- Pergunta: Qual fornecedor fornece quais produtos e em qual quantidade?
-- =========================================================
SELECT
  s.idSupplier,
  s.socialName AS fornecedor,
  p.idProduct,
  p.Pname AS produto,
  ps.quantity AS qtd_fornecida
FROM productSupplier ps
INNER JOIN supplier s
  ON s.idSupplier = ps.idPsSupplier
INNER JOIN product p
  ON p.idProduct = ps.idPsProduct
ORDER BY fornecedor, produto;

-- =========================================================
-- Q11) JOIN: relação de nomes dos fornecedores e nomes dos produtos (resumo)
-- Pergunta: Listar apenas fornecedor e produto (fácil de ler para relatório)
-- =========================================================
SELECT
  s.socialName AS fornecedor,
  p.Pname AS produto
FROM productSupplier ps
INNER JOIN supplier s
  ON s.idSupplier = ps.idPsSupplier
INNER JOIN product p
  ON p.idProduct = ps.idPsProduct
ORDER BY fornecedor, produto;

-- =========================================================
-- Q12) Relação produtos, fornecedores e estoques (visão completa)
-- Pergunta: Para cada produto, quais fornecedores existem e em quais depósitos ele aparece?
-- =========================================================
SELECT
  p.idProduct,
  p.Pname AS produto,
  s.socialName AS fornecedor,
  st.storageLocation AS deposito,
  st.quantity AS qtd_no_deposito
FROM product p
LEFT JOIN productSupplier ps
  ON ps.idPsProduct = p.idProduct
LEFT JOIN supplier s
  ON s.idSupplier = ps.idPsSupplier
LEFT JOIN storageLocation sl
  ON sl.idLproduct = p.idProduct
LEFT JOIN productStorage st
  ON st.idProdStorage = sl.idLstorage
ORDER BY p.idProduct, fornecedor, deposito;

-- =========================================================
-- Q13) Estoque total por produto (derivado com COALESCE + SUM) + HAVING
-- Pergunta: Quais produtos estão com estoque total abaixo de 100?
-- =========================================================
SELECT
  p.idProduct,
  p.Pname AS produto,
  COALESCE(SUM(st.quantity), 0) AS estoque_total
FROM product p
LEFT JOIN storageLocation sl
  ON sl.idLproduct = p.idProduct
LEFT JOIN productStorage st
  ON st.idProdStorage = sl.idLstorage
GROUP BY p.idProduct, produto
HAVING COALESCE(SUM(st.quantity), 0) < 100
ORDER BY estoque_total ASC, produto;

-- =========================================================
-- Q14) Pagamento: múltiplas formas por cliente
-- Pergunta: Quais formas de pagamento cada cliente cadastrou?
-- =========================================================
SELECT
  c.idClient,
  CONCAT(c.Fname,' ',c.Lname) AS cliente,
  pay.typePayment AS forma_pagamento,
  pay.limitAvailable AS limite
FROM clients c
LEFT JOIN payments pay
  ON pay.idPaymentClient = c.idClient
ORDER BY c.idClient, forma_pagamento;

-- =========================================================
-- Q15) Pergunta do desafio: "Algum vendedor também é fornecedor?"
-- Lógica: seller e supplier compartilham a mesma tabela person.
-- Se existir a mesma pessoa (idPerson) nas duas tabelas, ele é ambos.
-- =========================================================
SELECT
  p.idPerson,
  s.socialName AS nome_fornecedor,
  se.socialName AS nome_vendedor
FROM person p
INNER JOIN supplier s
  ON s.idSupplierPerson = p.idPerson
INNER JOIN seller se
  ON se.idSellerPerson = p.idPerson
ORDER BY p.idPerson;

-- =========================================================
-- Q16) Clientes PF/PJ (refinamento): listar pessoas e tipo (PF/PJ)
-- Observação: No seu modelo, PF/PJ está em person (CPF ou CNPJ exclusivo).
-- Pergunta: Quais pessoas são PF e quais são PJ?
-- =========================================================
SELECT
  idPerson,
  tipoPessoa,
  CPF,
  CNPJ
FROM person
ORDER BY idPerson;

