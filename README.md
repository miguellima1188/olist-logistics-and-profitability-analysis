# 🛒 Olist Analytics - Semana 2: Joins, Granularidade e Rentabilidade de Frete

## 📖 Sobre o Projeto
Na segunda semana da trilha de Engenharia Analítica, o foco mudou da limpeza básica para a **arquitetura de dados e joins complexos**. Trabalhamos com o dataset real da Olist para resolver um problema clássico de e-commerce: **A análise de custos logísticos por categoria de produto.**

O desafio central foi cruzar dados de três domínios diferentes (Vendas, Produtos e Logística) garantindo a integridade dos valores e evitando a duplicação de registros por erro de granularidade.

---

## 🛠️ Stack Técnica
- **SQL (SQLite):** Construção de queries multi-join e agregações complexas.
- **R (tidyverse):** Manipulação de dados, feature engineering e análise de dispersão.
- **DBI/RSQLite:** Interface de comunicação entre linguagem de programação e banco de dados.

---

## 🔍 Problemas de Negócio Resolvidos

### 1. Integridade de Granularidade (SQL)
Ao unir `orders` com `order_items`, um pedido pode aparecer múltiplas vezes. Desenvolvi queries utilizando `GROUP BY` e Aliases (`AS`) para consolidar o faturamento real sem triplicar valores de frete ou taxas fixas.

### 2. Análise de Share de Frete (R)
Utilizando o pacote `dplyr`, criei a métrica **Freight-to-Price Ratio**. 
- **Objetivo:** Identificar categorias onde o frete é uma barreira de conversão (acima de 20% do valor do produto).
- **Filtro de Relevância:** Aplicamos filtros de volume (n > 50 vendas) para garantir que a média estatística não fosse distorcida por vendas isoladas.

---

## 💻 Fragmentos de Código Chave

### Join Triplo em SQL
```sql
SELECT 
    p.product_category_name,
    COUNT(i.order_id) as volume_vendas,
    AVG(i.freight_value) as frete_medio
FROM olist_order_items_dataset i
JOIN olist_products_dataset p ON i.product_id = p.product_id
JOIN olist_orders_dataset o ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY frete_medio DESC;