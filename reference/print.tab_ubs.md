# Imprime a tabela arrumada

Escreve uma linha de resumo (unidades, anos e meses sem registro) e
depois imprime a tabela como um tibble.

## Uso

``` r
# método S3 para a classe 'tab_ubs'
print(x, ...)
```

## Argumentos

- x:

  Objeto de classe `tab_ubs`.

- ...:

  Repassados ao [`print()`](https://rdrr.io/r/base/print.html) do
  tibble, como `n`.

## Valor

`x`, de forma invisível.

## Exemplos

``` r
print(consultas, n = 3)
#> <tab_ubs> 11 unidades, 3 anos, 14 meses sem registro
#> # A tibble: 396 × 8
#>   codigo   ano mes   valor nome       distrito equipes relativa
#>   <chr>  <int> <fct> <dbl> <chr>      <chr>      <dbl>    <dbl>
#> 1 US01    2023 jan     353 UBS Portão Oeste          1      353
#> 2 US01    2023 fev     382 UBS Portão Oeste          1      382
#> 3 US01    2023 mar     447 UBS Portão Oeste          1      447
#> # ℹ 393 more rows
```
