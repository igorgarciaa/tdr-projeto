# Resumos da tabela arrumada

Média de consultas por equipe, total de consultas e meses sem registro
por unidade, por distrito, por ano ou por mês.

## Uso

``` r
resumo_unidade(x)

resumo_distrito(x, por_ano = FALSE)

resumo_ano(x)

resumo_mes(x, por_ano = FALSE)
```

## Argumentos

- x:

  Objeto de classe `tab_ubs`, como o de
  [`arrumar()`](https://igorgarciaa.github.io/tdr-projeto/reference/arrumar.md).

- por_ano:

  Se `TRUE`, separa também por ano.

## Valor

Um tibble com uma linha por grupo e as colunas `media_relativa`, `total`
e `sem_registro`.

## Detalhes

Decisão sobre os meses sem registro: são tratados como ausentes, e não
como zero, porque não houve medição. Ficam fora das médias e das somas
(`na.rm = TRUE`) e são contados em `sem_registro`.

## Exemplos

``` r
resumo_unidade(consultas)
#> # A tibble: 11 × 6
#>    codigo nome              distrito media_relativa  total sem_registro
#>    <chr>  <chr>             <chr>             <dbl>  <dbl>        <int>
#>  1 US01   UBS Portão        Oeste              426.  14495            2
#>  2 US02   UBS Tarumã        Norte              437.  14868            2
#>  3 US03   UBS Água Verde    Norte              426.  44712            1
#>  4 US04   UBS Bacacheri     Leste              418.  30127            0
#>  5 US05   UBS Fazendinha    Norte              373.  26827            0
#>  6 US06   UBS Ahú           Sul                518. 105713            2
#>  7 US07   UBS Tatuquara     Leste              273.  19086            1
#>  8 US08   UBS Cajuru        Sul                369.  77520            1
#>  9 US10   UBS Sítio Cercado Sul                424.  72085            2
#> 10 US11   UBS Orleans       Oeste              412.  70092            2
#> 11 US12   UBS Capão Raso    Leste              413.  28928            1
resumo_distrito(consultas)
#> # A tibble: 4 × 4
#>   distrito media_relativa  total sem_registro
#>   <chr>             <dbl>  <dbl>        <int>
#> 1 Leste              369.  78141            2
#> 2 Norte              411.  86407            3
#> 3 Oeste              419.  84587            4
#> 4 Sul                436. 255318            5
resumo_ano(consultas)
#> # A tibble: 3 × 4
#>     ano media_relativa  total sem_registro
#>   <int>          <dbl>  <dbl>        <int>
#> 1  2023           399. 162366            5
#> 2  2024           408. 168400            5
#> 3  2025           416. 173687            4
resumo_mes(consultas)
#> # A tibble: 12 × 4
#>    mes   media_relativa total sem_registro
#>    <fct>          <dbl> <dbl>        <int>
#>  1 jan             345. 36211            1
#>  2 fev             367. 38447            1
#>  3 mar             405. 43395            0
#>  4 abr             428. 45029            1
#>  5 mai             441. 44507            1
#>  6 jun             464. 47007            1
#>  7 jul             467. 46831            2
#>  8 ago             450. 48702            0
#>  9 set             411. 39135            3
#> 10 out             406. 43242            1
#> 11 nov             384. 41125            0
#> 12 dez             320. 30822            3
```
