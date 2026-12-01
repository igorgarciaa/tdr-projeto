# Consultas nas unidades básicas de saúde (dados simulados)

Tabela arrumada com o número mensal de consultas por unidade básica de
saúde, de 2023 a 2025, gerada por
[`arrumar()`](https://igorgarciaa.github.io/tdr-projeto/reference/arrumar.md)
a partir dos arquivos de `inst/extdata/`. Meses sem registro aparecem
como `NA` (ver
[resumos](https://igorgarciaa.github.io/tdr-projeto/reference/resumos.md)).

## Uso

``` r
consultas
```

## Formato

Um objeto de classe `tab_ubs` (um tibble) com 396 linhas, uma por
unidade, ano e mês, e 8 colunas:

- codigo:

  Código da unidade.

- ano:

  Ano, de 2023 a 2025.

- mes:

  Mês, fator de `jan` a `dez`.

- valor:

  Consultas realizadas no mês; `NA` quando não há registro.

- nome:

  Nome da unidade, do cadastro.

- distrito:

  Distrito (Norte, Sul, Leste ou Oeste), do cadastro.

- equipes:

  Equipes de saúde da família, do cadastro.

- relativa:

  Consultas por equipe (`valor / equipes`).

## Fonte

Dados simulados para o login igorgarciaa na disciplina Tecnologia de
Dados (UFPR), <https://fernandomayer.github.io/data/tdr/>.
