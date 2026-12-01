# Arruma os dados em formato longo

Empilha os três anos, com uma linha por unidade, ano e mês, junta ao
cadastro e calcula a medida relativa: consultas por equipe de saúde da
família (`valor / equipes`).

## Uso

``` r
arrumar(cadastro = ler_cadastro(), anuais = lapply(2023:2025, ler_anual))
```

## Argumentos

- cadastro:

  Tabela do cadastro, como a de
  [`ler_cadastro()`](https://igorgarciaa.github.io/tdr-projeto/reference/ler_cadastro.md).

- anuais:

  Lista de tabelas anuais, como as de
  [`ler_anual()`](https://igorgarciaa.github.io/tdr-projeto/reference/ler_anual.md).

## Valor

Um objeto de classe `tab_ubs`, que também é um tibble.

## Detalhes

O mês vira fator na ordem do calendário (a ordem das colunas do
arquivo). A junção usa `relationship = "many-to-one"`: cada linha das
medições encontra no máximo uma unidade no cadastro, e a função para se
alguma não encontrar nenhuma ou se o número de linhas mudar.

Os meses sem registro ficam como `NA` em `valor` e `relativa`. Os
resumos os excluem das médias e das somas e os contam à parte.

## Exemplos

``` r
x <- arrumar()
x
#> <tab_ubs> 11 unidades, 3 anos, 14 meses sem registro
#> # A tibble: 396 × 8
#>    codigo   ano mes   valor nome       distrito equipes relativa
#>    <chr>  <int> <fct> <dbl> <chr>      <chr>      <dbl>    <dbl>
#>  1 US01    2023 jan     353 UBS Portão Oeste          1      353
#>  2 US01    2023 fev     382 UBS Portão Oeste          1      382
#>  3 US01    2023 mar     447 UBS Portão Oeste          1      447
#>  4 US01    2023 abr     438 UBS Portão Oeste          1      438
#>  5 US01    2023 mai     443 UBS Portão Oeste          1      443
#>  6 US01    2023 jun     495 UBS Portão Oeste          1      495
#>  7 US01    2023 jul     486 UBS Portão Oeste          1      486
#>  8 US01    2023 ago     530 UBS Portão Oeste          1      530
#>  9 US01    2023 set     400 UBS Portão Oeste          1      400
#> 10 US01    2023 out     460 UBS Portão Oeste          1      460
#> # ℹ 386 more rows
```
