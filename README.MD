# Desafio de Projeto: Refinamento de Esquema E-Commerce

Este repositório contém a solução para o desafio de projeto da DIO, focado no refinamento de um esquema de banco de dados para um sistema de e-commerce. O objetivo foi aplicar conceitos de modelagem de dados para evoluir um modelo conceitual e lógico, atendendo a novos requisitos de negócio.

## 🎯 Objetivo do Desafio

Refinar o modelo de banco de dados de e-commerce apresentado, implementando as seguintes regras de negócio:

1.  **Cliente PJ e PF:** Uma conta pode ser PJ ou PF, mas não pode ter as duas informações simultaneamente.
2.  **Múltiplas Formas de Pagamento:** Um cliente pode ter mais de uma forma de pagamento cadastrada.
3.  **Rastreio de Entrega:** A entidade de entrega deve possuir um status e um código de rastreio.

## 📂 Arquivos no Repositório

* `README.md`: Este arquivo, com a descrição conceitual do projeto.
* `esquema_ecommerce.sql`: O script SQL (DDL) para criação de todas as tabelas do banco de dados refinado.

## 💡 Projeto Conceitual

A solução foi baseada no padrão de **Generalização/Especialização** para resolver o requisito de Cliente PF/PJ, garantindo integridade e evitando dados nulos.

* **Cliente:** Entidade principal que armazena dados comuns a todos os clientes (email, telefone, endereço).
* **ClientePF:** Uma **especialização** da entidade `Cliente`. Armazena dados exclusivos de pessoas físicas (CPF, nome).
* **ClientePJ:** Uma **especialização** da entidade `Cliente`. Armazena dados exclusivos de pessoas jurídicas (CNPJ, Razão Social).
* **FormaPagamento:** Armazena as N formas de pagamento de um cliente. Possui um relacionamento **1-N** com `Cliente`.
* **Pedido:** Entidade central que registra a transação.
* **Entrega:** Entidade com relacionamento **1-1** com `Pedido`. Inclui os atributos obrigatórios de `status_entrega` e `codigo_rastreio`.
