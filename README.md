# 🛒 Projeto E-commerce — Modelagem Lógica e Consultas SQL

## 📌 Descrição do Desafio

Este projeto consiste na **replicação e no refinamento do modelo lógico de banco de dados** para um cenário de **e-commerce**, conforme proposto no desafio.

O trabalho envolveu a criação do **script SQL de criação do esquema**, a definição correta de **chaves primárias, chaves estrangeiras e constraints**, o mapeamento de **relacionamentos do modelo EER**, a **persistência de dados fictícios para testes** e a elaboração de **consultas SQL mais complexas**.

O foco principal foi garantir **integridade referencial**, **clareza da modelagem** e **uso adequado das cláusulas SQL exigidas**.

---

## 🎯 Objetivos do Projeto

* Replicar o **modelo lógico** do cenário de e-commerce
* Aplicar corretamente:

  * Chaves primárias e estrangeiras
  * Constraints (`NOT NULL`, `UNIQUE`, `ENUM`, `CHECK`)
  * Relacionamentos 1:N e N:N
* Refinar o modelo conforme solicitado no desafio:

  * Cliente Pessoa Física (PF) e Pessoa Jurídica (PJ)
  * Múltiplas formas de pagamento por cliente
  * Controle de pedidos e status de entrega
* Criar queries SQL que utilizem:

  * `SELECT`
  * `WHERE`
  * `JOIN`
  * `ORDER BY`
  * `GROUP BY`
  * `HAVING`
  * Atributos derivados

---

## 🗂️ Visão Geral do Modelo Lógico

### 🔹 Entidades Principais

* **clients**
  Armazena os dados dos clientes do e-commerce.

* **product**
  Representa os produtos disponíveis para venda.

* **orders**
  Registra os pedidos realizados pelos clientes, com status e informações de entrega.

* **payments**
  Permite que um cliente possua **mais de uma forma de pagamento**, conforme refinamento do desafio.

* **productStorage**
  Controla os depósitos e quantidades em estoque.

---

## 🧩 Entidade Genérica e Especializações (Modelo EER)

* **person**
  Entidade genérica que representa **Pessoa Física (PF)** ou **Pessoa Jurídica (PJ)**.
  Uma pessoa pode ser PF ou PJ, mas **nunca ambas**, regra garantida por `ENUM` e `CHECK`.

* **supplier**
  Representa os fornecedores do sistema, associados obrigatoriamente a uma pessoa jurídica.

* **seller**
  Representa os vendedores do sistema, também associados à entidade `person`.

---

## 🔗 Relacionamentos Muitos-para-Muitos (N:N)

* **productOrder**
  Relaciona produtos e pedidos.

* **productSupplier**
  Relaciona produtos e fornecedores.

* **productSeller**
  Relaciona produtos e vendedores.

* **storageLocation**
  Relaciona produtos e depósitos, permitindo controlar a localização física do estoque.

---

## 🛠️ Refinamentos Aplicados

### ✔️ Cliente PF e PJ

Implementação da entidade `person`, garantindo:

* Exclusividade entre CPF e CNPJ
* Uma conta sendo PF ou PJ, mas não ambas

### ✔️ Pagamento

Implementação da tabela `payments`, permitindo **múltiplas formas de pagamento por cliente**.

### ✔️ Pedido e Entrega

Pedidos com:

* Status controlado por `ENUM`
* Descrição
* Valor de envio
* Indicação de pagamento em dinheiro

---

## 📥 Persistência de Dados

O banco de dados foi populado com **dados fictícios**, respeitando todas as regras de integridade definidas no modelo lógico.

Os dados foram inseridos **na ordem correta (entidades pai → entidades filhas)**, evitando conflitos de chaves estrangeiras.

---

## 🔍 Consultas SQL Desenvolvidas

As consultas foram criadas para responder perguntas reais do cenário de e-commerce, atendendo aos requisitos do desafio.

### Exemplos de perguntas respondidas:

* Quantos pedidos foram feitos por cada cliente?
* Quais clientes realizaram dois ou mais pedidos?
* Quais produtos foram mais vendidos?
* Quais fornecedores fornecem quais produtos?
* Algum vendedor também é fornecedor?
* Qual o estoque total disponível por produto?

### Conceitos aplicados nas queries:

* Recuperações simples com `SELECT`
* Filtros com `WHERE`
* Junções entre tabelas com `JOIN`
* Ordenação com `ORDER BY`
* Agregações com `GROUP BY`
* Filtros em agregações com `HAVING`
* Atributos derivados com funções SQL (`CONCAT`, `SUM`, `IF`, `COALESCE`)

Todas as consultas estão **comentadas no script**, explicando o que cada query faz e qual pergunta ela responde.

---

## 🧰 Tecnologias Utilizadas

* **MySQL 8+**
* **MySQL Workbench**
* **SQL (DDL e DML)**

---

## ✅ Conclusão

Este projeto demonstra a aplicação prática de **modelagem de dados**, **relacionamentos EER**, **integridade referencial** e **consultas SQL avançadas** em um cenário realista de e-commerce.

O resultado final é um banco de dados consistente, bem estruturado e acompanhado de consultas SQL que evidenciam o domínio dos principais recursos da linguagem, estando pronto para avaliação e publicação em repositório GitHub como parte do portfólio acadêmico e profissional.
