#' Consultas nas unidades básicas de saúde (dados simulados)
#'
#' Tabela arrumada com o número mensal de consultas por unidade básica de
#' saúde, de 2023 a 2025, gerada por [arrumar()] a partir dos arquivos de
#' `inst/extdata/`. Meses sem registro aparecem como `NA` (ver [resumos]).
#'
#' @format Um objeto de classe `tab_ubs` (um tibble) com 396 linhas, uma
#'   por unidade, ano e mês, e 8 colunas:
#' \describe{
#'   \item{codigo}{Código da unidade.}
#'   \item{ano}{Ano, de 2023 a 2025.}
#'   \item{mes}{Mês, fator de `jan` a `dez`.}
#'   \item{valor}{Consultas realizadas no mês; `NA` quando não há registro.}
#'   \item{nome}{Nome da unidade, do cadastro.}
#'   \item{distrito}{Distrito (Norte, Sul, Leste ou Oeste), do cadastro.}
#'   \item{equipes}{Equipes de saúde da família, do cadastro.}
#'   \item{relativa}{Consultas por equipe (`valor / equipes`).}
#' }
#' @source Dados simulados para o login igorgarciaa na disciplina
#'   Tecnologia de Dados (UFPR), <https://fernandomayer.github.io/data/tdr/>.
"consultas"
