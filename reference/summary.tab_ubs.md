# Conferência por ano

Conferência por ano

## Uso

``` r
# método S3 para a classe 'tab_ubs'
summary(object, ...)
```

## Argumentos

- object:

  Objeto de classe `tab_ubs`.

- ...:

  Não usado.

## Valor

Um tibble com uma linha por ano e as colunas `linhas`, `sem_registro` e
`soma` (soma dos valores registrados).

## Exemplos

``` r
summary(consultas)
#> # A tibble: 3 × 4
#>     ano linhas sem_registro   soma
#>   <int>  <int>        <int>  <dbl>
#> 1  2023    132            5 162366
#> 2  2024    132            5 168400
#> 3  2025    132            4 173687
```
