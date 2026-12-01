# Lê um arquivo anual de consultas

Lê um dos arquivos anuais (uma linha por unidade, uma coluna por mês,
separador `;`, mês sem registro marcado com `-`) e acrescenta a coluna
`ano`.

## Uso

``` r
ler_anual(ano, arquivo = caminho_dados(sprintf("consultas_%d.csv", ano)))
```

## Argumentos

- ano:

  Ano do arquivo: 2023, 2024 ou 2025.

- arquivo:

  Caminho do arquivo. O padrão é o arquivo do ano guardado no pacote.

## Valor

Um tibble com `codigo`, as colunas `jan` a `dez` e `ano`.

## Exemplos

``` r
ler_anual(2023)
#> # A tibble: 11 × 14
#>    codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov
#>    <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 US01     353   382   447   438   443   495   486   530   400   460   386
#>  2 US02     364   382   456   452   456   495    NA   466   422   459   381
#>  3 US03    1129  1069  1180  1105  1332  1490  1233  1265  1291  1317  1221
#>  4 US04     713   683   710   809   849   882   921   780   911   880   798
#>  5 US05     626   653   667   751   783   780   954   945   743   730   636
#>  6 US06    2654  2921  2737  3314  3336  3248  3328  3879  2660  2550  2862
#>  7 US07     410   464   603   596   511   587   638   541   536   510   498
#>  8 US08    1762  1790  2117  2238  2393    NA  2638  2254  2104  2367  1823
#>  9 US10    1672  2014  2020  2019  2105  2413  2133  2675  2259  2047  2107
#> 10 US11    1888  2059  2102  1787  2346  2441    NA  2319  2150  2064  1690
#> 11 US12     614   654   864   915   860   950  1062   943   840   815   712
#> # ℹ 2 more variables: dez <dbl>, ano <int>
```
