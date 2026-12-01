# Caminho de um arquivo de dados do pacote

Devolve o caminho completo de um arquivo guardado em `inst/extdata/`.
Sem argumento, lista os arquivos disponíveis.

## Uso

``` r
caminho_dados(arquivo = NULL)
```

## Argumentos

- arquivo:

  Nome do arquivo, como `"cadastro.csv"`. Se `NULL`, devolve os nomes de
  todos os arquivos.

## Valor

O caminho do arquivo, ou o vetor com os nomes dos arquivos quando
`arquivo = NULL`.

## Exemplos

``` r
caminho_dados()
#> [1] "LEIA-ME.txt"        "cadastro.csv"       "consultas_2023.csv"
#> [4] "consultas_2024.csv" "consultas_2025.csv"
caminho_dados("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/ubs/extdata/cadastro.csv"
```
