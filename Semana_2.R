library(tidyverse)

# Imagine que carregamos as tabelas
items <- read_csv("data/olist_order_items_dataset.csv")
products <- read_csv("data/olist_products_dataset.csv")

# Fazendo o Join
df_completo <- items %>%
  left_join(products, by = "product_id")

# Técnica Sênior: Checar se perdemos dados no Join
nrow(items) == nrow(df_completo)


library(tidyverse)
library(DBI)
library(RSQLite)

# Criando a conexão com o seu caminho específico
# O "./" significa "pasta atual", "data/" é sua subpasta
con <- dbConnect(RSQLite::SQLite(), "./data/olist.db")

# Teste para ver se ele "segurou o livro":
dbListTables(con)

# 1. Buscando os dados (Supondo que a conexão 'con' já está aberta)
items <- dbReadTable(con, "olist_order_items_dataset")
products <- dbReadTable(con, "olist_products_dataset")

# 2. O Join e o Cálculo
analise_frete <- items %>%
  left_join(products, by = "product_id") %>%
  # Criamos a métrica: qual % do preço é frete?
  mutate(pct_frete = freight_value / price) %>%
  # Agrupamos por categoria
  group_by(product_category_name) %>%
  summarise(
    media_frete_pct = mean(pct_frete, na.rm = TRUE),
    total_vendas = n()
  ) %>%
  # Filtro de Sênior: Categorias com mais de 50 vendas (para ser relevante)
  filter(total_vendas > 50) %>%
  arrange(desc(media_frete_pct))

# Ver o resultado
head(analise_frete)
