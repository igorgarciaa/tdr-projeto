# Consultas nas unidades básicas de saúde

## Dados

Os dados são **simulados**, sorteados para o login `igorgarciaa`, e
descrevem as consultas realizadas por mês nas unidades básicas de saúde
de um município entre 2023 e 2025. O cadastro tem 12 unidades; a US09
(UBS Campo Comprido) não tem medição e fica fora da tabela arrumada. A
medida relativa é o número de consultas por equipe de saúde da família.

A conferência por ano reproduz os números do `LEIA-ME.txt`:

``` r

conf
#> # A tibble: 3 × 4
#>     ano linhas sem_registro   soma
#>   <int>  <int>        <int>  <dbl>
#> 1  2023    132            5 162366
#> 2  2024    132            5 168400
#> 3  2025    132            4 173687
```

Os 14 meses sem registro são tratados como ausentes, e não como zero:
ficam fora das médias e das somas.

## Sazonalidade

``` r

plot(consultas)
```

![](ubs_files/figure-html/unnamed-chunk-2-1.png)

Média mensal de consultas por equipe, uma linha por ano.

O mês de maior média de consultas por equipe é jul (467,1), e o de menor
é dez (319,9).

## Variação entre 2023 e 2025

``` r

anos
#> # A tibble: 3 × 4
#>     ano media_relativa  total sem_registro
#>   <int>          <dbl>  <dbl>        <int>
#> 1  2023           399. 162366            5
#> 2  2024           408. 168400            5
#> 3  2025           416. 173687            4
```

A média de consultas por equipe passou de 398,7 em 2023 para 415,9 em
2025, uma variação de 4,3%. Usamos a média, e não o total, porque o
total depende do número de meses com registro em cada ano.

## Distritos

``` r

dist
#> # A tibble: 4 × 4
#>   distrito media_relativa  total sem_registro
#>   <chr>             <dbl>  <dbl>        <int>
#> 1 Leste              369.  78141            2
#> 2 Norte              411.  86407            3
#> 3 Oeste              419.  84587            4
#> 4 Sul                436. 255318            5
```

O distrito de maior média é o Sul (436,5 consultas por equipe) e o de
menor é o Leste (368,6).
