# 🛒 Projeto – Banco de Dados E-commerce

## 📌 Sobre o Projeto

Este projeto apresenta a modelagem lógica e implementação de um banco de dados para um cenário de **E-commerce**, aplicando conceitos de:

- Modelagem EER
- Mapeamento para Modelo Relacional
- Definição de chaves primárias e estrangeiras
- Constraints e integridade referencial
- Relacionamentos 1:N e N:N
- Especialização (Cliente PF e PJ)

O objetivo foi refinar o modelo original proposto no desafio, incorporando melhorias estruturais e regras de negócio adicionais.

---

## 🧱 Estrutura do Repositório

O projeto contém os seguintes arquivos:

- 📄 `script.sql` → Script inicial fornecido no desafio  
- 📄 `script-refinado.sql` → Versão aprimorada com:
  - Especialização Cliente PF/PJ
  - Múltiplas formas de pagamento por cliente
  - Entidade Entrega com status e código de rastreio
  - Ajustes de constraints e relacionamentos

---

## 🧠 Regras de Negócio Implementadas

- Um cliente pode ser **PF ou PJ**, mas nunca ambos
- Um cliente pode possuir **múltiplas formas de pagamento**
- Cada pedido possui **status e entrega com rastreamento**
- Produtos podem ser vendidos por múltiplos vendedores
- Controle de estoque por localização

---

## 🔎 Consultas Desenvolvidas

O projeto inclui queries com:

- `SELECT`
- `WHERE`
- `GROUP BY`
- `JOIN`

Exemplos de perguntas respondidas:

- Quantos pedidos cada cliente realizou?
- Quais clientes possuem mais de um pedido?
- Algum vendedor também é fornecedor?
- Qual o valor total de cada pedido?

---

## 🛠 Tecnologias Utilizadas

- MySQL
- SQL
- Modelagem Relacional

---

## 👨‍💻 Autor

Jefferson Garcia  
Graduado em Ciência da Computação  
Estudante de Administração
