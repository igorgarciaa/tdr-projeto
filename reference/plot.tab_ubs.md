# Gráfico de sazonalidade

Média mensal de consultas por equipe, com uma linha por ano.

## Uso

``` r
# método S3 para a classe 'tab_ubs'
plot(x, y, ...)
```

## Argumentos

- x:

  Objeto de classe `tab_ubs`.

- y:

  Não usado.

- ...:

  Repassados a
  [`graphics::matplot()`](https://rdrr.io/r/graphics/matplot.html).

## Valor

`x`, de forma invisível.

## Exemplos

``` r
plot(consultas)
```
