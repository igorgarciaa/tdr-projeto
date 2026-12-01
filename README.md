
# ubs

<!-- badges: start -->
[![R-CMD-check](https://github.com/igorgarciaa/tdr-projeto/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/igorgarciaa/tdr-projeto/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/igorgarciaa/tdr-projeto/actions/workflows/pkgdown.yaml/badge.svg)](https://github.com/igorgarciaa/tdr-projeto/actions/workflows/pkgdown.yaml)
<!-- badges: end -->

O **ubs** lê, arruma, resume e visualiza o número mensal de consultas
realizadas nas unidades básicas de saúde de um município entre 2023 e
2025. Os dados são **simulados**, sorteados a partir do login
`igorgarciaa` na disciplina Tecnologia de Dados (UFPR). Os arquivos
brutos estão em `inst/extdata/` e a tabela arrumada no conjunto
`consultas`.

## Instalação

```r
# install.packages("pak")
pak::pak("igorgarciaa/tdr-projeto")
```

## Exemplo

```r
library(ubs)
consultas
summary(consultas)
resumo_distrito(consultas)
plot(consultas)
```

A análise completa está na
[vinheta](https://igorgarciaa.github.io/tdr-projeto/articles/ubs.html).

## Verificação

- `R CMD check` (`devtools::check()`): 0 erros, 0 avisos, 0 notas.
- Cobertura dos testes (`covr::package_coverage()`): 100%.

## Uso de LLMs

Declaração exigida pelo plano de ensino. Usei Claude, Opus 5.5 no modo alto, para
partes: por exemplo, montar um roteiro das etapas e rascunhos de
funções e testes. Conferi o resultado como: rodando os testes,
comparando a arrumação com o LEIA-ME.txt, rodando devtools::check()
e lendo cada função antes do commit.
