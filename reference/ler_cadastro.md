# Lê o cadastro das unidades básicas de saúde

Lê o arquivo de cadastro (separador `;`, codificação latin1) com os
tipos das colunas declarados.

## Uso

``` r
ler_cadastro(arquivo = caminho_dados("cadastro.csv"))
```

## Argumentos

- arquivo:

  Caminho do arquivo. O padrão é o cadastro guardado no pacote.

## Valor

Um tibble com uma linha por unidade e as colunas `codigo`, `nome`,
`distrito` e `equipes`.

## Exemplos

``` r
ler_cadastro()
#> # A tibble: 12 × 4
#>    codigo nome               distrito equipes
#>    <chr>  <chr>              <chr>      <dbl>
#>  1 US01   UBS Portão         Oeste          1
#>  2 US02   UBS Tarumã         Norte          1
#>  3 US03   UBS Água Verde     Norte          3
#>  4 US04   UBS Bacacheri      Leste          2
#>  5 US05   UBS Fazendinha     Norte          2
#>  6 US06   UBS Ahú            Sul            6
#>  7 US07   UBS Tatuquara      Leste          2
#>  8 US08   UBS Cajuru         Sul            6
#>  9 US09   UBS Campo Comprido Oeste          4
#> 10 US10   UBS Sítio Cercado  Sul            5
#> 11 US11   UBS Orleans        Oeste          5
#> 12 US12   UBS Capão Raso     Leste          2
```
